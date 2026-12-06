/* MIDIVIS.C -- DECwindows Xlib pitch-range visualizer for OpenVMS V7.3.
 * Async QIO owns one static reply buffer until the completion AST runs.
 * The AST publishes a flag only: no Xlib, allocation, stdio or requeue.
 * Foreground validates the whole frame, updates targets, then requests
 * another snapshot. One outstanding 71h request prevents interleaving.
 */
#include <stdio.h>
#include <string.h>
#include <signal.h>
#include <math.h>
#include <starlet.h>
#include <iodef.h>
#include <ssdef.h>
#include <lib$routines.h>
#include <X11/Xlib.h>
#include <X11/Xutil.h>
#include "MIDIVIS.H"
#define OK(s) ((s)&1)
#define N 16
typedef struct { unsigned short status,count,a,b; } IOSB;
/* Display resources belong exclusively to the foreground render loop.
 * The server-side Pixmap is the back buffer; win is the front buffer. */
static Display *dpy;
static Window win;
static Pixmap back;
static GC gc;
static Atom wm_delete;
static int screen,w=800,h=440,closed,mode,demo_mode;
static unsigned long bg,fg,palette[N];
/* Latest MIDI pitch-band velocity, eased display level, and peak hold.
 * These are MIDI activity estimates, never sampled audio amplitude. */
static double level[N],target[N],peak[N],phase;
static volatile sig_atomic_t ready;
static unsigned char response[17];
static IOSB rx;
static unsigned int ef,term[2]={0,0};
static unsigned short serial;
static int pending;

/* AST may interrupt ordinary code. Publish only a completion flag;
 * IOSB and response remain static until foreground consumes them. */
static void rx_ast(unsigned long arg)
{
    (void)arg;
    ready=1;
}
static int send(unsigned char b)
{
    IOSB tx;
    unsigned int s;
    memset(&tx,0,sizeof tx);
    s=sys$qiow(0,serial,IO$_WRITEVBLK|IO$M_NOFORMAT,&tx,0,0,
               &b,1,0,0,0,0);
    return OK(s)&&OK(tx.status)&&tx.count==1;
}
/* Post a 17-byte read before writing 71h. A second request is forbidden
 * until all bytes arrive; a partial frame must never be interpreted. */
static int request(void)
{
    unsigned int s;
    ready=0;
    memset(&rx,0,sizeof rx);
    s=sys$qio(ef,serial,IO$_READVBLK|IO$M_NOECHO|IO$M_NOFILTR|IO$M_TIMED,
              &rx,rx_ast,0,response,sizeof response,2,term,0,0);
    if(!OK(s)) return 0;
    pending=1;
    return send(0x71);
}
/* Replace back buffer only after the new server resource is created. */
static void resize(int width,int height)
{
    Pixmap p;
    if(!win||width<1||height<1) return;
    p=XCreatePixmap(dpy,win,(unsigned)width,(unsigned)height,
                    (unsigned)DefaultDepth(dpy,screen));
    if(!p) return;
    if(back) XFreePixmap(dpy,back);
    back=p; w=width; h=height;
}
int visual_open(void)
{
    static const char *names[N]={"#55d6ff","#56bbff","#629cff","#897dff",
      "#b478ff","#e076f6","#ff80c8","#ff8994","#ff9e60","#ffc85c",
      "#f7e365","#c6ed65","#91e97a","#5bdda0","#46d8c8","#4ad9ed"};
    XColor exact,actual;
    int i;
    /* Reset all visual state at the start of each display session. */
    closed=0; mode=0; phase=0.0;
    memset(level,0,sizeof level);
    memset(target,0,sizeof target);
    memset(peak,0,sizeof peak);
    dpy=XOpenDisplay(NULL);
    if(!dpy) { fputs("Cannot open DECwindows display\n",stderr); return 0; }
    screen=DefaultScreen(dpy); bg=BlackPixel(dpy,screen); fg=WhitePixel(dpy,screen);
    win=XCreateSimpleWindow(dpy,RootWindow(dpy,screen),40,40,800,440,0,fg,bg);
    gc=XCreateGC(dpy,win,0,NULL);
    XSetGraphicsExposures(dpy,gc,False);
    XStoreName(dpy,win,demo_mode ?
               "MIDIVIS - OFFLINE GRAPHICS DEMO" : "MIDIVIS - AlphaStation GM1");
    XSelectInput(dpy,win,ExposureMask|StructureNotifyMask|KeyPressMask);
    wm_delete=XInternAtom(dpy,"WM_DELETE_WINDOW",False);
    XSetWMProtocols(dpy,win,&wm_delete,1);
    for(i=0;i<N;++i){
        palette[i]=fg;
        if(XAllocNamedColor(dpy,DefaultColormap(dpy,screen),names[i],&actual,&exact))
            palette[i]=actual.pixel;
    }
    resize(800,440);
    if(!back){visual_close();return 0;}
    XMapWindow(dpy,win);XFlush(dpy);
    return 1;
}
void visual_close(void)
{
    if(!dpy) return;
    if(back) XFreePixmap(dpy,back);
    if(gc) XFreeGC(dpy,gc);
    if(win) XDestroyWindow(dpy,win);
    XCloseDisplay(dpy);dpy=NULL;back=0;win=0;gc=0;
}
/* Bound event processing so a resize/key event storm cannot starve the
 * serial heartbeat indefinitely. Do not block in XNextEvent. */
