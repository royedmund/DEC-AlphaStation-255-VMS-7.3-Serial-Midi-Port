// CSIRAC Heritage Edition - Colonel Bogey: Electronic Warp - Celebration
// Node.js: node CSIRAC.js ACMSDEMO.MID
function csiracEdition(){
 const Q=96, tracks=Array.from({length:17},()=>[]);let order=0;
 const be=(n,k)=>Array.from({length:k},(_,i)=>(n>>>(8*(k-i-1)))&255);
 const ascii=s=>Array.from(s,c=>c.charCodeAt(0)&127);
 const vlq=n=>{if(!Number.isInteger(n)||n<0||n>0xfffffff)throw Error('VLQ');let a=[n&127];while((n>>>=7)>0)a.unshift((n&127)|128);return a};
 const ch=tr=>tr===9?9:tr===10?8:tr-1;
 const put=(tr,b,bytes,p=1)=>{let t=Math.round(b*Q);if(t<0)throw Error('negative tick');tracks[tr].push({t,bytes,p,order:order++})};
 const meta=(tr,b,k,s)=>put(tr,b,[255,k,...vlq(s.length),...ascii(s)],0);
 const tempo=(b,bpm)=>put(0,b,[255,81,3,...be(Math.round(60000000/bpm),3)],0);
 const cc=(tr,b,k,v)=>put(tr,b,[176+ch(tr),k,v]);
 const pg=(tr,b,p)=>put(tr,b,[192+ch(tr),p]);
 const bend=(tr,b,v)=>put(tr,b,[224+ch(tr),v&127,v>>7]);
 const note=(tr,b,n,d,v)=>{if(n<0||n>127||d<=0||v<1||v>127)throw Error('note range');put(tr,b,[144+ch(tr),n,v],3);put(tr,b+d,[128+ch(tr),n,0],0)};
 const init=(tr,b,p,vol,pan)=>{pg(tr,b,p);cc(tr,b,7,vol);cc(tr,b,10,pan);cc(tr,b,11,127);cc(tr,b,91,0);cc(tr,b,93,0);cc(tr,b,1,0);bend(tr,b,8192)};
 meta(0,0,3,'CSIRAC 1951 - Colonel Bogey: Electronic Warp - Celebration');
 meta(0,0,6,'1951 - CSIRAC / Colonel Bogey');tempo(0,120);
 const names=['Square melody','Warp lead','Synth bass','Digital arpeggio','Synth harmony','Tape motor','Glitch bleeps','Sci-fi sweep','Drum machine','Orchestral strings','French horns / brass','Timpani','Orchestral woodwinds','Neon synth stabs','Dial-up modem originate','Dial-up modem answer'];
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
 ['Clock fault / orchestral pulse',152,80,87,0,4],
 ['Overclocked stutter',160,81,80,0,5],
 ['Warp drive',172,80,81,2,6],
 ['Neon symphony',180,81,80,2,7],
 ['Final transmission / orchestral lift',188,81,80,2,8],
 ['Celebration / digital jubilee',192,81,81,2,9]
 ];
 const chords=[[42,54,57,61],[42,54,57,61],[42,54,57,61],[50,54,57,62],[45,57,61,64],[52,56,59,64],[50,54,57,62],[42,54,57,61]];
 // Lift from F-sharp minor towards its relative A major, transposed
 // with the motif in the final sections. The opening itself is untouched.
 const bright=[[45,57,61,64],[45,57,61,64],[42,54,57,61],[50,54,57,62],[50,54,57,62],[45,57,61,64],[47,54,59,62],[52,56,59,64]];
 const Bjoy=[[0,69,1],[1,66,.5],[2,68,.5],[2.5,69,.5],[3,73,.5],[3.5,76,.5],[4,81,1],[5.5,76,.5],[6,78,.5],[6.5,76,.5],[7,73,.75],[8,74,.5],[8.5,73,.5],[9,71,.5],[9.5,69,.5],[10,71,.5],[10.5,73,.5],[11,76,.75],[12,80,.5],[12.5,78,.5],[13,76,.5],[13.5,73,.5],[14,69,1.75]];
 init(2,20,81,70,76);init(3,20,38,90,64);init(4,20,10,56,32);
 init(5,20,62,56,85);init(6,20,125,75,78);init(7,20,80,65,22);init(8,20,103,66,94);
 cc(9,20,7,94);cc(9,20,91,0);cc(9,20,93,0);
 for(let s=0;s<sections.length;s++){
  const [name,bpm,patch,echo,key,mode]=sections[s],start=20+s*32;
  tempo(start,bpm);meta(0,start,6,name);pg(1,start,patch);pg(2,start,echo);
  // Additional GM1 channels appear in stages; no GS expansion patches.
  if(s===3)init(10,start,48,69,42); // strings
  if(s===4)init(11,start,60,76,76); // French horn
  if(s===5)init(12,start,47,78,64); // timpani
  if(s===6)init(13,start,73,62,24); // flute
  if(s===7){pg(11,start,61);cc(11,start,7,86);cc(10,start,7,82)}
  if(s===8){cc(10,start,7,91);cc(11,start,7,93);cc(12,start,7,91);cc(13,start,7,72)}
  if(s===1){pg(4,start,98);cc(4,start,7,63)} // crystal digital plucks
  if(s===2){pg(3,start,39);pg(5,start,90)} // synth bass 2 and polysynth
  if(s===3)init(14,start,81,56,76);
  if(s>=5){cc(14,start,7,60+4*(s-5));cc(2,start,7,76+2*(s-5))}
  if(s===7){pg(4,start,80);cc(4,start,7,72);pg(5,start,90)}
  if(s>=8){cc(10,start,7,91);cc(11,start,7,93);cc(12,start,7,91);cc(13,start,7,72)}
  if(s>=7)cc(9,start,7,105);
  cc(1,start,7,100);cc(1,start,1,0);cc(2,start,1,0);bend(1,start,8192);bend(2,start,8192);
  cc(3,start,7,mode===4?75:mode>=7?99:90);cc(4,start,7,mode===4?35:mode>=7?73:62);cc(5,start,7,mode===4?65:mode>=7?67:55);
  // Every 32-beat section restates the A motif followed by its B answer.
  // The principal lead always retains the note order, even in chopped sections.
  for(const [half,phrase] of [[0,A],[16,s>=7?Bjoy:B]]){
   for(let i=0;i<phrase.length;i++){
    const [b,n,d]=phrase[i],t=start+half+b,p=n+key,vel=mode===4?83:96+(i%3)*5;
    const gate=d*(mode===4?.91:mode>=8?.71:.79);
    if((mode===5||mode===6||mode===8||mode===9)&&i%3===1){
     const count=Math.max(2,Math.min(6,Math.floor(d*4))),step=gate/count;
     for(let j=0;j<count;j++){note(1,t+j*step,p,step*.66,vel-j*4);if(j%2===1)note(2,t+j*step,p+12,step*.55,65)}
    }else{
     note(1,t,p,gate,vel);
     if(mode>=1&&mode!==4)note(2,t+.125,p+(mode===3||mode>=7?12:0),Math.max(.09,Math.min(gate*.56,.65)),mode===6?72:60);
     if(mode===2||mode===5||mode===6){
      bend(1,t, i%2?5500:10500);bend(1,t+gate*.32, i%2?12700:3300);
      bend(1,t+gate*.65, i%2?9300:11500);bend(1,t+gate+.02,8192);
     }else if(mode===3||mode>=7){bend(1,t,7100);bend(1,t+Math.min(.12,gate*.4),8192)}
    }
   }
  }
  // Fill the original motif's long rests with recognisable fragments,
  // not an unrelated melody: octave echoes of its opening falling third.
  if(mode!==4)for(const half of [0,16]){
   if(half===0){for(const [j,p] of [[2.25,69],[2.75,66],[3.5,69],[4,66]])note(2,start+half+j,p+key+(mode>=3?12:0),.18,66)}
  }
  for(let bar=0;bar<8;bar++){
   const t=start+bar*4;
   const harmony=s>=7?bright:chords;
   const [root,...triad]=(s>=7&&bar===7?[45,57,61,64]:harmony[bar]).map(n=>n+key);
   for(let j=0;j<8;j++){
    const u=t+j*.5;
    if(mode!==4||j%2===0)note(3,u,root+(mode>=7?(j%4===1||j%4===3?12:0):(j%4===3?12:0)),mode===4?.65:.31,mode===4?77:mode>=7?90+(j%2)*8:82+(j%2)*8);
    if(mode!==4||j%2===0)note(4,u+.25,triad[(j+bar)%3]+12,.14,58+(j%3)*5);
    if(s>=5)note(4,u+.005,triad[(j+1+bar)%3]+(j%4===3?24:12),.105,62+(j%2)*8);
    if(mode!==4||j%4===0)note(9,u,42,.075,54+(j%2)*12);
    if(j===0||j===4||(mode>=3&&mode!==4&&j%2===0))note(9,u,36,.16,100);
    if(j===2||j===6)note(9,u,38,.14,93);
    if(mode>=2&&mode!==4&&j%2===1&&(s<7||j===7)){
     note(9,u+.25,75+(j+bar)%3,.06,62);
     const f=u+.12; bend(7,f,mode===6?15000:4000);note(7,f,81+(bar*3+j*5)%19,.07,66);bend(7,f+.08,8192);
    }
   }
   for(const n of triad)note(5,t+.07,n,mode===4?3.55:s>=7?1.75:1.5,s>=7?68:55);
   if(mode===3||mode>=7)for(const n of triad)note(5,t+2.07,n,1.25,s>=7?72:61);
   // Bright offbeat saw chords. Two-note voicings leave the melody clear.
   if(s>=3)for(let j=0;j<(s>=7?4:2);j++){
    const u=t+(s>=7?j+.5:j*2+.5);
    for(const n of [triad[0]+12,triad[2]+12])note(14,u,n,.19,62+s*3);
   }
   // Orchestral crescendo: motif-derived strings, horn answers and
   // timpani. Keep the texture selective for the SC-55's partial budget.
   if(s>=3){
    const cell=[69,66,68,69,78,74,73,66].map(n=>n+key);
    if(s<7){
     note(10,t+.08,triad[0]+12,1.64,63+s*3);
     note(10,t+2.08,triad[1]+12,1.58,65+s*3);
    }else{
     for(let j=0;j<8;j++)note(10,t+j*.5+.035,triad[(j+bar)%3]+12,.31,76+s*2+(j%2)*7);
    }
    if(s>=4){
     if(s<7){note(11,t+.13,cell[bar]-12,.76,74);note(11,t+2.13,cell[(bar+1)%8]-12,.68,77)}
     else{note(11,t+.08,cell[bar]-12,.82,96);note(11,t+1.08,cell[(bar+1)%8]-12,.65,88);note(11,t+2.08,cell[bar]-12,1.26,96)}
    }
    if(s>=5){note(12,t+.05,root,.5,86);if(s>=7)note(12,t+2.05,root,.42,94)}
    if(s>=6){
     // Short antiphonal statements of the signature falling third.
     note(13,t+1.51,69+key+12,.19,73);note(13,t+1.76,66+key+12,.19,70);
     if(s>=7){note(13,t+3.01,68+key+12,.19,78);note(13,t+3.26,69+key+12,.19,83)}
    }
    if(s>=7){
     for(let j=0;j<8;j++)note(9,t+j*.5+.25,42,.06,62+(j%2)*8);
     if(bar%4===0)note(9,t+.09,49,.22,100);
     if(bar%4===3)for(let j=0;j<3;j++)note(9,t+3.25+j*.25,38,.09,84+j*8);
    }
    if(s>=8){
     // Racing sixteenth-note bass embellishments and drum fill.
     for(let j=0;j<8;j++)if(j%2===1)note(4,t+j*.5+.43,triad[(j+1)%3]+12,.045,71);
     if(bar===7){for(let j=0;j<4;j++)note(12,t+3+j*.25,root,.13,85+j*8)}
    }
   }
   // Digital tape motor, pitch ramp and expression envelope; sparse enough
   // to avoid overwhelming the lead or serial/DIN output.
   if(bar%2===1&&(s<7||bar===7)){
    cc(6,t,11,14);bend(6,t,2400);note(6,t+.04,38+key,1.75,85);
    for(let k=0;k<5;k++){const u=t+.15+k*.29;bend(6,u,[4700,9000,14600,10000,3600][k]);cc(6,u,11,[45,100,118,70,18][k])}
    bend(6,t+1.85,8192);cc(6,t+1.85,11,127);
   }
   if(bar===3||bar===7){bend(8,t+2.5,2700);note(8,t+2.53,57+key,1.12,76);bend(8,t+3,14300);bend(8,t+3.72,8192)}
  }
 }
 // Five evenly spaced dial-up homages, using the same two GM channels.
 // Scale the handshake in real seconds, not beats, so its acceleration is
 // independent of the composition's changing tempo. No sampled audio.
 const starts=[26,52,78,104,130], speeds=[1.10,.94,.80,.66,.52];
 const timeline=[{b:0,sec:0,bpm:120}];
 let seconds=10;
 for(let k=0;k<sections.length;k++){
  timeline.push({b:20+k*32,sec:seconds,bpm:sections[k][1]});
  seconds+=32*60/sections[k][1];
 }
 function beatAt(sec){
  let seg=timeline[0];
  for(const x of timeline)if(x.sec<=sec)seg=x;
  return seg.b+(sec-seg.sec)*seg.bpm/60;
 }
 for(let pass=0;pass<5;pass++){
  const at=b=>beatAt(starts[pass]+b*60/152*speeds[pass]);
  const modBend=(tr,b,v)=>bend(tr,at(b),Math.max(0,Math.min(16383,Math.round(v))));
  const modNote=(tr,b,n,d,v)=>note(tr,at(b),n,at(b+d)-at(b),v);
  const modCC=(tr,b,k,v)=>cc(tr,at(b),k,v);
  meta(0,at(0),6,'Dial-up modem '+(pass+1)+' of 5 - dial, answer, negotiate, connect');
  init(15,at(0),pass>=3?81:80,82,40);
  init(16,at(0),pass>=2?81:80,78,88);
  // Duck accompaniment briefly, leaving the lead, bass and rhythm audible.
  for(const tr of [4,5,14])modCC(tr,0,11,74);
  function modemTone(tr,b,hz,d,v){
   const sem=69+12*Math.log2(hz/440),n=Math.round(sem);
   // Later handshakes deliberately drift sharp/flat and add modulation.
   const drift=pass*170*(Math.floor(b*10)%2?1:-1);
   modBend(tr,b,8192+(sem-n)*4096+drift);
   modNote(tr,b,n,d,v);
  }
  modemTone(15,0,350,.64,74);modemTone(16,0,440,.64,74);
  const digits=[[697,1209],[770,1336],[852,1477],[941,1336],[697,1477],[770,1209]];
  for(let k=0;k<digits.length;k++){
   const b=.8+k*.25;
   modemTone(15,b,digits[k][0],.15,90);modemTone(16,b,digits[k][1],.15,88);
  }
  modemTone(15,2.5,440,.55,80);modemTone(16,2.5,480,.55,78);
  modemTone(15,3.25,440,.55,80);modemTone(16,3.25,480,.55,78);
  modCC(16,3.95,1,pass*14);
  modemTone(16,4,2100,1.25,100);
  modemTone(15,4.35,1300,.6,88);
  for(let k=0;k<16;k++){
   const b=5.5+k*.125;
   modemTone(15,b,[1200,2200,1200,2200,2200,1200,1200,2200][k%8],.083,96-k%3*5);
   modemTone(16,b+.05,[1650,1850,1850,1650][k%4],.06,82);
  }
  for(let k=0;k<4;k++){
   const b=7.75+k*.8;
   modemTone(15,b,1450+k*175,.61,93);
   for(let j=1;j<=5;j++)modBend(15,b+j*.10,8192+([3500,11000,15000,6500,8192][j-1]-8192)*(1+pass*.12));
   modemTone(16,b+.12,2500-k*220,.48,84);
   for(let j=1;j<=4;j++)modBend(16,b+.12+j*.09,8192+([12500,4000,11500,8192][j-1]-8192)*(1+pass*.12));
  }
  for(let k=0;k<24;k++){
   const b=11+k*.10;
   modemTone(k%2?16:15,b,[980,2100,1300,1850,2225,1650,1200][(k*5)%7],.065,85+k%4*3);
  }
  // All five handshakes resolve into Colonel Bogey's signature motif.
  for(const [b,n] of [[13.5,69],[14,66],[14.5,68],[15,69]]){
   modBend(15,b,8192);modNote(15,b,n+24,.29,87);
  }
  for(const tr of [15,16]){modBend(tr,15.75,8192);modCC(tr,15.75,1,0);modCC(tr,15.75,120,0);modCC(tr,15.75,123,0)}
  for(const tr of [4,5,14])modCC(tr,16,11,127);
  meta(0,at(16),6,'Modem '+(pass+1)+' connected - electronic celebration resumes');
 }
 // Return to the dry original motif: the computer winds back to 1951.
 const wind=20+sections.length*32;
 // A decelerating four-bar coda sheds the orchestra, drums and synths
 // in stages, returning the falling-third figure to a lone square wave.
 tempo(wind,168);meta(0,wind,6,'Celebration echoes - gradual power down');
 pg(1,wind,80);bend(1,wind,8192);cc(1,wind,7,95);
 for(const [b,n,d] of [[0,71,1],[1,68,.65],[2,70,.5],[2.5,71,.5],[3,80,.7],[4,71,1],[5,68,.65],[6,70,.5],[6.5,71,.5],[7,76,.7],[8,69,1],[9,66,.65],[10,68,.5],[10.5,69,.5],[11,78,.7],[12,69,1],[13,66,.5]])note(1,wind+b,n,d,Math.max(79,101-Math.floor(b)*2));
 for(let k=0;k<8;k++){
  const t=wind+k*.5;note(3,t,47+(k%2?12:0),.28,82-k*3);
  note(4,t+.25,[59,63,66,71][k%4],.12,75-k*4);
  if(k%2===0)note(9,t,36,.14,92-k*5);else note(9,t,42,.07,60-k*3);
 }
 for(const n of [59,63,66])note(5,wind+.08,n,3.5,66);
 note(10,wind+.1,71,3.3,72);note(11,wind+.15,66,2.8,73);
 tempo(wind+4,148);
 for(let k=0;k<4;k++){note(3,wind+4+k,47,.27,60-k*6);note(2,wind+4+k+.25,[71,68,70,71][k]+12,.15,58-k*5)}
 tempo(wind+8,132);tempo(wind+12,120);
 const cutoff=wind+16;
 // Hard stop including residual release tails. One beat of silence before
 // the exact original ten-second opening is replayed, entirely alone.
 for(let tr=1;tr<17;tr++){cc(tr,cutoff,120,0);cc(tr,cutoff,123,0);bend(tr,cutoff,8192);cc(tr,cutoff,1,0);cc(tr,cutoff,91,0);cc(tr,cutoff,93,0)}
 tempo(cutoff,120);meta(0,cutoff,6,'Power down - silence');
 const endStart=cutoff+1;
 meta(0,endStart,6,'1951 - final square-wave reprise');
 init(1,endStart,80,95,64);
 for(const [b,n,d] of motif)note(1,endStart+b,n,Math.round(d*Q*.81)/Q,79);
 const end=endStart+20;
 for(let tr=0;tr<17;tr++)put(tr,end,[255,47,0],9);
 const out=[...ascii('MThd'),...be(6,4),...be(1,2),...be(17,2),...be(Q,2)];
 for(const tr of tracks){tr.sort((a,b)=>a.t-b.t||a.p-b.p||a.order-b.order);let last=0,body=[];
  for(const e of tr){body.push(...vlq(e.t-last),...e.bytes);last=e.t}
  out.push(...ascii('MTrk'),...be(body.length,4),...body);
 }
 return Uint8Array.from(out);
}
module.exports=csiracEdition;
if(require.main===module){const fs=require('fs');fs.writeFileSync(process.argv[3]||process.argv[2]||'ACMSDEMO.MID',csiracEdition());}
