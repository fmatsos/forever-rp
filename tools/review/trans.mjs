// trans.mjs URL: frames of the walk, forward, back, a jump over scenes, a stop half way
import {chromium} from 'playwright';
const b=await chromium.launch(),U=process.argv[2],W=+process.argv[3]||1440,H=+process.argv[4]||900,c=await b.newContext({viewport:{width:W,height:H}}),p=await c.newPage();p.on('pageerror',e=>console.log('ERR',e.message));await p.goto(U);await p.waitForTimeout(1500);
const film=async(n,act,k,dt)=>{await act();for(let i=0;i<k;i++){await p.waitForTimeout(dt);await p.screenshot({path:`rv/t-${n}-${i}.jpg`,quality:70,type:'jpeg'})}};
const nav=id=>()=>p.evaluate(id=>document.querySelector(`.steps a[href="#${id}"]`).click(),id);
await film('a',nav('tavern'),6,140);await p.waitForTimeout(3500);await film('b',nav('camp'),6,140);await p.waitForTimeout(2500);await film('c',nav('town'),6,140);await p.waitForTimeout(2500);await film('d',nav('install'),6,140);await p.waitForTimeout(1500);
await film('e',nav('road'),6,200);await p.waitForTimeout(1500);await film('f',()=>p.mouse.wheel(0,900),3,500);await film('g',()=>p.evaluate(()=>scrollTo(0,document.querySelector('main').offsetHeight-innerHeight*1.0+260)),2,900);await b.close();
