// review.mjs URL [sizes|all] [on,off]: every scene at every size; what overlaps what, what is cut, with the animations and without, in both languages on phones; every rumour told
import {chromium} from 'playwright'; import fs from 'fs';
const U=process.argv[2],only=process.argv[3]?.match(/\d+x\d+/g),SIZES=[[1920,1080],[1440,900],[1366,768],[1280,720],[1100,800],[1024,768],[820,1180],[768,1024],[430,932],[424,860],[424,796],[412,730],[411,763],[402,780],[390,844],[390,664],[360,640],[844,390]].filter(([w,h])=>!only||only.includes(w+'x'+h));
fs.mkdirSync('rv',{recursive:true});
const b=await chromium.launch(),all=[];
const probe=()=>{ // pairs of things seen at once that cover each other
  const q=(n,s)=>[...document.querySelectorAll(s)].map(e=>[n,e]);
  const L=[...q('titre','.beat .title h1 .lt, .beat .title h2 .lt, .beat .title p .lt'),...q('cadre','.unit:not(.target)'),...q('cible','.target'),...q('outils','.tools'),...q('chat','.chat'),...q('barre','.bar ul'),...q('tons','.bar .tones'),...q('bulle','.bubble'),...q('livre','.book'),...q('boutons-livre','.band .bronze, .foot .bronze'),...q('faits','.facts li'),...q('quete','.quest'),...q('marque','.mark'),...q('aide','.hint'),...q('credit','.credit'),...q('etapes','.steps'),...q('Borin','#walker .sprite'),...q('PNJ','.them .sprite')];
  const box=([n,e])=>{const s=getComputedStyle(e);if(s.display==='none'||s.visibility==='hidden'||+s.opacity===0)return;let r;if(e.classList.contains('lt')){const rs=[...e.querySelectorAll('svg')].map(x=>x.getBoundingClientRect());if(!rs.length)return;r={left:Math.min(...rs.map(x=>x.left)),right:Math.max(...rs.map(x=>x.right)),top:Math.min(...rs.map(x=>x.top+x.height*.14)),bottom:Math.max(...rs.map(x=>x.bottom-x.height*.16))}}else{const x=e.getBoundingClientRect();r={left:x.left,right:x.right,top:x.top,bottom:x.bottom}}
    if(r.right-r.left<2||r.bottom-r.top<2||r.right<=0||r.left>=innerWidth||r.bottom<=0||r.top>=innerHeight)return;return{n,r}};
  const B=L.map(box).filter(Boolean),out=[],skip=new Set(['livre|boutons-livre','credit|etapes','Borin|PNJ','titre|titre','faits|faits','boutons-livre|boutons-livre','marque|PNJ','bulle|PNJ','Borin|bulle','bulle|Borin','PNJ|bulle','PNJ|PNJ','barre|barre','chat|etapes']);
  for(let i=0;i<B.length;i++)for(let j=i+1;j<B.length;j++){const a=B[i],c=B[j];if(skip.has(a.n+'|'+c.n)||skip.has(c.n+'|'+a.n))continue;const w=Math.min(a.r.right,c.r.right)-Math.max(a.r.left,c.r.left),h=Math.min(a.r.bottom,c.r.bottom)-Math.max(a.r.top,c.r.top);if(w>4&&h>4)out.push(`${a.n}/${c.n} ${Math.round(w)}x${Math.round(h)}`)}
  for(const{n,r}of B)if(!['Borin','PNJ','etapes'].includes(n)&&(r.left<-1||r.right>innerWidth+1||r.top<-1||r.bottom>innerHeight+1))out.push(`${n} COUPE ${Math.round(r.left)},${Math.round(r.top)},${Math.round(r.right-innerWidth)},${Math.round(r.bottom-innerHeight)}`);
  return [...new Set(out)]};
const jobs=[];for(const mode of(process.argv[4]?.split(',')||['on','off']))for(const s of SIZES)for(const lang of[360,411,1440].includes(s[0])?['','fr/']:['fr/'])jobs.push([mode,...s,lang]);
const total=jobs.length,nap=(p,t)=>p.waitForTimeout(t);
const one=async([mode,w,h,lang])=>{const name=`${w}x${h} ${mode==='on'?'marche':'immobile'} ${lang?'fr':'en'}`,c=await b.newContext({viewport:{width:w,height:h},isMobile:w<900,hasTouch:w<900}),p=await c.newPage(),say=x=>all.push(`${name} ${x}`);p.on('pageerror',e=>say('ERREUR '+e.message));
  await p.addInitScript(m=>localStorage.setItem('site-animations',m),mode);await p.goto(U+lang);await nap(p,700);
  for(const id of['road','tavern','camp','town','install']){const seen=new Set(),look=async()=>(await p.evaluate(probe)).forEach(x=>seen.add(x)),click=s=>p.evaluate(s=>document.querySelector(s).click(),s);
    if(id!=='road'){await click(`.steps a[href="#${id}"]`);await nap(p,mode==='on'?1500:500);if(mode==='on')await p.waitForFunction(id=>document.getElementById(id).style.transform==='translateX(0px)',id);await nap(p,mode==='on'?700:0)}await look();
    if(id==='tavern')for(const g of['present','victory']){await click(`[data-gesture=${g}]`);await nap(p,mode==='on'?2200:1000);await look()}
    if(id==='camp'){await click('[data-read]');await nap(p,1300);await look()}
    if(id==='town')for(const n of[1,2,3,4,1]){await click(`.facts li:nth-child(${n}) button`);await nap(p,350);await look()}
    await p.screenshot({path:`rv/${w}x${h}-${mode}${lang?'':'-en'}-${id}.png`});if(seen.size)say(`${id}: ${[...seen].join(' ; ')}`)}
  await c.close()};
await Promise.all(Array.from({length:+process.env.LANES||6},async()=>{for(let j;j=jobs.shift();)await one(j)}));
console.log(all.sort().join('\n')||'rien',total+' pages vues');await b.close();
