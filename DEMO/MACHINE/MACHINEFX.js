/* ACMS Boot Sequence — Machine Room edition. GM1 only.
 * Run: node MACHINEFX.js ../ACMSDEMO.MID ACMSDEMO.MID
 * Preserve melody, bass, tempo and harmony; replace/add mechanical FX.
 */
function machineEdition(input){
 const B=384,end=96*B+96;
 const ascii=s=>Array.from(s,c=>c.charCodeAt(0)&127);
 const be=(n,k)=>Array.from({length:k},(_,i)=>(n>>>(8*(k-i-1)))&255);
 const read32=(a,i)=>a[i]*16777216+a[i+1]*65536+a[i+2]*256+a[i+3];
 const vlq=n=>{let a=[n&127];while((n>>=7)>0)a.unshift((n&127)|128);return a;};
 let pos=14, tracks=[];
 if(String.fromCharCode(...input.slice(0,4))!=='MThd'||read32(input,4)!==6||input[9]!==1||input[11]!==10||input[13]!==96)throw Error('Expected original ACMS demo');
 for(let i=0;i<10;i++){if(String.fromCharCode(...input.slice(pos,pos+4))!=='MTrk')throw Error('Track tag');let n=read32(input,pos+4);tracks.push(Array.from(input.slice(pos+8,pos+8+n)));pos+=8+n;}
 if(pos!==input.length)throw Error('Unexpected trailing bytes');
 let seq=0;
 function parse(body){let p=0,t=0,ev=[];const read=()=>{let n=0,b;do{b=body[p++];n=n*128+(b&127);}while(b&128);return n;};while(p<body.length){t+=read();let start=p,s=body[p++];if(s===255){p++;let len=read();p+=len;}else if(s===240||s===247){let len=read();p+=len;}else if(s>=128&&s<240)p+=((s&224)===192?1:2);else throw Error('Expected explicit status');let bytes=body.slice(start,p);ev.push({t,bytes,priority:s===255?(bytes[1]===47?9:0):((s&240)===128||((s&240)===144&&!bytes[2]))?2:(s&240)===144?4:1,seq:seq++});}return ev;}
 const T={6:[],7:[],8:parse(tracks[8]),9:parse(tracks[9])};
 const E=(tr,t,bytes,priority=3)=>{if(t<0||t>end)throw Error('Time range');T[tr].push({t,bytes,priority,seq:seq++});};
 const ch=tr=>tr===9?9:tr-1;
 const name=(tr,s)=>E(tr,0,[255,3,...vlq(s.length),...ascii(s)],0);
 const pg=(tr,t,p)=>E(tr,t,[192+ch(tr),p],1);
 const cc=(tr,t,k,v)=>E(tr,t,[176+ch(tr),k,v],1);
 const bend=(tr,t,v)=>E(tr,t,[224+ch(tr),v&127,v>>7],1);
 const note=(tr,t,p,d,v)=>{E(tr,t,[144+ch(tr),p,v],4);E(tr,t+d,[128+ch(tr),p,0],2);};
 // Simulate spinning capstan/reel motor using pitch and expression ramps.
 name(6,'Tape drives - capstan spin and rewind');pg(6,0,125);cc(6,0,7,107);cc(6,0,91,10);cc(6,0,10,88);cc(6,0,1,0);
 function motor(bar,offset,duration,pitch,vel,pan,reverse=false){let t=bar*B+offset;
   cc(6,t,10,pan);cc(6,t,11,12);bend(6,t,reverse?13600:2400);note(6,t+3,pitch,duration,vel);
   const curve=reverse?[13000,14800,11800,9000,5200,1200]:[4500,8700,12400,11200,9500,2200];
   const expr=[56,105,127,110,73,10];
   for(let i=0;i<6;i++){let a=t+Math.floor(duration*(i+1)/7);bend(6,a,curve[i]);cc(6,a,11,expr[i]);}
   bend(6,t+duration+4,8192);cc(6,t+duration+4,11,0);
 }
 for(let b=0;b<94;b+=2){let intro=b<8||b>=56&&b<60;let busy=b>=24&&b<56||b>=72&&b<88;motor(b,12,intro?620:busy?280:420,37+(b%6),intro?111:busy?98:103,b%4?33:94,b%8===6);if(busy)motor(b+1,28,245,46+(b%4),91,b%4?94:33,true);}
 motor(94,18,630,36,110,64,true);
 // Monophonic terminal data pulses and frequency hops.
 name(7,'Teletypes, core-memory chirps and modem data');pg(7,0,80);cc(7,0,7,96);cc(7,0,91,4);cc(7,0,10,23);cc(7,0,11,116);
 function chirp(t,p,d,v,up){bend(7,t,up?3800:12400);note(7,t+1,p,d,v);bend(7,t+Math.max(2,Math.floor(d*.65)),up?13600:2700);bend(7,t+d+2,8192);}
 for(let b=0;b<94;b++){
   let t=b*B,intro=b<8, sparse=b>=56&&b<60, busy=b>=72&&b<88;
   let starts=intro||sparse?[24,168,276]:busy?[154,300]:b%2===0?[108,300]:[252];
   cc(7,t,10,b%2?101:23);
   for(let k=0;k<starts.length;k++){let count=intro||sparse?5:busy?4:3;for(let j=0;j<count;j++){
     let p=82+((b*3+k*7+j*11)%23);chirp(t+starts[k]+j*12,p,6+(j%2),88+(j%3)*8,j%2===0);
   }}
 }
 for(let j=0;j<6;j++)chirp(95*B+30+j*32,95-j*4,10,90-j*6,false);
 // Additional sci-fi and motor sounds in previously unused FX bars.
 for(let b of [5,9,13,17,21,25,29,33,37,41,45,49,53,57,61,65,69,73,77,81,85,89,93]){
   let t=b*B+72;pg(8,t,b%8===1?103:b%8===5?95:125);cc(8,t,7,96);cc(8,t,10,b%4===1?85:42);bend(8,t,3600);note(8,t+4,48+(b%7)*3,150,98);bend(8,t+48,13400);bend(8,t+102,10400);bend(8,t+156,8192);
 }
 // Relay and paper tape punches on GM standard kit claves and woodblocks.
 for(let b=0;b<94;b++){let t=b*B,intro=b<8||b>=56&&b<60;
   let offsets=intro?[16,32,64,112,128,160,208,224,272,304,320,352]:[19,67,115,163,211,259,307,355];
   offsets.forEach((o,i)=>note(9,t+o,[75,76,77][(b+i)%3],5,intro?91+(i%3)*8:70+(i%4)*7));
 }
 for(let i=0;i<7;i++)note(9,95*B+56+i*29,[75,77,76][i%3],5,95-i*7);
 for(let tr of [6,7]){bend(tr,end-12,8192);cc(tr,end-8,123,0);E(tr,end,[255,47,0],9);}
 for(let tr of [6,7,8,9]){let last=0,body=[];T[tr].sort((a,b)=>a.t-b.t||a.priority-b.priority||a.seq-b.seq);for(let e of T[tr]){body.push(...vlq(e.t-last),...e.bytes);last=e.t;}tracks[tr]=body;}
 let out=Array.from(input.slice(0,14));for(let body of tracks)out.push(...ascii('MTrk'),...be(body.length,4),...body);
 return Uint8Array.from(out);
}
if(typeof module!=='undefined'){module.exports=machineEdition;if(require.main===module){const fs=require('fs');fs.writeFileSync(process.argv[3]||'ACMSDEMO.MID',machineEdition(fs.readFileSync(process.argv[2])));}}
