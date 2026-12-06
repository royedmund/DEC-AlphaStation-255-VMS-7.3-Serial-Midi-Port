/* MIDIPLAY V0.3 - DEC C / OpenVMS Alpha V7.3.
 * Standalone player for the dedicated AlphaStation Pico 2 firmware.
 * A single source builds the CLI player or (VISUAL defined) MIDIVIS.
 * The host loads an SMF byte-for-byte and transfers it; the Pico owns
 * tempo, event scheduling and USB MIDI. No MIDI timing occurs in VMS.
 * Configure and allocate a dedicated physical terminal before use.
 * Usage: MIDIPLAY [--FAST] file.mid [TTA0:|TTB0:]
 *        MIDIPLAY --CHECK file.mid  (no device or display access)
 *        MIDIPLAY --TEST            (CRC self-test only)
 *        MIDIVIS --DEMO             (simulated graphics, no serial or SMF)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <signal.h>
#include <time.h>
#include "MIDIPROT.H"
#ifdef VISUAL
#include "MIDIVIS.H"
#endif
#include <descrip.h>
#include <iodef.h>
#include <ssdef.h>
#include <starlet.h>
#include <lib$routines.h>

#define CAP MIDI_CAP
#define BLOCK MIDI_BLOCK
#define ACK 0x06
#define CRC_NAK 0x16
#define PLAYING 0x10
#define DONE 0x11
#define CANCELLED 0x12
#define OK(s) ((s) & 1)
/* One extra byte detects an oversized input without a second file read. */
static unsigned char filedata[CAP+1];
static unsigned short chan;
static unsigned int reply_ef;
static int fast_mode;
static volatile sig_atomic_t interrupted;
/* Terminal driver IOSB: four 16-bit words; read count is the offset
 * to the terminator, equal to the requested size with no terminators.
 * See the V7.3 I/O User's Reference, chapter on the terminal driver. */
typedef struct {
    unsigned short status, count, detail1, detail2;
} IOSB;
static unsigned int no_terminators[2] = {0,0};

/* Never send serial data from a signal handler: it could land in a
 * partially transmitted data block. Observe the flag at frame boundaries. */
static void on_interrupt(int sig)
{
    (void)sig;
    interrupted = 1;
}

static int io_error(const char *op, unsigned int s)
{
    fprintf(stderr,"%s: OpenVMS status %08X\n",op,s);
    return -1;
}
/* QIO P1/P2 identify the exact binary buffer. P4=0 means no carriage
 * control. Check BOTH the service return and IOSB completion status.
 * No terminal formatting, no ASCII conversion, no flow control. */
static int send_bytes(unsigned char *p, unsigned int n)
{
    IOSB b;
    unsigned int s;
    memset(&b,0,sizeof b);
    s=sys$qiow(0,chan,IO$_WRITEVBLK|IO$M_NOFORMAT,&b,0,0,
               p,n,0,0,0,0);
    if (!OK(s)) return io_error("write service",s);
    if (!OK(b.status)) return io_error("write IOSB",b.status);
    if (b.count != n) {
        fprintf(stderr,"Short serial write: %u/%u\n",(unsigned)b.count,n);
        return -1;
    }
    return 0;
}
/* P3 is the read timeout in seconds; P4 points to an all-zero short
 * terminator mask. Never purge here: the Pico ACK may already be buffered.
 * PASTHRU and TYPE_AHEAD must be configured on the dedicated port. */
static int exchange(unsigned char *p, unsigned int n)
{
    IOSB b;
    unsigned int s;
    unsigned char r=0;
    /* Prepost read so the fast ACK never depends on typeahead timing.
     * Its event flag is distinct from QIOW's flag zero. Stack buffers
     * remain live until SYS$SYNCH confirms completion. */
    memset(&b,0,sizeof b);
    s=sys$qio(reply_ef,chan,IO$_READVBLK|IO$M_NOECHO|IO$M_NOFILTR|IO$M_TIMED,
              &b,0,0,&r,1,2,no_terminators,0,0);
    if (!OK(s)) return io_error("read service",s);
    if(send_bytes(p,n)<0){
        sys$cancel(chan);
        sys$synch(reply_ef,&b);
        return -1;
    }
    s=sys$synch(reply_ef,&b);
    if(!OK(s))return io_error("read completion",s);
    if(!OK(b.status))return io_error("read IOSB",b.status);
    if(b.count!=1){fputs("Missing reply byte\n",stderr);return -1;}
    return r;
}
/* Commands are one-byte frames using the same checked exchange. */
static int command(unsigned char c)
{
    return exchange(&c,1);
}
static int expect(const char *stage,int r,int want)
{
    if (r==want) return 0;
    if (r>=0) fprintf(stderr,"%s: reply %02X, expected %02X\n",stage,r,want);
    return -1;
}
static int cancel_session(void)
{
    int r=command(0x18);
    if (expect("cancel",r,CANCELLED)<0) return -1;
    puts("Cancelled.");
    return 0;
}
/* Stop-and-wait transport: one complete frame per QIO write, one reply.
 * Only explicit CRC rejection proves the receiver rewound a block.
 * After timeout/unknown reply do not resend or inject a cancel byte. */
