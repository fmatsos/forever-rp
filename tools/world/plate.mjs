// plate.mjs name...: the plates of plates.json, twice as large as shown -> p/<name>.png (transparent sky)
import {chromium} from 'playwright'; import fs from 'fs';
const all=JSON.parse(fs.readFileSync('plates.json')),b=await chromium.launch({args:['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader']});fs.mkdirSync('p',{recursive:true});
await Promise.all(process.argv.slice(2).map(async n=>{const p=await b.newPage();p.on('pageerror',e=>console.log(n,'ERR',e.message));await p.goto('http://localhost:8933/world.html');const o=all[n];await p.evaluate(s=>load(s),o.scene);
 for(const[k,x]of Object.entries(o.cut?{far:{near:o.cut-2.5},near:{far:o.cut,near:o.from||0}}:{all:{}})){const u=await p.evaluate(o=>shot(o),{w:3000,h:1240,...o,...x});fs.writeFileSync(`p/${n}-${k}.png`,Buffer.from(u.split(',')[1],'base64'))}console.log(n)}));await b.close();
