/**
 * Native upload state machine, hardware independent, MIT.
 * A5 (128 bytes) or A6 (1024 bytes) -> ACK; LE length + BE CRC -> ACK; each 42 block contains
 * min(blockSize, remaining) data bytes + BE CRC. 55 queries arena usage,
 * 18 cancels at a block boundary. PLAY and heartbeat handled by player.cpp.
 * 0 means no reply; Explicit CRC rejection rewinds the current block; host retries only on NAK.
 * Caller owns FileCap-byte arena and timeout; validate before playback.
 */
#pragma once
#include <cstdint>
#include <cstddef>
#include "smf.hpp"
// Single-byte responses, stop-and-wait, no unsolicited serial bytes.
// CRC-16/CCITT-FALSE (poly 1021, init FFFF, no reflection).
constexpr uint32_t FileCap=256*1024;
inline uint16_t crc16(uint16_t c,uint8_t b){
 static constexpr uint16_t table[16]={0,0x1021,0x2042,0x3063,0x4084,0x50a5,0x60c6,0x70e7,0x8108,0x9129,0xa14a,0xb16b,0xc18c,0xd1ad,0xe1ce,0xf1ef};
 c^=uint16_t(b)<<8;c=uint16_t((c<<4)^table[c>>12]);return uint16_t((c<<4)^table[c>>12]);
}
struct Upload {
 enum Phase {Idle,Size,SizeHi,SizeLo,Block,Data,CrcHi,CrcLo,Ready};
 Phase phase=Idle;uint8_t*file;uint32_t size=0,used=0;unsigned hdr=0,left=0,blockSize=128;uint32_t blockStart=0;
 uint16_t crc=0xffff,received=0;
 explicit Upload(uint8_t*p):file(p){}
 void reset(){phase=Idle;size=used=0;hdr=left=0;blockSize=128;crc=0xffff;}
 // 0 means no reply. A5 legacy / A6 fast handshake; 4-byte LE size + BE CRC;
 // B block, up to negotiated blockSize bytes (last implicit), BE CRC. ACK=06.
 // At block boundary 18 cancel; 50 play only after validation.
 uint8_t byte(uint8_t b){
  switch(phase){
   case Idle:if(b==0xa5||b==0xa6){reset();blockSize=b==0xa6?1024:128;phase=Size;return 6;}return 0;
   case Size:crc=crc16(crc,b);size|=uint32_t(b)<<(8*hdr++);if(hdr==4)phase=SizeHi;return 0;
   case SizeHi:received=uint16_t(b)<<8;phase=SizeLo;return 0;
   case SizeLo:if((received|b)!=crc){reset();return 0x16;}if(size<14||size>FileCap){reset();return 0x17;}phase=Block;return 6;
   case Block:if(b==0x55)return uint8_t(0x80+used*100/FileCap);if(b==0x18){reset();return 0x12;}if(b!=0x42){reset();return 0x15;}blockStart=used;left=(size-used>blockSize)?blockSize:unsigned(size-used);crc=0xffff;phase=Data;return 0;
   case Data:file[used++]=b;crc=crc16(crc,b);if(!--left)phase=CrcHi;return 0;
   case CrcHi:received=uint16_t(b)<<8;phase=CrcLo;return 0;
   case CrcLo:if((received|b)!=crc){used=blockStart;phase=Block;return 0x16;}phase=used==size?Ready:Block;return 6;
   case Ready:if(b==0x55)return uint8_t(0x80+used*100/FileCap);if(b==0x18){reset();return 0x12;}return 0x15; // main handles PLAY
  }return 0;
 }
};
