/* Original ACMS tribute; standalone GM1 composition generator. Run node ACMSDEMO.js. */
function compose(){
 const Q=96,B=384, bars=96, end=bars*B+96, T=Array.from({length:10},()=>[]);let seq=0;
 const E=(tr,t,bytes,priority=3)=>T[tr].push({t,bytes,priority,seq:seq++});
 const ascii=s=>Array.from(s,c=>c.charCodeAt(0)&127);
 const vlq=n=>{let a=[n&127];while((n>>=7)>0)a.unshift((n&127)|128);return a;};
 const meta=(tr,t,type,data)=>E(tr,t,[255,type,...vlq(data.length),...data],0);
 const name=(tr,s)=>meta(tr,0,3,ascii(s));
 const tempo=(bar,bpm)=>{let u=Math.round(60000000/bpm);meta(0,bar*B,81,[u>>16,(u>>8)&255,u&255]);};
 const mark=(bar,s)=>meta(0,bar*B,6,ascii(s));
 const pg=(tr,t,p)=>E(tr,t,[192+tr-1,p],1);
 const cc=(tr,t,k,v)=>E(tr,t,[176+tr-1,k,v],1);
 const bend=(tr,t,v)=>E(tr,t,[224+tr-1,v&127,v>>7],1);
 const note=(tr,t,p,d,v)=>{if(p<0||p>127||t<0||d<1||t+d>end)throw Error('note range');E(tr,t,[144+tr-1,p,v],4);E(tr,t+d,[128+tr-1,p,0],2);};
 // Track 9 uses the standard GM drum channel 10.
 const drum=(t,p,d,v)=>{E(9,t,[153,p,v],4);E(9,t+d,[137,p,0],2);};
 name(0,'Boot Sequence: A Digital Odyssey');meta(0,0,2,ascii('Original composition for the ACMS demo project; not an official anthem'));
 meta(0,0,1,ascii('A tribute to Digital Equipment Corporation, PDP-1, PDP-8, PDP-11, VAX/VMS and Alpha'));
 meta(0,0,88,[4,2,24,8]);meta(0,0,89,[255,1]);
 const sections=[[0,124,'1960s - Power on / paper tape'],[8,132,'PDP-1 and PDP-8 - logic and pulses'],[24,136,'PDP-11 - the machine room'],[40,140,'VAX/VMS - cluster online'],[56,136,'Alpha - rising clock'],[72,144,'2000s - networked future'],[88,138,'ACMS - keep history alive'],[94,120,'System shutdown']];
 for(const [b,bpm,s] of sections){tempo(b,bpm);mark(b,s);}
 const parts=[['CPU lead - square / saw',80,100,76,18],['Clock bass - Synth Bass 1',38,105,64,8],['Core memory - Crystal',98,75,36,26],['Logic gates - Polysynth',90,72,86,18],['VAX fanfare - Synth Brass 1',62,83,52,20],['Tape reel - Sweep Pad',95,65,100,28],['Terminal beeps - Square',80,64,24,12],['Machine FX - GM programs',103,74,64,25]];
 parts.forEach(([s,p,vol,pan,rev],i)=>{let tr=i+1;name(tr,s);pg(tr,0,p);cc(tr,0,7,vol);cc(tr,0,10,pan);cc(tr,0,11,127);cc(tr,0,91,rev);bend(tr,0,8192);});
 name(9,'Machine rhythm - GM standard kit');E(9,0,[185,7,94],1);E(9,0,[185,10,64],1);
 // D minor home, F-major lift, A-major turnaround.
 const D=[38,62,65,69,72],Bb=[34,58,62,65,69],F=[41,60,65,69,72],C=[36,60,64,67,72],G=[43,58,62,67,70],A=[33,57,61,64,69];
 const loop=[D,Bb,F,C,D,G,Bb,A];const lift=[F,C,D,Bb,G,D,Bb,A];
 const chords=Array.from({length:bars},(_,b)=>((b>=56&&b<72)||(b>=80&&b<88)?lift:loop)[b%8]);chords[94]=A;chords[95]=D;
 const hook=[[74,77,81,84,81,79,77,76],[74,77,82,81,77,74,72,74],[77,79,81,84,86,84,81,79],[76,79,84,86,84,79,76,72],[74,77,81,84,86,84,81,77],[79,82,86,89,86,82,79,77],[77,82,86,84,82,81,77,74],[73,76,81,85,81,76,73,69]];
 // Machine sound effects, with isolated program changes and pitch-bend resets.
 function fx(bar,offset,program,pitch,dur,vel,glide=0){let t=bar*B+offset;pg(8,t,program);bend(8,t,8192);note(8,t+6,pitch,dur,vel);if(glide){bend(8,t+6+Math.floor(dur/3),8192+glide);bend(8,t+6+Math.floor(2*dur/3),8192-glide);}bend(8,t+6+dur+3,8192);}
 fx(0,12,125,48,210,78,3200);fx(1,18,103,72,172,94,4500);fx(2,12,124,76,96,76);fx(3,12,119,60,240,84);fx(7,12,103,80,240,96,3600);
 fx(15,12,103,74,142,82,3200);fx(23,12,125,48,220,77,2800);
 fx(31,12,119,67,246,83);fx(39,12,103,84,220,93,4300);
 fx(47,12,124,79,100,83);fx(55,12,119,72,245,92);
 fx(63,12,103,88,170,93,4700);fx(71,12,125,55,220,77,3500);
 fx(79,12,119,72,240,89);fx(87,12,103,84,250,96,4100);
 fx(92,12,124,76,94,74);fx(94,12,125,43,190,75,-3500);fx(95,12,103,62,186,68,-4300);
 // Tape spool swells using expression and pitch bend.
 for(let b of [0,2,4,6,12,20,28,36,44,52,56,60,68,76,84,90,94]){let t=b*B;cc(6,t,11,24);bend(6,t,5800);note(6,t+12,50+(b%3)*5,280,65+(b%5)*3);cc(6,t+70,11,80);bend(6,t+90,9700);cc(6,t+160,11,112);bend(6,t+184,11500);cc(6,t+250,11,42);bend(6,t+300,8192);cc(6,t+310,11,127);}
 pg(1,24*B,81);pg(1,40*B,81);pg(1,56*B,80);pg(1,72*B,81);pg(1,88*B,80);
 for(let b=0;b<bars;b++){
  let t=b*B,h=chords[b], m=b%8, intro=b<8, shutdown=b>=94, climax=b>=72&&b<88;
  // Clock oscillator: eighth-note bass and octave answers.
  if(b>=4&&b<94){let pat=[h[0],h[0],h[0]+12,h[0],h[0]+7,h[0],h[0]+12,h[0]+7];for(let i=0;i<8;i++){if(b>=56&&b<60&&i%2)continue;note(2,t+i*48+3,pat[i],i%2?29:39,(i%2?79:99)+(climax?5:0));}}
  // Core memory: broken chords, 8th and 16th notes.
  if(b>=2&&b<94){let steps=(b>=24&&b<56)||(climax)?16:8,dt=B/steps;let pat=[0,1,2,3,2,1,3,1,0,2,1,3,2,3,1,2];for(let i=0;i<steps;i++){if((b>=8&&b<16&&i%4===3)||(m===7&&i>=steps-2))continue;let p=h[1+pat[i]]+12;note(3,t+i*dt+5,p,Math.floor(dt*.58),i%4===0?87:65);}}
  // Staccato two-note chord stabs avoid excessive partials.
  if(b>=8&&b<94&&!(b>=56&&b<60)){let hits=climax?[48,144,240,336]:[48,192,288];for(let o of hits)for(let k=1;k<=2;k++)note(4,t+o+5,h[k],climax?32:45,(o===48?77:66)+(climax?7:0));}
  // Main theme: eight-bar melodic statement, rhythmic variations.
  if(b>=8&&b<94&&!(b>=56&&b<60)){
   let motif=hook[m], dense=(b>=40&&b<56)||climax;
   if(b>=16&&b<24){for(let i of [0,2,3,5,6])note(1,t+i*48+6,motif[i]-12,i===0?76:34,91+(i===3?8:0));}
   else if(dense){for(let i=0;i<8;i++)note(1,t+i*48+6,motif[i],i%2===0?41:32,103-(i%2)*10);}
   else {for(let i of [0,2,3,4,6,7])note(1,t+i*48+6,motif[i],i===0||i===4?77:35,96+(i===0?8:0));}
  }
  // Brass answers; monophonic to conserve voices.
  if((b>=40&&b<56&&m%2===1)||climax&&m%2===1||b===90||b===91){for(let i=0;i<3;i++)note(5,t+192+i*48,h[1+(i%3)]-12,37,91-i*4);}
  // Terminal/paper tape pulses.
  if(intro||b%4===3||b>=56&&b<64||b>=88&&b<94){let count=intro?8:4;for(let i=0;i<count;i++){let off=intro?i*24:240+i*24;note(7,t+off+8,84+((i*7+b*3)%19),9+(i%3)*3,70+(i%3)*9);}}
  // GM standard drum kit: machine ticks and disco pulse.
  if(b<4){for(let i=0;i<8;i++)drum(t+i*48+2,i%2?37:42,13,47+i%3*8);}
  else if(!shutdown){let kicks=climax?[0,96,192,288]:(b<24?[0,144,192,336]:[0,96,192,288]);for(let o of kicks)drum(t+o+2,36,22,103+(o===0?7:0));for(let o of [96,288])drum(t+o+4,38,27,98+(climax?9:0));for(let i=0;i<8;i++)drum(t+i*48+8,(i===7&&m!==7)?46:42,i===7?23:13, i%2?77:58);if(m===3||m===7){for(let i=0;i<4;i++)drum(t+288+i*24+5,[45,47,50,38][i],15,78+i*5);}if(m===0)drum(t+8,49,55,85);if(b>=24&&b<40&&m%2===0)drum(t+240,37,12,70);}
 }
 // Final shutdown cadence.
 for(let [o,p,d] of [[0,73,80],[96,76,78],[192,81,78],[288,85,75]])note(1,94*B+o+3,p,d,96);
 for(let tr of [2,4,5])note(tr,95*B+8,tr===2?38:tr===4?62:69,276,tr===2?99:85);
 note(1,95*B+8,86,260,109);note(3,95*B+25,98,110,81);drum(95*B+8,36,24,110);drum(95*B+10,49,80,94);
 // Explicit EOT, all notes off and centred pitch bends.
 for(let tr=0;tr<T.length;tr++){if(tr>0&&tr<9){bend(tr,end-12,8192);cc(tr,end-8,123,0);}if(tr===9)E(9,end-8,[185,123,0],1);meta(tr,end,47,[]);}
 const be=(n,k)=>Array.from({length:k},(_,i)=>(n>>>(8*(k-i-1)))&255);
 let out=[...ascii('MThd'),...be(6,4),0,1,...be(T.length,2),0,Q];
 for(let track of T){track.sort((a,b)=>a.t-b.t||a.priority-b.priority||a.seq-b.seq);let last=0,body=[];for(let e of track){body.push(...vlq(e.t-last),...e.bytes);last=e.t;}out.push(...ascii('MTrk'),...be(body.length,4),...body);}
 return Uint8Array.from(out);
}
if(typeof module!=='undefined'){module.exports=compose;if(require.main===module)require('fs').writeFileSync('ACMSDEMO.MID',compose());}
