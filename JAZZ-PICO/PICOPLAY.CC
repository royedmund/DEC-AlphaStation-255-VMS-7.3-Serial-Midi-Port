/* Jazz 2.6b -- OpenVMS Alpha V7.3 / Pico MIDI player.
 * Copyright of original Jazz remains with its authors.
 * New adapter: GPL-2.0-or-later. No wxWidgets modern API, no USB driver.
 * Whole-song playback from zero. Editing remains the original Jazz.
 * Pico schedules the SMF; one serial exchange at a time, wxTimer pumps
 * the state machine. A timed QIO read is preposted before each write.
 */
#include "wx.h"
#include "player.h"
#include "trackwin.h"
#include "picosmf.h"
#include "picoplay.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <descrip.h>
#include <iodef.h>
#include <ssdef.h>
#include <starlet.h>
#include <lib$routines.h>

#define OK(s) ((s)&1)
typedef struct { unsigned short status,count,a,b; } PicoIosb;

/* Reuse Jazz's existing tEventArray::Write / tEvent::Write dispatch,
 * including its note-length-to-note-off conversion and tempo metadata.
 * No RMS temporary files; the generated SMF stays in a 256 KiB buffer. */
class PicoWriter : public tWriteBase {
public:
    PicoSmf smf;
    virtual int Open(char *,int n,int ppqn){return smf.begin(n,ppqn);}
    virtual void Close(){}
    virtual void NextTrack(){smf.track();}
    virtual int Write(tEvent *e,uchar *p,int n){
        tChannelEvent *c=e->IsChannelEvent();
        if(n<0 || e->Clock<0){smf.fail();return 1;}
        smf.event((unsigned long)e->Clock,e->Stat,c?c->Channel:-1,p,(unsigned)n);
        return 0;
    }
};

class tVmsPicoPlayer : public tPlayer {
    enum Phase { Idle,Handshake,Header,Block,Play,Poll,Cancel };
    Phase phase;
    PicoWriter *writer;
    unsigned short chan;
    unsigned int ef;
    int haveEf,haveChan,pending,stopWanted;
    unsigned long pos;
    unsigned int chunk,retries,pollDelay;
    unsigned char reply;
    PicoIosb rx;
    unsigned int terminators[2];