static int play(unsigned long size)
{
    unsigned char header[6], frame[MIDI_FAST_BLOCK+3];
    unsigned int block_size=fast_mode?MIDI_FAST_BLOCK:BLOCK;
    unsigned long pos;
    unsigned int n, attempt;
    int r;
    float pause_seconds=0.25f;
    unsigned int s;
    time_t started, finished;
    unsigned long retries=0;

    /* Explicit A5 or A6 selection: an old firmware may ignore A6.
     * Do not silently fall back after an ambiguous timeout. */
    started=time(NULL);
    if (interrupted) return -1;
    printf("Upload mode: %u-byte blocks\n",block_size);
    if (expect("handshake",command(fast_mode?MIDI_FAST_START:0xa5),ACK)<0) return -1;
    midi_header(header,size);
    if (expect("header",exchange(header,6),ACK)<0) return -1;

    /* The final block has implicit length, with CRC over payload only.
     * No second block is sent until the current ACK has arrived. */
    for (pos=0; pos<size; pos+=n) {
        if (interrupted) { cancel_session(); return -1; }
        n=(unsigned int)((size-pos>block_size)?block_size:size-pos);
        midi_block(frame,filedata+pos,n);
        for (attempt=0; attempt<3; ++attempt) {
            r=exchange(frame,n+3);
            if (r==ACK) break;
            if (r!=CRC_NAK) return expect("block",r,ACK);
            ++retries;
            fprintf(stderr,"CRC rejected at %lu (attempt %u)\n",pos,attempt+1);
            if (interrupted) { cancel_session(); return -1; }
        }
        if (attempt==3) {
            cancel_session();
            return -1;
        }
        if ((pos+n==size) || ((pos+n)%8192UL==0)) {
            printf("Uploaded %lu/%lu bytes\n",pos+n,size);
            fflush(stdout);
        }
    }
    if (interrupted) { cancel_session(); return -1; }
    finished=time(NULL);
    printf("Upload complete; CRC rejections: %lu\n",retries);
    if (started!=(time_t)-1 && finished>started)
        printf("Approximate throughput: %.0f bytes/sec\n",
               (double)size/difftime(finished,started));
    /* PLAY starts the Pico's own clock. The host only monitors status.
     * Periodic queries also keep its three-second watchdog alive. */
    r=command(0x50);
    if (r!=PLAYING && r!=DONE) return expect("play",r,PLAYING);
    puts("Playing - Ctrl-C requests stop (subject to VMS signal handling).");
#ifdef VISUAL
    if (r==PLAYING) {
        r=visual_run(chan,&interrupted);
        if (r==1) { cancel_session(); return -1; }
        if (r<0) return -1;
        r=DONE;
    }
#else
    while (r==PLAYING) {
        if (interrupted) { cancel_session(); return -1; }
        s=lib$wait(&pause_seconds);
        if (!OK(s)) return io_error("LIB$WAIT",s);
        if (interrupted) { cancel_session(); return -1; }
        r=command(0x3f);
        if (r<0) return -1;
    }
#endif
    if (expect("completion",r,DONE)<0) return -1;
    puts("Playback completed.");
    return 0;
}

static int selftest(void)
{
    static const unsigned char check[]="123456789";
    unsigned char frame[6]={0x00,0x04,0x00,0x00,0,0};
    midi_append_crc(frame,4);
    if (midi_crc16(check,9)!=0x29b1 || midi_crc16(check,0)!=0xffff ||
        (((unsigned int)frame[4]<<8)|frame[5])!=midi_crc16(frame,4)) {
        fputs("CRC self-test failed\n",stderr);
        return 0;
    }
    puts("CRC self-test passed (29B1). No serial I/O.");
    return 1;
}

