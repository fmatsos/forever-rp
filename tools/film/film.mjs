import {chromium} from 'playwright'; import fs from 'fs';
const name=process.argv[2], a=JSON.parse(fs.readFileSync('actors.json'))[name], PPU=215, only=process.argv[3];
const files={};for(const l of fs.readFileSync('anims.txt','utf8').trim().split('\n')){const[m,i,,f]=l.split(' ');if(+m===a.m[0])files[i]=+f}
const b=await chromium.launch({args:['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader']}),p=await b.newPage();p.on('pageerror',e=>console.log('ERR',e.message));
await p.goto('http://localhost:8932/view.html');await p.evaluate(a=>setup(a.m[0],a.m[1],a.body,a.hair),a);
for(const[n,id]of Object.entries(a.anims)){if(only&&n!==only)continue;const W=Math.round(a.box*PPU);const dur=await p.evaluate(id=>M.seq.find(q=>q.id===id&&q.v===0).dur,id);
 const loop=['stand','walk','sit','talk','dance'].includes(n),N=Math.min(30,Math.max(6,Math.round(dur/1000*(n==='walk'?15:n==='stand'?6:12))));
 const url=await p.evaluate(async([a,id,file,W,N,loop,walk])=>{const c=document.createElement('canvas');c.width=W*6;c.height=W*Math.ceil(N/6);const x=c.getContext('2d');for(let i=0;i<N;i++){await draw({w:W*2,h:W*2,anim:id,file,t:i/(loop?N:N-1)*(loop?1:.999),sc:2/a.box,cz:a.cz,geo:a.geo,yaw:walk?1.3:a.yaw});x.imageSmoothingQuality='high';x.drawImage(cv,i%6*W,(i/6|0)*W,W,W)}return c.toDataURL()},[a,id,files[id],W,N,loop,n==='walk']);
 fs.writeFileSync(`raw/${name}-${n}.png`,Buffer.from(url.split(',')[1],'base64'));fs.writeFileSync(`raw/${name}-${n}.json`,JSON.stringify({cell:W,n:N,ms:dur,loop,floor:Math.round((a.cz/a.box+.5)*W)}));console.log(name,n,N,dur)}
await b.close();
