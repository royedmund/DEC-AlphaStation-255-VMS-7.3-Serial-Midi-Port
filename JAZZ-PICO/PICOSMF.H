/* Bounded SMF encoder for the Jazz Pico port. GPL-2.0-or-later.
 * Portable ANSI C++98, no VMS or wxWindows dependencies.
 * One instance per song; explicit byte order, no running status.
 */
#ifndef PICOSMF_H
#define PICOSMF_H
#include <string.h>
#include "MIDIPROT.H"
class PicoSmf {
    unsigned char bytes[MIDI_CAP];
    unsigned long used,mark,clock;
    unsigned int expected,tracks;
    int good,opened;
    void put(unsigned int b) {
        if(!good || used>=MIDI_CAP){good=0;return;}
        bytes[used++]=(unsigned char)b;
    }
    void text(const char *s,unsigned int n) {
        while(n--)put((unsigned char)*s++);
    }
    void be16(unsigned int x){put(x>>8);put(x);}
    void be32(unsigned long x){put(x>>24);put(x>>16);put(x>>8);put(x);}
    void vlq(unsigned long v){
        unsigned char a[4];int i=0;
        if(v>0x0fffffffUL){good=0;return;}
        a[i++]=(unsigned char)(v&127);
        while((v>>=7)!=0)a[i++]=(unsigned char)((v&127)|128);
        while(i)put(a[--i]);
    }
    void endTrack(){
        unsigned long n;
        if(!opened)return;
        put(0);put(0xff);put(0x2f);put(0);
        if(good){
            n=used-mark-4;
            bytes[mark]=(unsigned char)(n>>24);
            bytes[mark+1]=(unsigned char)(n>>16);
            bytes[mark+2]=(unsigned char)(n>>8);
            bytes[mark+3]=(unsigned char)n;
        }
        opened=0;
    }
    int delta(unsigned long tick){
        if(!good||!opened||tick<clock){good=0;return 0;}
        vlq(tick-clock);clock=tick;return good;
    }
public:
    PicoSmf():used(0),mark(0),clock(0),expected(0),tracks(0),good(0),opened(0){}
    int begin(unsigned int n,unsigned int ppqn){
        used=mark=clock=0;tracks=0;opened=0;expected=n;
        good=n>0&&n<=64&&ppqn>0&&ppqn<=32767;
        if(!good)return 0;
        text("MThd",4);be32(6);be16(1);be16(n);be16(ppqn);
        return good;
    }
    void track(){
        endTrack();
        if(!good||tracks>=expected){good=0;return;}
        ++tracks;text("MTrk",4);mark=used;be32(0);clock=0;opened=1;
    }
    void event(unsigned long tick,unsigned int status,int channel,
               const unsigned char *data,unsigned int n){
        unsigned int i;
        if(!good)return;
        /* The SMF has exactly one end-of-track, written by endTrack().
         * System real-time/common messages are not ordinary SMF events.
         * The GM1 firmware filters unsupported SysEx itself. */
        if(channel<0 && (status==0x2f || (status>=0xf1)))return;
        if(channel>=0){
            if(channel>15 || status<0x80 || status>0xe0 ||
               (status&15) || n!=((status==0xc0||status==0xd0)?1U:2U)){
                good=0;return;
            }
            for(i=0;i<n;++i)if(data[i]>127){good=0;return;}
            if(!delta(tick))return;
            put(status|(unsigned int)channel);
        }else if(status==0xf0){
            if(!delta(tick))return;
            put(0xf0);vlq(n);
        }else{
            if(status>127){good=0;return;}
            if(!delta(tick))return;
            put(0xff);put(status);vlq(n);
        }
        for(i=0;i<n;++i)put(data[i]);
    }
    void fail(){good=0;}
    int finish(){endTrack();return good&&tracks==expected&&
                         midi_valid_header(bytes,used);}
    const unsigned char *data()const{return bytes;}
    unsigned long size()const{return used;}
};
#endif