int main(int argc, char **argv)
{
    FILE *f;
    size_t size;
    char device[6]="TTA0:"; /* verified physical COM2 */
    unsigned int i,s;
    int result,check_only=0;
    unsigned long logical_size;
    const char *filename;
    struct dsc$descriptor_s d;
    if (argc==2 && (strcmp(argv[1],"--TEST")==0 ||
                    strcmp(argv[1],"--test")==0))
        return selftest()?SS$_NORMAL:SS$_ABORT;
    /* Demo is a separate entry point: no file, channel assignment,
     * serial event flag, capability probe or Pico commands. */
    if (argc>1 && (!strcmp(argv[1],"--DEMO") ||
                   !strcmp(argv[1],"--demo"))) {
#ifdef VISUAL
        if (argc!=2) {
            fputs("Usage: MIDIVIS --DEMO\n",stderr);
            return SS$_ABORT;
        }
        signal(SIGINT,on_interrupt);
        return visual_demo(&interrupted)==0?SS$_NORMAL:SS$_ABORT;
#else
        fputs("--DEMO is available in MIDIVIS only.\n",stderr);
        return SS$_ABORT;
#endif
    }
    /* Parse optional transport mode before file/device selection. */
    if(argc>1 && (!strcmp(argv[1],"--FAST")||!strcmp(argv[1],"--fast"))){
        fast_mode=1;--argc;++argv;
    }
    if(argc>1 && (!strcmp(argv[1],"--DEMO") || !strcmp(argv[1],"--demo"))) {
        fputs("--DEMO must be used alone with MIDIVIS.\n",stderr);
        return SS$_ABORT;
    }
    if(argc==3 && (!strcmp(argv[1],"--CHECK")||!strcmp(argv[1],"--check")))check_only=1;
    if (argc<2 || argc>3 || (!check_only &&
        (!strcmp(argv[1],"--CHECK") || !strcmp(argv[1],"--check")))) {
        fputs("Usage: MIDIPLAY [--FAST] file.mid [TTA0:|TTB0:]\n"
              "       MIDIPLAY --TEST\n"
              "       MIDIPLAY --CHECK file.mid\n",stderr);
        return SS$_ABORT;
    }
    if (argc==3 && !check_only) {
        if (strlen(argv[2])!=5) return SS$_ABORT;
        for (i=0;i<5;++i) device[i]=(char)toupper((unsigned char)argv[2][i]);
        if (strcmp(device,"TTA0:") && strcmp(device,"TTB0:")) {
            fputs("Only verified dedicated TTA0: or TTB0: allowed.\n",stderr);
            return SS$_ABORT;
        }
    }
    /* DEC C binary stream access. Transfer the SMF as binary and check
     * RMS attributes: a padded or translated file is not an exact SMF.
     * This buffer is deliberately limited to the Pico's 256 KiB arena. */
    filename=check_only?argv[2]:argv[1];
    f=fopen(filename,"rb","ctx=stm");
    if (!f) { perror(filename); return SS$_ABORT; }
    size=fread(filedata,1,sizeof filedata,f);
    if (ferror(f)) { perror("MIDI read"); fclose(f); return SS$_ABORT; }
    fclose(f);
    if (!midi_valid_chunks(filedata,(unsigned long)size,&logical_size)) {
        fputs("Invalid SMF header/chunks or outside format 0/1 PPQN, 64 tracks, 256 KiB.\n",stderr);
        return SS$_ABORT;
    }
    printf("SMF format %u, tracks %u, PPQN %u, %lu bytes, CRC16 %04X\n",
           (unsigned)filedata[9],(unsigned)((filedata[10]<<8)|filedata[11]),
           (unsigned)((filedata[12]<<8)|filedata[13]),(unsigned long)size,
           (unsigned)midi_crc16(filedata,(unsigned int)size));
    if(logical_size!=(unsigned long)size)
        printf("Trailing zero padding: %lu bytes (preserved)\n",(unsigned long)size-logical_size);
    if(check_only){puts("SMF chunk check passed; no serial or X11 access. Events not validated.");return SS$_NORMAL;}
    printf("MIDIPLAY V0.3: %lu bytes on %s\n",(unsigned long)size,device);
    d.dsc$w_length=(unsigned short)strlen(device);
    d.dsc$b_dtype=DSC$K_DTYPE_T;
    d.dsc$b_class=DSC$K_CLASS_S;
    d.dsc$a_pointer=device;
    /* The terminal is configured by DCL, not by this application.
     * This keeps device/baud selection explicit and avoids touching console
     * mode settings. The descriptor is passed by reference to $ASSIGN. */
    s=sys$assign(&d,&chan,0,0);
    if (!OK(s)) { io_error("SYS$ASSIGN",s); return SS$_ABORT; }
    s=lib$get_ef(&reply_ef);
    if(!OK(s)){io_error("LIB$GET_EF",s);sys$dassgn(chan);return SS$_ABORT;}
    signal(SIGINT,on_interrupt);
#ifdef VISUAL
    /* Capability probe before starting upload; do not send 71h to an
     * unverified firmware. Xlib remains on the foreground thread. */
    if (!visual_open()) result=-1;
    else if (expect("pitch telemetry capability",command(0x70),0x70)<0)
        result=-1;
    else result=play((unsigned long)size);
    visual_close();
#else
    result=play((unsigned long)size);
#endif
    /* All exchanges have completed or been cancelled and drained here. */
    lib$free_ef(&reply_ef);
    s=sys$dassgn(chan);
    if (!OK(s)) { io_error("SYS$DASSGN",s); result=-1; }
    if (result<0) {
        fputs("Wait at least 4 seconds and for Pico ready before retrying.\n",stderr);
        return SS$_ABORT;
    }
    return SS$_NORMAL;
}
