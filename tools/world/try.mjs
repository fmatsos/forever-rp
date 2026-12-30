// try.mjs sheet.png shots.json: contact sheet of several shots (plate, cam or eye/to, who) before the real thing
import {chromium} from 'playwright';import fs from 'fs';
const [,,out,f]=process.argv,shots=JSON.parse(fs.readFileSync(f)),cast=JSON.parse(fs.readFileSync('actors.json')),P=JSON.parse(fs.readFileSync('plates.json'));
const files={};for(const l of fs.readFileSync('anims.txt','utf8').trim().split('\n')){const[m,i,,x]=l.split(' ');files[m+i]=+x}
const b=await chromium.launch({executablePath:process.env.CH||undefined,args:['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader']}),p=await b.newPage();p.on('pageerror',e=>console.log('ERR',e.message));p.on('console',m=>console.log(m.text()));
await p.goto('http://127.0.0.1:8933/world.html');await p.evaluate(c=>hire(c),cast);
const W=640,H=320,n=3;await p.evaluate(([W,H,n,k])=>{window.sh_=document.createElement('canvas');sh_.width=W*n;sh_.height=H*Math.ceil(k/n)},[W,H,n,shots.length]);let last;
for(const[i,s]of shots.entries()){const o={...P[s.plate],...s,w:W*2,h:H*2};if(o.scene!==last){await p.evaluate(s=>load(s),o.scene);last=o.scene}
 if(s.cam){const c=s.cam,a=c.az*Math.PI/180,D=[Math.cos(a),Math.sin(a)],R=[Math.sin(a),-Math.cos(a)],k=Math.tan((o.fov||36)*Math.PI/360),gz=await p.evaluate(([x,y,t])=>ground(x,y,t),[...c.at,c.top]);const off=((c.fx??.56)-.5)*2*k*c.d*2,pit=Math.atan(c.h/c.d)-Math.atan(((c.fy??.62)-.5)*2*k);
  o.fov??=36;o.eye=[c.at[0]-D[0]*c.d-R[0]*off,c.at[1]-D[1]*c.d-R[1]*off,gz+c.h];o.to=[o.eye[0]+D[0],o.eye[1]+D[1],o.eye[2]-Math.tan(pit)];
  s.who=(s.who||[]).map(w=>({...w,at:[c.at[0]+R[0]*(w.r||0)+D[0]*(w.f||0),c.at[1]+R[1]*(w.r||0)+D[1]*(w.f||0)],top:c.top,yaw:c.az+180+(w.turn||0)}))}
 const who=(s.who||[]).map(w=>({...w,file:files[cast[w.who].m[0]+''+w.anim]}));const z=await p.evaluate(async([o,who,i,W,H,n])=>{const z=await pose(who);shot(o);const x=sh_.getContext('2d');x.fillStyle='#89a';x.fillRect(i%n*W,(i/n|0)*H,W,H);x.drawImage(cv,i%n*W,(i/n|0)*H,W,H);x.fillStyle='#ff0';x.font='16px sans-serif';x.fillText(i+' '+(o.name||''),i%n*W+5,(i/n|0)*H+18);return z},[o,who,i,W,H,n]);console.log(i,o.name||'',JSON.stringify(z))}
fs.writeFileSync(out,Buffer.from((await p.evaluate(()=>sh_.toDataURL())).split(',')[1],'base64'));await b.close();