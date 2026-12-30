// render.mjs [x x scenes|poses [tall]]: the passes of scenes-final.json, twice as large as shown -> p/. tall: for a phone held upright, the same camera with a taller window (portrait.json)
import {chromium} from 'playwright';import fs from 'fs';
const cast=JSON.parse(fs.readFileSync('actors.json')),P=JSON.parse(fs.readFileSync('plates.json'));
const files={};for(const l of fs.readFileSync('anims.txt','utf8').trim().split('\n')){const[m,i,,x]=l.split(' ');files[m+i]=+x}
const b=await chromium.launch({executablePath:process.env.CH||undefined,args:['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader']}),p=await b.newPage();p.on('pageerror',e=>console.log('ERR',e.message));p.on('console',m=>console.log(m.text()));
await p.goto('http://127.0.0.1:8933/world.html');await p.evaluate(c=>hire(c),cast);

const F=JSON.parse(fs.readFileSync('scenes-final.json')),TALL=process.argv[5]==='tall',CY=JSON.parse(fs.readFileSync('portrait.json')),W=TALL?1674:3840,H=TALL?2700:1920,out={};fs.mkdirSync('p',{recursive:true});let last;
const only=process.argv[4]?.split(',');
const T=TALL?'-tall':'';const save=(u,f)=>fs.writeFileSync('p/'+f+'.png',Buffer.from(u.split(',')[1],'base64'));
const setup=async s=>{const o={...P[s.plate],...s,w:W,h:H};if(TALL)o.win=[.12,CY[s.name],.5425,1.75];delete o.near;if(o.scene!==last){await p.evaluate(s=>load(s),o.scene);last=o.scene}
 if(s.cam){const c=s.cam,a=c.az*Math.PI/180,D=[Math.cos(a),Math.sin(a)],R=[Math.sin(a),-Math.cos(a)],k=Math.tan((o.fov||36)*Math.PI/360),gz=await p.evaluate(([x,y,t])=>ground(x,y,t),[...c.at,c.top]);const off=((c.fx??.56)-.5)*2*k*c.d*2,pit=Math.atan(c.h/c.d)-Math.atan(((c.fy??.62)-.5)*2*k);
  o.fov??=36;o.eye=[c.at[0]-D[0]*c.d-R[0]*off,c.at[1]-D[1]*c.d-R[1]*off,gz+c.h];o.to=[o.eye[0]+D[0],o.eye[1]+D[1],o.eye[2]-Math.tan(pit)];
  s.who=(s.who||[]).map(w=>({...w,at:[c.at[0]+R[0]*(w.r||0)+D[0]*(w.f||0),c.at[1]+R[1]*(w.r||0)+D[1]*(w.f||0)],top:c.top,yaw:c.az+180+(w.turn||0)}))} const who=s.who||[];
 const files_=who.map(w=>({...w,file:files[cast[w.who].m[0]+''+w.anim]}));await p.evaluate(w=>pose(w),files_);
 const proj=q=>{const n=a=>{const l=Math.hypot(...a);return a.map(x=>x/l)},f=n(o.to.map((x,i)=>x-o.eye[i])),r=n([f[1],-f[0],0]),u=[r[1]*f[2]-r[2]*f[1],r[2]*f[0]-r[0]*f[2],r[0]*f[1]-r[1]*f[0]],d=q.map((x,i)=>x-o.eye[i]),D=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0),k=Math.tan(o.fov*Math.PI/360),z=D(d,f);return[(.5+D(d,r)/z/k/(W/H)/2)*100,(.5-D(d,u)/z/k/2)*100].map(x=>+x.toFixed(2))};
 return{o,proj}};
for(const[n,s]of Object.entries(F.scenes)){if(only&&!only.includes(n))continue;const{o,proj}=await setup(s),cut=o.cut||20;
 save(await p.evaluate(o=>shot({...o,pass:'world'}),{...o,near:cut-2.5}),n+T+'-far');save(await p.evaluate(o=>shot({...o,pass:'world'}),{...o,far:cut}),n+T+'-near');
 if(s.who?.length){save(await p.evaluate(o=>shot({...o,pass:'shadow'}),o),n+T+'-shadow');save(await p.evaluate(o=>shot({...o,pass:'shadow',cast:[0,0,1]}),o),n+T+'-contact');save(await p.evaluate(o=>shot({...o,pass:'actors'}),o),n+T+'-actors')}
 out[n]=Object.fromEntries(Object.entries(s.points||{}).map(([k,v])=>[k,proj(v)]));console.log(n,JSON.stringify(out[n]))}
if(!only||only.includes('poses'))for(const[n,s]of Object.entries(F.poses)){const{o}=await setup(s);save(await p.evaluate(o=>shot({...o,pass:'shadow'}),o),'pose-'+n+T+'-shadow');save(await p.evaluate(o=>shot({...o,pass:'shadow',cast:[0,0,1]}),o),'pose-'+n+T+'-contact');save(await p.evaluate(o=>shot({...o,pass:'actors'}),o),'pose-'+n+T+'-actors')}
if(!only&&!TALL)fs.writeFileSync('p/points.json',JSON.stringify(out));await b.close();