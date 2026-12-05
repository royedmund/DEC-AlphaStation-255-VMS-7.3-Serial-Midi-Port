/* Portable protocol tests, including literal expected CRCs. */
#include <assert.h>
#include <stdio.h>
#include "MIDIPROT.H"
int main(void)
{
    unsigned char p[131],d[128],s[14]={'M','T','h','d',0,0,0,6,0,0,0,1,0,96};
    unsigned int i;
    assert(midi_crc16((const unsigned char*)"123456789",9)==0x29b1);
    assert(midi_crc16(d,0)==0xffff);
    midi_header(p,0x40000UL);
    assert(p[0]==0 && p[1]==0 && p[2]==4 && p[3]==0);
    assert(p[4]==0x48 && p[5]==0x4);
    for(i=0;i<128;++i) d[i]=(unsigned char)i;
    midi_block(p,d,128);
    assert(p[0]==0x42 && !memcmp(p+1,d,128));
    assert(p[129]==0x18 && p[130]==0x0);
    midi_block(p,d,1);
    assert(p[1]==0 && p[2]==0xe1 && p[3]==0xf0);
    assert(midi_valid_header(s,14));
    s[9]=2; assert(!midi_valid_header(s,14)); s[9]=0;
    s[12]=0x80; assert(!midi_valid_header(s,14)); s[12]=0;
    assert(!midi_valid_header(s,13));
    assert(!midi_valid_header(s,MIDI_CAP+1));
    puts("MIDI protocol tests passed");
    return 0;
}
