// look.mjs scene out.png views.json: contact sheet of several cameras
import {chromium} from 'playwright'; import fs from 'fs';
const [,,scene,out,file]=process.argv,views=JSON.parse(fs.readFileSync(file));
const b=await chromium.launch({args:['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader']}),p=await b.newPage();p.on('pageerror',e=>console.log('ERR',e.message));
await p.goto('http://localhost:8933/world.html');console.log(await p.evaluate(s=>load(s),scene));
const u=await p.evaluate(async views=>{const W=640,H=300,n=3,c=document.createElement('canvas');c.width=W*n;c.height=H*Math.ceil(views.length/n);const x=c.getContext('2d');x.fillStyle='#9ab';x.fillRect(0,0,c.width,c.height);views.forEach((v,i)=>{shot({w:W,h:H,...v});x.drawImage(cv,i%n*W,(i/n|0)*H);x.fillStyle='#ff0';x.font='16px sans-serif';x.fillText(i+' '+(v.name||''),i%n*W+5,(i/n|0)*H+18)});return c.toDataURL()},views);
fs.writeFileSync(out,Buffer.from(u.split(',')[1],'base64'));await b.close();
