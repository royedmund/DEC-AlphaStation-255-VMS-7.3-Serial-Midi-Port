// CSIRAC Heritage Edition. Node.js: node CSIRAC.js ../MACHINE/ACMSDEMO.MID ACMSDEMO.MID
function csiracEdition(input){
  const Q=96, start=20*Q, shift=36*Q, ev=Array.from({length:10},()=>[]);let order=0;
  const be=(n,k)=>Array.from({length:k},(_,i)=>(n>>>(8*(k-i-1)))&255);
  const read32=(a,i)=>a[i]*16777216+a[i+1]*65536+a[i+2]*256+a[i+3];
  const ascii=s=>Array.from(s,c=>c.charCodeAt(0)&127);
  const vlq=n=>{if(n<0)throw Error('negative delta');let a=[n&127];while((n>>=7)>0)a.unshift((n&127)|128);return a};
  const put=(tr,t,bytes,p=1)=>{if(!Number.isInteger(t)||t<0||t>=shift)throw Error('prefix bounds');ev[tr].push({t,bytes,p,order:order++})};
  const meta=(tr,t,k,s)=>put(tr,t,[255,k,...vlq(s.length),...ascii(s)],0);
  const ch=tr=>tr===9?9:tr-1;
  const pg=(tr,t,p)=>put(tr,t,[192+ch(tr),p]);
  const cc=(tr,t,k,v)=>put(tr,t,[176+ch(tr),k,v]);
  const bend=(tr,t,v)=>put(tr,t,[224+ch(tr),v&127,v>>7]);
  const note=(tr,t,p,d,v)=>{put(tr,t,[144+ch(tr),p,v],3);put(tr,t+d,[128+ch(tr),p,0],0)};
  const init=(tr,t,p,vol,pan)=>{pg(tr,t,p);cc(tr,t,7,vol);cc(tr,t,10,pan);cc(tr,t,11,127);cc(tr,t,91,0);cc(tr,t,93,0);cc(tr,t,1,0);bend(tr,t,8192)};
  meta(0,0,3,'CSIRAC 1951 - Boot Sequence: A Digital Odyssey');
  put(0,0,[255,81,3,7,161,32],0); // 120 BPM; 20 beats = exactly 10 s
  meta(0,0,6,'1951 - CSIRAC / Colonel Bogey');
  meta(0,start,6,'Electronic expansion - valves to tape drives');
  init(1,0,80,95,64);
  // First strain, freely rendered from Alford's public-domain piano score;
  // no audio sample or claim of an exact CSIRAC tape transcription.
  const phrase=[[0,69,1],[1,66,.5],[5,66,1],[6,68,1],[7,69,1],[8,78,1],[10,78,1],[12,74,4],[16,69,1],[17,66,.5]];
  for(const [b,p,d] of phrase)note(1,Math.round(b*Q),p,Math.round(d*Q*.81),79);
  // 8-second bridge, square melody develops into electronic march.
  init(2,start,81,85,67);init(3,start,38,93,64);init(4,start,10,61,38);
  init(5,start,62,72,83);init(6,start,125,101,78);init(7,start,80,85,24);init(8,start,103,81,94);
  cc(9,start,7,100);cc(9,start,91,0);cc(9,start,93,0);
  const roots=[45,42,50,52], triads=[[57,61,64],[54,57,61],[50,54,57],[52,56,59]];
  const lead=[[69,66,0,66,68,69,78,78],[74,0,73,71,69,71,73,0],[76,73,69,66,69,73,76,78],[76,74,73,71,69,68,66,69]];
  for(let bar=0;bar<4;bar++){let t=start+bar*4*Q;
    for(let j=0;j<8;j++){let u=t+j*48,p=lead[bar][j];if(p)note(2,u,p,35,90+(j%2)*8);
      note(3,u,roots[bar]+(j%4===3?12:0),35,82+(j%2)*8);
      note(4,u+12,triads[bar][j%3]+12,13,65);
      note(9,u+18,[75,76,77][(j+bar)%3],6,76+j%3*8);
      if(j%2===0)note(9,u,36,18,91);else note(9,u,42,10,63);
      if(j===2||j===6)note(9,u,38,12,85);
      // short terminal bleeps between musical attacks
      for(let k=0;k<2;k++){let x=u+26+k*10;bend(7,x,k?11600:4100);note(7,x,83+(j*7+bar*3+k*11)%21,5,75+k*9);bend(7,x+6,8192)}
    }
    for(let j=0;j<2;j++)for(let p of triads[bar])note(5,t+j*192+48,p,65,61);
    // tape motor spin-up and braking, variable pitch and expression
    cc(6,t,11,12);bend(6,t,2300);note(6,t+2,37+bar,275,101);
    for(let k=0;k<6;k++){let u=t+20+k*45;bend(6,u,[4200,7600,11800,14500,8800,3100][k]);cc(6,u,11,[37,79,127,108,65,9][k])}
    bend(6,t+280,8192);cc(6,t+280,11,0);
    bend(8,t+286,2700);note(8,t+287,52+bar*3,70,82);bend(8,t+325,14700);bend(8,t+360,8192);
  }
  // Boundary: restore standard channel state before original edition begins.
  for(let tr=1;tr<10;tr++){bend(tr,shift-8,8192);cc(tr,shift-8,121,0);cc(tr,shift-7,123,0);cc(tr,shift-6,11,127)}
  if(String.fromCharCode(...input.slice(0,4))!=='MThd'||read32(input,4)!==6||input[9]!==1||input[11]!==10||input[13]!==96)throw Error('Expected Machine Room edition');
  let pos=14,out=Array.from(input.slice(0,14));
  for(let tr=0;tr<10;tr++){if(String.fromCharCode(...input.slice(pos,pos+4))!=='MTrk')throw Error('Track tag');let n=read32(input,pos+4),body=input.slice(pos+8,pos+8+n);pos+=8+n;
    let i=0,d=0,b;do{b=body[i++];d=d*128+(b&127)}while(b&128);
    let last=0,prefix=[];ev[tr].sort((a,b)=>a.t-b.t||a.p-b.p||a.order-b.order);
    for(const e of ev[tr]){prefix.push(...vlq(e.t-last),...e.bytes);last=e.t}
    prefix.push(...vlq(shift+d-last));out.push(...ascii('MTrk'),...be(prefix.length+body.length-i,4),...prefix,...body.slice(i));
  }
  if(pos!==input.length)throw Error('trailing data');return Uint8Array.from(out)
}
module.exports=csiracEdition;
if(require.main===module){const fs=require('fs');fs.writeFileSync(process.argv[3]||'ACMSDEMO.MID',csiracEdition(fs.readFileSync(process.argv[2]||'../MACHINE/ACMSDEMO.MID')));}
