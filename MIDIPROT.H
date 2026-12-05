/* MIDIPROT.H - portable ANSI C89 wire encoding shared by VAX/Alpha host
 * and platform-independent regression tests. No VMS or C99 dependencies.
 * Protocol source: dedicated FIRMWARE/SRC/upload.hpp in this repo.
 * A5 selects 128-byte blocks; A6 selects 1024. Both use the same CRC.
 * Byte order is explicit: length LE32, CRC BE16, SMF header BE.
 */
#ifndef MIDIPROT_H
#define MIDIPROT_H
#include <string.h>
#define MIDI_CAP (256UL*1024UL)
#define MIDI_BLOCK 128
#define MIDI_FAST_BLOCK 1024
#define MIDI_FAST_START 0xa6
/* Two four-bit steps per byte, CRC-16/CCITT-FALSE, init FFFF.
 * A tiny lookup table replaces eight shifts/branches per byte. */
static unsigned short midi_crc16(const unsigned char *p, unsigned int n)
{
    static const unsigned short table[16]={0x0000,0x1021,0x2042,0x3063,
        0x4084,0x50a5,0x60c6,0x70e7,0x8108,0x9129,0xa14a,0xb16b,
        0xc18c,0xd1ad,0xe1ce,0xf1ef};
    unsigned int c=0xffff;
    while(n--) {
        c ^= (unsigned int)*p++ << 8;
        c=((c<<4)^table[(c>>12)&15])&0xffff;
        c=((c<<4)^table[(c>>12)&15])&0xffff;
    }
    return (unsigned short)c;
}
static void midi_append_crc(unsigned char *p,unsigned int n)
{
    unsigned short c=midi_crc16(p,n);
    p[n]=(unsigned char)(c>>8);
    p[n+1]=(unsigned char)c;
}
/* Four little-endian size bytes, followed by the big-endian CRC. */
static void midi_header(unsigned char *p,unsigned long size)
{
    p[0]=(unsigned char)size;
    p[1]=(unsigned char)(size>>8);
    p[2]=(unsigned char)(size>>16);
    p[3]=(unsigned char)(size>>24);
    midi_append_crc(p,4);
}
/* Frame marker 42h is outside the CRC; only data bytes are covered. */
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
/* Match the pinned firmware's SMF chunk boundary checks. The Pico
 * still validates every event. Preserve legal trailing zero padding. */
static unsigned long midi_be32(const unsigned char *p)
{
    return ((unsigned long)p[0]<<24)|((unsigned long)p[1]<<16)|
           ((unsigned long)p[2]<<8)|p[3];
}
static int midi_valid_chunks(const unsigned char *p,unsigned long n,
                             unsigned long *logical_size)
{
    unsigned long pos,len;
    unsigned int i,tracks;
    if(!midi_valid_header(p,n))return 0;
    tracks=((unsigned int)p[10]<<8)|p[11];
    pos=8+midi_be32(p+4);
    for(i=0;i<tracks;++i){
        if(n-pos<8 || memcmp(p+pos,"MTrk",4))return 0;
        len=midi_be32(p+pos+4);pos+=8;
        if(!len||len>n-pos)return 0;
        pos+=len;
    }
    if(logical_size)*logical_size=pos;
    while(pos<n)if(p[pos++]!=0)return 0;
    return 1;
}
#endif