static void events(void)
{
    XEvent e;
    int count=0;
    char key[8];
    while(count++<64 && XPending(dpy)){
        XNextEvent(dpy,&e);
        if(e.type==ClientMessage && (Atom)e.xclient.data.l[0]==wm_delete) closed=1;
        if(e.type==DestroyNotify){closed=1;win=0;}
        if(e.type==ConfigureNotify) resize(e.xconfigure.width,e.xconfigure.height);
        if(e.type==KeyPress && XLookupString(&e.xkey,key,sizeof key,NULL,NULL)>0){
            if(key[0]=='q'||key[0]=='Q'||key[0]==27) closed=1;
            if(key[0]=='1')mode=0;
            if(key[0]=='2')mode=1;
        }
    }
}
/* Draw an entire frame into the Pixmap, then perform one XCopyArea.
 * Easing and peak decay are visual-only: no impact on MIDI scheduling. */
static void draw(void)
{
    int i,j,x,y,bw,base,available,bar,ph;
    double a,r,cx,cy,ca,sa;
    XPoint points[N+1];
    const char *title=demo_mode ?
        "MIDIVIS   DEMO - simulated MIDI activity (no audio)" :
        "MIDIVIS   GM1 pitch activity (not audio amplitude)";
    const char *keys="1 Bars   2 Radial vectors   Q / Esc Stop";
    if(!win||!back)return;
    XSetForeground(dpy,gc,bg);
    XFillRectangle(dpy,back,gc,0,0,(unsigned)w,(unsigned)h);
    XSetForeground(dpy,gc,fg);
    XDrawString(dpy,back,gc,16,22,title,(int)strlen(title));
    XDrawString(dpy,back,gc,16,h-12,keys,(int)strlen(keys));
    phase+=0.014;
    if(phase>6.2831853)phase-=6.2831853;
    for(i=0;i<N;++i){
        level[i]+=(target[i]-level[i])*(target[i]>level[i]?0.65:0.22);
        if(level[i]>peak[i])peak[i]=level[i];
        else {peak[i]-=0.012;if(peak[i]<0)peak[i]=0;}
    }
    if(w>100&&h>100&&mode==0){
        base=h-42;available=h-86;bw=(w-32)/N;
        for(i=0;i<N;++i){
            x=16+i*bw;bar=(int)(level[i]*available);ph=(int)(peak[i]*available);
            XSetForeground(dpy,gc,palette[i]);
            if(bar>0) XFillRectangle(dpy,back,gc,x,base-bar,(unsigned)(bw-3),(unsigned)bar);
            XDrawLine(dpy,back,gc,x,base-ph,x+bw-4,base-ph);
        }
    }else if(w>100&&h>100){
        cx=w/2.0;cy=h/2.0;available=(w<h?w:h)/2-40;
        for(i=0;i<N;++i){
            /* Reuse sin/cos for all dots on the same radial vector. */
            a=phase+i*6.2831853/N;ca=cos(a);sa=sin(a);
            r=available*(0.22+0.76*level[i]);
            x=(int)(cx+r*ca);y=(int)(cy+r*sa);
            points[i].x=(short)x;points[i].y=(short)y;
            XSetForeground(dpy,gc,palette[i]);
            XDrawLine(dpy,back,gc,(int)cx,(int)cy,x,y);
            for(j=1;j<=3;++j){
                r=available*(0.22+0.76*peak[i])*j/3.0;
                x=(int)(cx+r*ca);y=(int)(cy+r*sa);
                XFillArc(dpy,back,gc,x-2,y-2,4,4,0,360*64);
            }
        }
        points[N]=points[0];XSetForeground(dpy,gc,fg);
        XDrawLines(dpy,back,gc,points,N+1,CoordModeOrigin);
    }
    XCopyArea(dpy,back,win,gc,0,0,(unsigned)w,(unsigned)h,0,0);
    XFlush(dpy);
}
/* Deterministic synthetic velocity patterns in the same sixteen pitch
 * bands used by live telemetry. A bass pulse, moving melody, chord and
 * arpeggio exercise easing, peak decay, colour and both render modes.
 * No MIDI bytes are emitted and no serial or event-flag services called.
 * Frame-based animation intentionally matches the existing renderer. */
