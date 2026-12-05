// Host C89 encoder versus actual dedicated firmware state machine.
#include "../../MIDIPROT.H"
#include "upload.hpp"
#include <cassert>
#include <vector>
#include <cstdio>
int main(){
 std::vector<uint8_t> arena(FileCap+2,0xa7);
 Upload u(arena.data()+1);
 unsigned char header[6],frame[MIDI_FAST_BLOCK+3],data[MIDI_FAST_BLOCK];
 for(unsigned i=0;i<sizeof data;++i)data[i]=uint8_t(i);
 for(unsigned mode=0;mode<2;++mode){
  unsigned block=mode?MIDI_FAST_BLOCK:MIDI_BLOCK;
  unsigned size=block+1;
  assert(u.byte(mode?MIDI_FAST_START:0xa5)==6);
  midi_header(header,size);
  for(unsigned i=0;i<6;++i)assert(u.byte(header[i])==(i==5?6:0));
  midi_block(frame,data,block);
  frame[block+2]^=1;
  for(unsigned i=0;i<block+3;++i)assert(u.byte(frame[i])==(i==block+2?0x16:0));
  assert(u.used==0);
  frame[block+2]^=1;
  for(unsigned i=0;i<block+3;++i)assert(u.byte(frame[i])==(i==block+2?6:0));
  midi_block(frame,data+7,1);
  for(unsigned i=0;i<4;++i)assert(u.byte(frame[i])==(i==3?6:0));
  assert(u.phase==Upload::Ready&&u.used==size);
  assert(!memcmp(u.file,data,block)&&u.file[block]==7);
  assert(arena.front()==0xa7&&arena.back()==0xa7);
  assert(u.byte(0x18)==0x12);
 }
 std::puts("VMS encoder / Pico upload interoperability passed");
}
