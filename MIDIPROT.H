/* MIDIPROT.H - portable ANSI C89 wire encoding shared by VAX/Alpha host
 * and platform-independent regression tests. No VMS or C99 dependencies.
 * Protocol source: Workstation MIDI firmware upload.hpp, commit 6779b30.
 * Byte order is explicit: length LE32, CRC BE16, SMF header BE.
 */
#ifndef MIDIPROT_H
#define MIDIPROT_H
#include <string.h>
#define MIDI_CAP (256UL*1024UL)
#define MIDI_BLOCK 128
static unsigned short midi_crc16(const unsigned char *p, unsigned int n)
{
    unsigned int c=0xffff, i;
    while(n--) {
        c ^= (unsigned int)*p++ << 8;
        for(i=0;i<8;++i)
            c=((c<<1)^((c&0x8000)?0x1021:0))&0xffff;
    }
    return (unsigned short)c;
}
static void midi_append_crc(unsigned char *p,unsigned int n)
{
    unsigned short c=midi_crc16(p,n);
    p[n]=(unsigned char)(c>>8);
    p[n+1]=(unsigned char)c;
}
static void midi_header(unsigned char *p,unsigned long size)
{
    p[0]=(unsigned char)size;
    p[1]=(unsigned char)(size>>8);
    p[2]=(unsigned char)(size>>16);
    p[3]=(unsigned char)(size>>24);
    midi_append_crc(p,4);
}
static void midi_block(unsigned char *p,const unsigned char *data,unsigned int n)
{
    p[0]=0x42;
    memcpy(p+1,data,n);
    midi_append_crc(p+1,n);
}
/* Conservative preflight, not a replacement for Pico SMF validation. */
static int midi_valid_header(const unsigned char *p,unsigned long n)
{
    unsigned long h;
    unsigned int fmt,tracks,division;
    if(n<14 || n>MIDI_CAP || memcmp(p,"MThd",4)) return 0;
    h=((unsigned long)p[4]<<24)|((unsigned long)p[5]<<16)|
      ((unsigned long)p[6]<<8)|p[7];
    fmt=((unsigned int)p[8]<<8)|p[9];
    tracks=((unsigned int)p[10]<<8)|p[11];
    division=((unsigned int)p[12]<<8)|p[13];
    return h>=6 && h<=n-8 && fmt<=1 && tracks>=1 && tracks<=64 &&
           (fmt!=0 || tracks==1) && division && !(division&0x8000);
}
#endif
