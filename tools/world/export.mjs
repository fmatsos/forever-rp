// export.mjs OUT: what the page draws live (src/stage.js): the people of clips.json, only what is seen of them, and their movements, gzip
import {chromium} from 'playwright';import fs from 'fs';import zlib from 'zlib';
const O=process.argv[2],J=f=>JSON.parse(fs.readFileSync(f)),cast=J('actors.json'),P=J('plates.json'),F=J('scenes-final.json').scenes,C=J('clips.json');fs.mkdirSync(O,{recursive:true});
const files={};for(const l of fs.readFileSync('anims.txt','utf8').trim().split('\n')){const[m,i,,x]=l.split(' ');files[m+i]=+x}
const NAME={0:'stand',4:'walk',97:'sit',67:'wave',66:'bow',61:'drink',68:'cheer',60:'talk',185:'nod',113:'salute',80:'clap',75:'kneel'},LOOP=new Set([0,4,97,60]);
const need={};for(const c of Object.values(C))for(const w of c.who)for(const g of w.segs)(need[w.who]||=new Set).add(g.anim);
const b=await chromium.launch({executablePath:process.env.CH||undefined,args:['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader']}),p=await b.newPage();p.on('pageerror',e=>console.log('ERR',e.message));
await p.goto('http://127.0.0.1:8933/'+(process.env.PAGE||'world.html'));await p.evaluate(c=>hire(c),cast);
const gz=(f,B)=>{const z=zlib.gzipSync(B,{level:9});fs.writeFileSync(O+'/'+f+'.gz',z);return Math.round(z.length/1024)};let sum=0;const models={};
for(const[who,ids]of Object.entries(need)){
 const r=await p.evaluate(([who,anims])=>window.pack(who,anims),[who,[...ids].map(i=>[i,files[cast[who].m[0]+''+i]||0])]);
 const n=gz(who,Buffer.concat([r.v,r.i1,r.i6].map(x=>Buffer.from(x,'base64'))));sum+=n;models[who]={nv:r.nv,n1:r.n1,n6:r.n6,bones:r.bones,min:r.min,size:r.size,a:{}};
 const ks=[];for(const a of r.a){const k=gz(who+'-'+NAME[a.id],Buffer.from(a.m,'base64'));sum+=k;ks.push(NAME[a.id]+' '+k);models[who].a[NAME[a.id]]={dur:+a.dur.toFixed(4),n:a.n,loop:LOOP.has(a.id)?1:0,speed:a.speed}}console.log(who,r.nv,'vertices',r.bones,'bones',n,'KB;',ks.join(', '))}
const scenes={};let last;
for(const[n,c]of Object.entries(C)){if(/^inn-.*-(?!stand)/.test(n)&&!n.endsWith('stand'))continue;const s=F[c.scene],o={...P[s.plate],...s};if(last!==o.scene){await p.evaluate(s=>load(s),o.scene);last=o.scene}
 let A={top:o.eye[2],at:[0,0],az:0},R=[0,0],D=[0,0];if(s.cam){const q=s.cam,a=q.az*Math.PI/180,k=Math.tan(o.fov*Math.PI/360);D=[Math.cos(a),Math.sin(a)];R=[Math.sin(a),-Math.cos(a)];const g=await p.evaluate(([x,y,t])=>ground(x,y,t),[...q.at,q.top]),off=((q.fx??.56)-.5)*2*k*q.d*2,pit=Math.atan(q.h/q.d)-Math.atan(((q.fy??.62)-.5)*2*k);o.eye=[q.at[0]-D[0]*q.d-R[0]*off,q.at[1]-D[1]*q.d-R[1]*off,g+q.h];o.to=[o.eye[0]+D[0],o.eye[1]+D[1],o.eye[2]-Math.tan(pit)];A=q}
 const S=scenes[c.scene]||={eye:o.eye,to:o.to,fov:o.fov,amb:o.amb,back:o.back||[.1,.12,.2],sun:o.sun||[.4,.5,.7],sunC:o.sunC||[1.1,1,.85],fog:o.fog||[.7,.75,.8],fogA:o.fogA??60,fogB:o.fogB??320,lights:o.lights||[],cast:o.cast||o.sun||[.4,.5,.7],clips:[]};
 const rel=v=>[v[0]-o.eye[0],v[1]-o.eye[1],v[2]-o.eye[2]].map(x=>+x.toFixed(4)),who=[];
 for(const w of c.who){if(w.r!=null){w.at=[A.at[0]+R[0]*w.r+D[0]*(w.f||0),A.at[1]+R[1]*w.r+D[1]*(w.f||0)];w.yaw=A.az+180+w.turn}const top=w.top??A.top,z=(x,y)=>p.evaluate(([x,y,t])=>ground(x,y,t),[x,y,top]),e={who:w.who,segs:[]};
  if(w.at){e.at=rel([...w.at,await z(...w.at)]);e.yaw=+(w.yaw*Math.PI/180).toFixed(4)}
  for(const g of w.segs){const q=models[w.who].a[NAME[g.anim]],x={a:NAME[g.anim]};let times=g.times||1;if(g.move){const[a,b]=g.move,L=Math.hypot(b[0]-a[0],b[1]-a[1]);times=Math.max(1,Math.round(L/(q.speed>.3?q.speed:2)/q.dur));x.yaw=+Math.atan2(b[1]-a[1],b[0]-a[0]).toFixed(4);x.path=[];for(let i=0;i<=16;i++){const X=a[0]+(b[0]-a[0])*i/16,Y=a[1]+(b[1]-a[1])*i/16;x.path.push(rel([X,Y,await z(X,Y)]))}}
   x.len=+(g.sec||q.dur*times).toFixed(4);x.rate=g.sec&&!g.free?+(q.dur*times/g.sec).toFixed(4):1;e.segs.push(x)}who.push(e)}
 S.clips.push({name:n,box:c.box,who,fires:(c.fires||[]).map(f=>({...f,rate:f.turns*16/(c.T||4)}))})}
for(const S of Object.values(scenes)){S.lights=S.lights.map(([q,c,r])=>[[q[0]-S.eye[0],q[1]-S.eye[1],q[2]-S.eye[2]],c,r]);S.dir=S.to.map((x,i)=>x-S.eye[i]);delete S.eye;delete S.to}
fs.writeFileSync(O+'/scenes.json',JSON.stringify({models,scenes}));console.log(sum,'KB in all, scenes',Object.keys(scenes).join(' '));await b.close();