// CSIRAC Heritage Edition - Colonel Bogey: Electronic Warp
// Node.js: node CSIRAC.js ACMSDEMO.MID
function csiracEdition(){
 const Q=96, tracks=Array.from({length:10},()=>[]);let order=0;
 const be=(n,k)=>Array.from({length:k},(_,i)=>(n>>>(8*(k-i-1)))&255);
 const ascii=s=>Array.from(s,c=>c.charCodeAt(0)&127);
 const vlq=n=>{if(!Number.isInteger(n)||n<0||n>0xfffffff)throw Error('VLQ');let a=[n&127];while((n>>>=7)>0)a.unshift((n&127)|128);return a};
 const ch=tr=>tr===9?9:tr-1;
 const put=(tr,b,bytes,p=1)=>{let t=Math.round(b*Q);if(t<0)throw Error('negative tick');tracks[tr].push({t,bytes,p,order:order++})};
 const meta=(tr,b,k,s)=>put(tr,b,[255,k,...vlq(s.length),...ascii(s)],0);
 const tempo=(b,bpm)=>put(0,b,[255,81,3,...be(Math.round(60000000/bpm),3)],0);
 const cc=(tr,b,k,v)=>put(tr,b,[176+ch(tr),k,v]);
 const pg=(tr,b,p)=>put(tr,b,[192+ch(tr),p]);
 const bend=(tr,b,v)=>put(tr,b,[224+ch(tr),v&127,v>>7]);
 const note=(tr,b,n,d,v)=>{if(n<0||n>127||d<=0||v<1||v>127)throw Error('note range');put(tr,b,[144+ch(tr),n,v],3);put(tr,b+d,[128+ch(tr),n,0],0)};
 const init=(tr,b,p,vol,pan)=>{pg(tr,b,p);cc(tr,b,7,vol);cc(tr,b,10,pan);cc(tr,b,11,127);cc(tr,b,91,0);cc(tr,b,93,0);cc(tr,b,1,0);bend(tr,b,8192)};
 meta(0,0,3,'CSIRAC 1951 - Colonel Bogey: Electronic Warp');
 meta(0,0,6,'1951 - CSIRAC / Colonel Bogey');tempo(0,120);
 const names=['Square melody','Warp lead','Synth bass','Digital arpeggio','Synth harmony','Tape motor','Glitch bleeps','Sci-fi sweep','Drum machine'];
 names.forEach((n,i)=>meta(i+1,0,3,n));
 init(1,0,80,95,64);
 // Exact ten-second opening from the previous CSIRAC Heritage Edition.
 const motif=[[0,69,1],[1,66,.5],[5,66,1],[6,68,1],[7,69,1],[8,78,1],[10,78,1],[12,74,4],[16,69,1],[17,66,.5]];
 for(const [b,n,d] of motif)note(1,b,n,Math.round(d*Q*.81)/Q,79);
 // The original opening contour is the recurring A phrase. B is a new
 // answer, derived from the same falling third and rising scalar figure.
 const A=motif.slice(0,8);
 const B=[[0,69,1],[1,66,.5],[2.5,66,.5],[3,68,.5],[3.5,69,.5],[4,76,1],[6,76,1],[8,74,1],[9,73,1],[10,71,1],[11,69,1],[12,68,1],[13,66,2.5]];
 const sections=[
 ['Valve to transistor',120,80,81,0,0],
 ['Electro march',128,81,80,0,1],
 ['Tape speed wobble',136,80,84,0,2],
 ['Digital pop chorus',144,81,80,0,3],
 ['Clock fault / half-time illusion',112,80,87,0,4],
 ['Overclocked stutter',156,81,80,0,5],
 ['Warp drive',164,80,81,2,6],
 ['Neon reprise',144,81,80,0,7],
 ['Final transmission',132,80,81,0,8]
 ];
 const chords=[[42,54,57,61],[42,54,57,61],[42,54,57,61],[50,54,57,62],[45,57,61,64],[52,56,59,64],[50,54,57,62],[42,54,57,61]];
 init(2,20,81,70,76);init(3,20,38,90,64);init(4,20,10,56,32);
 init(5,20,62,56,85);init(6,20,125,75,78);init(7,20,80,65,22);init(8,20,103,66,94);
 cc(9,20,7,94);cc(9,20,91,0);cc(9,20,93,0);
 for(let s=0;s<sections.length;s++){
  const [name,bpm,patch,echo,key,mode]=sections[s],start=20+s*32;
  tempo(start,bpm);meta(0,start,6,name);pg(1,start,patch);pg(2,start,echo);
  cc(1,start,7,100);cc(1,start,1,0);cc(2,start,1,0);bend(1,start,8192);bend(2,start,8192);
  cc(3,start,7,mode===4?75:90);cc(4,start,7,mode===4?35:56);cc(5,start,7,mode===4?65:52);
  // Every 32-beat section restates the A motif followed by its B answer.
  // The principal lead always retains the note order, even in chopped sections.
  for(const [half,phrase] of [[0,A],[16,B]]){
   for(let i=0;i<phrase.length;i++){
    const [b,n,d]=phrase[i],t=start+half+b,p=n+key,vel=mode===4?83:96+(i%3)*5;
    const gate=d*(mode===4?.91:.79);
    if((mode===5||mode===6)&&i%3===1){
     const count=Math.max(2,Math.min(6,Math.floor(d*4))),step=gate/count;
     for(let j=0;j<count;j++){note(1,t+j*step,p,step*.66,vel-j*4);if(j%2===1)note(2,t+j*step,p+12,step*.55,65)}
    }else{
     note(1,t,p,gate,vel);
     if(mode>=1&&mode!==4)note(2,t+.125,p+(mode===3||mode===7?12:0),Math.max(.09,Math.min(gate*.56,.65)),mode===6?72:60);
     if(mode===2||mode===5||mode===6){
      bend(1,t, i%2?5500:10500);bend(1,t+gate*.32, i%2?12700:3300);
      bend(1,t+gate*.65, i%2?9300:11500);bend(1,t+gate+.02,8192);
     }else if(mode===3||mode===7){bend(1,t,6500);bend(1,t+Math.min(.12,gate*.4),8192)}
    }
   }
  }
  // Fill the original motif's long rests with recognisable fragments,
  // not an unrelated melody: octave echoes of its opening falling third.
  if(mode!==4)for(const half of [0,16]){
   if(half===0){for(const [j,p] of [[2.25,69],[2.75,66],[3.5,69],[4,66]])note(2,start+half+j,p+key+(mode>=3?12:0),.18,66)}
  }
  for(let bar=0;bar<8;bar++){
   const t=start+bar*4,[root,...triad]=chords[bar].map(n=>n+key);
   for(let j=0;j<8;j++){
    const u=t+j*.5;
    if(mode!==4||j%2===0)note(3,u,root+(j%4===3?12:0),mode===4?.65:.34,mode===4?77:82+(j%2)*8);
    if(mode!==4||j%2===0)note(4,u+.25,triad[(j+bar)%3]+12,.14,58+(j%3)*5);
    if(mode!==4||j%4===0)note(9,u,42,.075,54+(j%2)*12);
    if(j===0||j===4||(mode>=3&&mode!==4&&j%2===0))note(9,u,36,.16,100);
    if(j===2||j===6)note(9,u,38,.14,93);
    if(mode>=2&&mode!==4&&j%2===1){
     note(9,u+.25,75+(j+bar)%3,.06,62);
     const f=u+.12; bend(7,f,mode===6?15000:4000);note(7,f,81+(bar*3+j*5)%19,.07,66);bend(7,f+.08,8192);
    }
   }
   for(const n of triad)note(5,t+.07,n,mode===4?3.55:1.5,55);
   if(mode===3||mode===7)for(const n of triad)note(5,t+2.07,n,1.25,61);
   // Digital tape motor, pitch ramp and expression envelope; sparse enough
   // to avoid overwhelming the lead or serial/DIN output.
   if(bar%2===1){
    cc(6,t,11,14);bend(6,t,2400);note(6,t+.04,38+key,1.75,85);
    for(let k=0;k<5;k++){const u=t+.15+k*.29;bend(6,u,[4700,9000,14600,10000,3600][k]);cc(6,u,11,[45,100,118,70,18][k])}
    bend(6,t+1.85,8192);cc(6,t+1.85,11,127);
   }
   if(bar===3||bar===7){bend(8,t+2.5,2700);note(8,t+2.53,57+key,1.12,76);bend(8,t+3,14300);bend(8,t+3.72,8192)}
  }
 }
 // Return to the dry original motif: the computer winds back to 1951.
 const endStart=20+sections.length*32;tempo(endStart,120);meta(0,endStart,6,'1951 - final square-wave reprise');
 pg(1,endStart,80);cc(1,endStart,1,0);bend(1,endStart,8192);cc(1,endStart,7,95);
 for(const [b,n,d] of A)note(1,endStart+b,n,Math.round(d*Q*.81)/Q,79);
 note(1,endStart+16,66,1.8,76);
 const end=endStart+19;
 for(let tr=1;tr<10;tr++){bend(tr,end-.5,8192);cc(tr,end-.5,1,0);cc(tr,end-.5,123,0)}
 for(let tr=0;tr<10;tr++)put(tr,end,[255,47,0],9);
 const out=[...ascii('MThd'),...be(6,4),...be(1,2),...be(10,2),...be(Q,2)];
 for(const tr of tracks){tr.sort((a,b)=>a.t-b.t||a.p-b.p||a.order-b.order);let last=0,body=[];
  for(const e of tr){body.push(...vlq(e.t-last),...e.bytes);last=e.t}
  out.push(...ascii('MTrk'),...be(body.length,4),...body);
 }
 return Uint8Array.from(out);
}
module.exports=csiracEdition;
if(require.main===module){const fs=require('fs');fs.writeFileSync(process.argv[3]||process.argv[2]||'ACMSDEMO.MID',csiracEdition());}
