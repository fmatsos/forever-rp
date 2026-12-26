// toggles.mjs URL: night keeps the place and the walk; pause keeps the place; choices are kept; dark device starts at night
import {chromium} from 'playwright';import assert from 'assert';const b=await chromium.launch(),U=process.argv[2];
const at=p=>p.evaluate(()=>({at:[...document.body.classList].find(c=>c.startsWith('at-')&&c!=='at-end'),html:document.documentElement.className,y:scrollY}));
await Promise.all([[411,763],[1440,900]].flatMap(([w,h])=>['camp','town'].map(async id=>{const c=await b.newContext({viewport:{width:w,height:h},colorScheme:'light',isMobile:w<900,hasTouch:w<900}),p=await c.newPage();p.on('pageerror',e=>{console.log('ERR',e.message);process.exitCode=1});
 await p.goto(U);await p.waitForTimeout(500);assert.equal((await at(p)).html,'js walk');await p.click(`.steps a[href="#${id}"]`,{force:true});await p.waitForTimeout(2500);const y=(await at(p)).y;
 await p.click('[data-night]');let s=await at(p);assert.equal(s.html,'js walk night');assert.equal(s.y,y);
 for(const mode of['still','walk']){await Promise.all([p.waitForNavigation(),p.click('[data-motion]')]);await p.waitForTimeout(1300);s=await at(p);assert.ok(s.html.includes(mode)&&s.html.includes('night'),s.html);assert.equal(s.at,'at-'+id);}
 await p.click('[data-night]');await p.reload();assert.ok(!(await at(p)).html.includes('night'));await c.close()})));
const c=await b.newContext({colorScheme:'dark'}),p=await c.newPage();await p.goto(U);assert.equal((await at(p)).html,'js walk night');console.log('bascules ok');await b.close();
