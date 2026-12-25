// review.mjs URL: every scene at every size; what overlaps what, what is cut, then frames of the walk between scenes
import {chromium} from 'playwright'; import fs from 'fs';
const U=process.argv[2],only=process.argv[3]?.split(','),SIZES=[[1920,1080],[1440,900],[1366,768],[1280,720],[1100,800],[1024,768],[820,1180],[768,1024],[430,932],[390,844],[360,640],[844,390]].filter(([w,h])=>!only||only.includes(w+'x'+h));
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
await Promise.all([0,1,2,3].map(async lane=>{for(let k=lane;k<SIZES.length;k+=4){const[w,h]=SIZES[k],c=await b.newContext({viewport:{width:w,height:h}}),p=await c.newPage();p.on('pageerror',e=>all.push(`${w}x${h} ERREUR ${e.message}`));await p.goto(U);await p.waitForTimeout(1200);
  for(const id of['road','tavern','camp','town','install']){if(id!=='road')await p.evaluate(id=>document.querySelector(`.steps a[href="#${id}"]`).click(),id);const seen=new Set();for(let t=0;t<(id==='road'?2:9);t++){await p.waitForTimeout(id==='road'?300:600);if(t>4||id==='road')(await p.evaluate(probe)).forEach(x=>seen.add(x))}
   await p.screenshot({path:`rv/${w}x${h}-${id}.png`});if(seen.size)all.push(`${w}x${h} ${id}: ${[...seen].join(' ; ')}`)}await c.close()}}));
console.log(all.sort().join('\n'));await b.close();