    void release(){
        if(pending){
            /* Channel, event flag and buffer remain alive until I/O drains.
             * No command is sent after an ambiguous incomplete exchange. */
            sys$cancel(chan);
            sys$synch(ef,&rx);
            pending=0;
        }
        if(haveChan){sys$dassgn(chan);haveChan=0;}
        if(haveEf){lib$free_ef(&ef);haveEf=0;}
    }
    void finish(const char *why){
        Stop();release();phase=Idle;Playing=0;
        if(TrackWin)TrackWin->NewPlayPosition(-1L);
        if(why){
            fprintf(stderr,"JAZZPICO: %s\n",why);
            wxMessageBox((char *)why,"Pico MIDI",wxOK);
        }
    }
    int openPort(){
        struct dsc$descriptor_s d;
        const char *name=getenv("JAZZ_PICO_PORT");
        unsigned int s;
        if(!name||!*name)name="TTB0:";
        /* Operator must verify COM1 and allocate/configure the port in the
         * same DCL process. Explicit allowlist excludes console OPA0:. */
        if(strcmp(name,"TTB0:")&&strcmp(name,"TTA0:"))return 0;
        d.dsc$w_length=(unsigned short)strlen(name);
        d.dsc$b_dtype=DSC$K_DTYPE_T;d.dsc$b_class=DSC$K_CLASS_S;
        d.dsc$a_pointer=(char *)name;
        s=sys$assign(&d,&chan,0,0);
        if(!OK(s))return 0;
        haveChan=1;
        s=lib$get_ef(&ef);
        if(!OK(s)){release();return 0;}
        haveEf=1;return 1;
    }
    int send(unsigned char *data,unsigned int n,Phase next){
        PicoIosb tx;
        unsigned int s;
        if(pending)return 0;
        memset(&rx,0,sizeof rx);memset(&tx,0,sizeof tx);
        s=sys$qio(ef,chan,IO$_READVBLK|IO$M_NOECHO|IO$M_NOFILTR|IO$M_TIMED,
                  &rx,0,0,&reply,1,2,terminators,0,0);
        if(!OK(s))return 0;
        pending=1;
        s=sys$qiow(0,chan,IO$_WRITEVBLK|IO$M_NOFORMAT,&tx,0,0,data,n,0,0,0,0);
        if(!OK(s)||!OK(tx.status)||tx.count!=n)return 0;
        phase=next;return 1;
    }
    int command(unsigned char b,Phase next){return send(&b,1,next);}
    int sendBlock(){
        unsigned char b[MIDI_BLOCK+3];
        unsigned long remain=writer->smf.size()-pos;
        chunk=(unsigned int)(remain>MIDI_BLOCK?MIDI_BLOCK:remain);
        midi_block(b,writer->smf.data()+pos,chunk);
        return send(b,chunk+3,Block);
    }
    int sendHeader(){
        unsigned char b[6];
        midi_header(b,writer->smf.size());
        return send(b,6,Header);
    }
    int nextBlock(){
        if(stopWanted)return command(0x18,Cancel);
        if(pos==writer->smf.size())return command(0x50,Play);
        return sendBlock();
    }
public:
    tVmsPicoPlayer(tSong *s):tPlayer(s),phase(Idle),chan(0),ef(0),
        haveEf(0),haveChan(0),pending(0),stopWanted(0),pos(0),chunk(0),retries(0),pollDelay(0){
        writer=new PicoWriter;
        terminators[0]=terminators[1]=0;
    }
    virtual ~tVmsPicoPlayer(){
        Stop();release();delete writer;
        /* If the GUI is closed mid-exchange, Pico watchdog handles cleanup. */
    }
    virtual int Installed(){return 1;} /* probe only when Play is pressed */
    virtual int OutEvent(tEvent *){return 1;} /* v0.1 uses whole SMF, not events */
    virtual void OutNow(tEvent *){}
    virtual void OutNow(tParam *){}
    virtual void OutBreak(){}
    virtual void AllNotesOff(int=0){if(Playing)StopPlay();}
    virtual long GetRealTimeClock(){return -1;} /* no fabricated song position */
    virtual void StartPlay(long clock,long loop=0,int cont=0){
        int i,n,count=0,solo=0;
        if(Playing)return;
        if(clock||loop||cont){
            wxMessageBox("Pico v0.1 plays the complete song from its start only.",
                         "Pico MIDI",wxOK);return;
        }
        n=Song->NumUsedTracks();
        for(i=1;i<n;++i)if(Song->GetTrack(i)->State==tsSolo)solo=1;
        /* Always keep track zero (tempo/conductor). Select playable tracks
         * using the current mute/solo states, not their later GUI changes. */
        for(i=0;i<n;++i)
            if(i==0||Song->GetTrack(i)->State==tsSolo||
               (!solo&&Song->GetTrack(i)->State==tsPlay))++count;
        if(!writer->Open(0,count,Song->TicksPerQuarter)){
            finish("SMF track count or timebase exceeds Pico limits.");return;
        }
        for(i=0;i<n;++i)
            if(i==0||Song->GetTrack(i)->State==tsSolo||
               (!solo&&Song->GetTrack(i)->State==tsPlay))
                Song->GetTrack(i)->Write(*writer);
        writer->Close();
        if(!writer->smf.finish()){
            finish("Unable to encode song (256 KiB / 64 tracks / invalid event order).");return;
        }
        RecdBuffer.Clear();pos=0;retries=0;stopWanted=0;pollDelay=0;
        if(!openPort()){finish("Cannot open dedicated MIDI terminal. Check COM1 and DCL settings.");return;}
        if(!command(0xa5,Handshake)){finish("Serial handshake I/O failed. Wait for Pico ready.");return;}
        Playing=1;Start(25);
        fprintf(stderr,"JAZZPICO: uploading %lu bytes\n",writer->smf.size());
    }
    virtual void StopPlay(){
        /* Do not send 18h in the middle of header or block data.
         * Notify sends cancellation after the next complete reply. */
        if(Playing)stopWanted=1;
    }
    virtual void Notify(){
        unsigned int flags,s;
        int sent=0;
        if(!Playing)return;
        if(!pending){
            if(phase==Poll && (stopWanted || ++pollDelay>=10)){
                pollDelay=0;
                if(!command(stopWanted?0x18:0x3f,stopWanted?Cancel:Poll))
                    finish("Serial polling failed. Wait for Pico ready.");
            }
            return;
        }
        s=sys$readef(ef,&flags);
        if(s==SS$_WASCLR)return;
        if(s!=SS$_WASSET){finish("Event flag failure. Wait for Pico watchdog.");return;}
        s=sys$synch(ef,&rx);pending=0;
        if(!OK(s)||!OK(rx.status)||rx.count!=1){
            finish("Serial reply timeout/error. Wait at least four seconds and for ready LED.");return;
        }
        switch(phase){
        case Handshake:
            /* Must finish the header even if Stop was requested. */
            if(reply==0x06)sent=sendHeader();
            break;
        case Header:
            if(reply==0x06)sent=nextBlock();
            break;
        case Block:
            if(reply==0x06){pos+=chunk;retries=0;sent=nextBlock();}
            else if(reply==0x16){
                if(stopWanted||++retries>=3)sent=command(0x18,Cancel);
                else sent=sendBlock();
            }
            break;
        case Play:
        case Poll:
            if(reply==0x11){finish(0);return;}
            if(reply==0x10){phase=Poll;pollDelay=0;return;}
            break;
        case Cancel:
            if(reply==0x12){finish(0);return;}
            break;
        default:break;
        }
        if(!sent)finish("Pico rejected command or serial I/O failed. Wait for ready LED.");
    }
};
tPlayer *CreateVmsPicoPlayer(tSong *song){return new tVmsPicoPlayer(song);}
