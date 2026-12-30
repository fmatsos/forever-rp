// toggles.mjs URL: night and pause keep the place and are remembered; the device decides at first; without script every part is there
import {chromium} from 'playwright'; import assert from 'assert';
const U = process.argv[2], b = await chromium.launch({executablePath: process.env.CH || undefined}), at = p => p.evaluate(() => ({html: document.documentElement.className, y: scrollY}));
let c = await b.newContext({viewport: {width: 411, height: 763}, colorScheme: 'light', isMobile: true, hasTouch: true}), p = await c.newPage();
await p.goto(U); assert.equal((await at(p)).html, 'js motion');
for (const [s, html] of [['[data-night]', 'js motion night'], ['[data-motion]', 'js night still']]) { const y = (await at(p)).y; await p.click(s); assert.deepEqual(await at(p), {html, y}); }
await p.reload(); assert.equal((await at(p)).html, 'js still night'); await c.close();
c = await b.newContext({colorScheme: 'dark', reducedMotion: 'reduce'}); p = await c.newPage(); await p.goto(U); assert.equal((await at(p)).html, 'js still night'); await c.close();
c = await b.newContext({viewport: {width: 411, height: 763}, javaScriptEnabled: false}); p = await c.newPage(); await p.goto(U);
for (const id of ['meet', 'alone', 'journal', 'legend', 'install']) assert.ok(await p.isVisible('#' + id + ' h2'), id);
for (const s of ['.controls', '.band', '.foot', '.sky']) assert.ok(!await p.isVisible(s), s);
await p.screenshot({path: 'rv/no-script.png', fullPage: true}); console.log('toggles ok'); await b.close();