static void demo_targets(unsigned long frame)
{
    static const int melody[16]={5,7,8,10,8,7,5,4,6,8,9,11,12,9,7,5};
    static const int chords[4][3]={{4,6,8},{5,7,9},{3,5,7},{4,7,10}};
    unsigned int beat=(unsigned int)((frame/15UL)%16UL);
    unsigned int pos=(unsigned int)(frame%15UL);
    unsigned int bar=beat/4;
    unsigned int i;
    double env=(15.0-pos)/15.0;
    for(i=0;i<N;++i)target[i]=0.0;
    target[1+(bar%3)]=0.90*env;
    for(i=0;i<3;++i)
        target[chords[bar][i]]=0.25+0.35*env;
    target[melody[beat]]=0.95*env;
    target[11+(frame/5UL)%5UL]=0.20+0.60*(5.0-frame%5UL)/5.0;
    if(beat==15 && pos>10)
        for(i=0;i<N;++i)target[i]=0.0;
}

int visual_demo(volatile sig_atomic_t *stop)
{
    unsigned long frame=0;
    unsigned int s;
    float delay=0.033f;
    int result=0;
    demo_mode=1;
    if(!visual_open()){
        demo_mode=0;
        return -1;
    }
    puts("MIDIVIS offline graphics demo - no serial I/O or audio.");
    puts("1 Bars, 2 Radial vectors, Q/Esc or close window to exit.");
    while(!closed && !*stop){
        events();
        if(closed || *stop)break;
        demo_targets(frame);
        draw();
        ++frame;
        s=lib$wait(&delay);
        if(!OK(s)){
            fprintf(stderr,"MIDIVIS demo LIB$WAIT status %08X\n",s);
            result=-1;
            break;
        }
    }
    visual_close();
    demo_mode=0;
    printf("MIDIVIS demo ended after %lu rendered frames.\n",frame);
    return result;
}

/* Return 0 on normal completion, 1 when user asks to stop at a known
 * frame boundary, -1 on ambiguous failure (caller must not send cancel).
 * Poll every other frame, about 15 Hz; rendering aims at ~30 FPS.
 * Firmware retains 1.5 ms spacing at 19200 and below; the dedicated
 * VMS build uses about two character times at faster baud rates.
 */
int visual_run(unsigned short channel,volatile sig_atomic_t *stop)
{
    unsigned int s;
    int i,tick=0,status=0x10,result=-1;
    float delay=0.033f;
    serial=channel;pending=0;ready=0;
    s=lib$get_ef(&ef);
    if(!OK(s))return -1;
    while(status==0x10){
        events();
        if(pending&&ready){
            /* Synchronise even after AST notification, then validate both
             * service and device status before exposing the new snapshot. */
            s=sys$synch(ef,&rx);
            pending=0;
            if(!OK(s)||!OK(rx.status)||rx.count!=sizeof response){
                fprintf(stderr,"MIDIVIS telemetry: service %08X IOSB %04X count %u\n",
                        s,(unsigned)rx.status,(unsigned)rx.count);
                goto finish;
            }
            status=response[0];
            for(i=0;i<N;++i){
                if(response[i+1]>127)goto finish;
                target[i]=response[i+1]/127.0;
            }
            if(status!=0x10)break;
        }
        if(closed||*stop){
            if(!pending){result=1;goto finish;}
        }else if(!pending && tick%2==0){
            if(!request())goto finish;
        }
        if(!closed)draw();
        ++tick;
        s=lib$wait(&delay);
        if(!OK(s))goto finish;
    }
    if(status==0x11)result=0;
    else if(status!=0x10)fprintf(stderr,"MIDIVIS: Pico status %02X\n",status);
finish:
    if(pending){
        /* Never free an event flag or reuse an IOSB while QIO is pending.
         * AST only accesses static ready, not X resources. */
        sys$cancel(serial);
        sys$synch(ef,&rx);
        pending=0;
    }
    lib$free_ef(&ef);
    return result;
}
