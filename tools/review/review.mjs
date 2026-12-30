// review.mjs URL [widths]: both languages at thirteen sizes, with the animations and without. Fails on a page wider than the screen, a word or a bubble that is cut,
// a target too small for a thumb, a tab that leads under the bar, an error of the script. Pictures in rv/. CH: another Chromium than playwright's.
import {chromium} from 'playwright'; import fs from 'fs';
const U = process.argv[2], SIZES = [[360, 640], [390, 664], [411, 763], [430, 932], [600, 960], [768, 1024], [844, 390], [1024, 768], [1366, 650], [1440, 900], [1920, 1080], [2560, 1300], [3072, 1600]], found = [];
fs.mkdirSync('rv', {recursive: true});
const b = await chromium.launch({executablePath: process.env.CH || undefined});
const probe = () => {
  const out = [], W = document.documentElement.clientWidth, name = e => e.id || e.className.baseVal || e.className || e.tagName;
  if (document.documentElement.scrollWidth > W) out.push('page wider than the screen: ' + document.documentElement.scrollWidth);
  for (const e of document.querySelectorAll('.lt svg, h3, .content p, button, .cases li, .bubble')) { if (e.closest('.wall') || e.closest('h2') && Math.abs(e.closest('section').getBoundingClientRect().top) > 40) continue; const r = e.getBoundingClientRect(); if (r.width > 1 && (r.left < -1 || r.right > W + 1)) out.push('cut: ' + name(e) + ' ' + e.textContent.slice(0, 30)); }
  for (const e of document.querySelectorAll('.bubble')) { if (!e.getClientRects().length) continue; const r = e.getBoundingClientRect(), h = document.querySelector('#meet h2').getBoundingClientRect(); if (r.top < 0 || r.top < h.bottom && r.left < h.right && r.bottom > h.top) out.push('bubble over the title: ' + e.textContent); }
  for (const e of document.querySelectorAll('.bronze')) if (e.getClientRects().length && e.scrollWidth > e.clientWidth + 1) out.push('words wider than the button: ' + e.textContent.trim());
  for (const e of document.querySelectorAll('button, .tick, nav a, .red:not(.skip), select')) { const r = e.getBoundingClientRect(); if (r.width && (r.width < 40 || r.height < (e.className === 'tick' ? 32 : 40))) out.push('small target: ' + name(e) + ' ' + Math.round(r.width) + 'x' + Math.round(r.height)); }
  return out;
};
const only = process.argv[3]?.split(','); // widths
const jobs = SIZES.filter(s => !only || only.includes(String(s[0]))).flatMap(s => ['', 'fr/'].flatMap(lang => ['on', 'off'].map(mode => [...s, lang, mode])));
const one = async ([w, h, lang, mode]) => {
  const c = await b.newContext({viewport: {width: w, height: h}, isMobile: w < 900, hasTouch: w < 900, colorScheme: 'light'}), p = await c.newPage(), say = x => found.push(w + 'x' + h + ' ' + (lang || 'en/') + ' ' + mode + ': ' + x), look = async () => (await p.evaluate(probe)).forEach(say);
  p.on('pageerror', e => say('ERROR ' + e.message)); p.on('response', r => { if (r.status() >= 400) say(r.status() + ' ' + r.url()); });
  await p.addInitScript(m => localStorage.setItem('site-animations', m), mode);
  await p.goto(U + lang); await p.waitForTimeout(400); await look(); await p.screenshot({path: `rv/${w}x${h}-${lang ? 'fr' : 'en'}-${mode}-first.png`});
  for (const id of ['meet', 'variety', 'alone', 'journal', 'legend', 'also', 'settings', 'install']) {
    await p.evaluate(id => { const a = document.querySelector(`nav a[href="#${id}"]`); if (a) a.click(); else document.getElementById(id).scrollIntoView(); }, id); await p.evaluate(() => new Promise(r => { let y = -1, still = 0; const t = setInterval(() => { still = scrollY === y ? still + 1 : 0; y = scrollY; if (still > 4) { clearInterval(t); setTimeout(r, 300); } }, 100); })); // the scroll has come to rest
    const s = await p.evaluate(id => ({top: document.querySelector('#' + id + ' h2').getBoundingClientRect().top, bar: getComputedStyle(document.querySelector('.top')).position === 'fixed' ? document.querySelector('.top').getBoundingClientRect().height : 0, tab: document.querySelector('nav [aria-current]')?.hash, end: scrollY + innerHeight > document.documentElement.scrollHeight - 2}), id);
    if (s.top < s.bar || (s.top > h && !s.end)) say(id + ' arrives at ' + s.top); if (s.tab !== '#' + ({variety: 'meet', also: 'legend'}[id] || id) && id !== 'settings' && !s.end) say(id + ' lights ' + s.tab);
    if (id === 'meet') for (const [code, g] of [['frFR', 'present'], ['deDE', 'battle'], ['ruRU', 'farewell'], ['koKR', 'greet']]) { await p.selectOption('[data-locale]', code); await p.click(`[data-gesture=${g}]`); await p.waitForTimeout(500); await look(); await p.waitForTimeout(2300); await look(); }
    if (id === 'variety') { await p.click('[data-again]'); await p.waitForTimeout(100); await look(); }
    if (id === 'alone') for (const g of ['rest', 'think', 'look']) { await p.click(`[data-solo=${g}]`); await p.waitForTimeout(200); await look(); }
    if (id === 'settings') for (const b of await p.$$('[data-leaf]')) { await b.click(); await p.waitForTimeout(60); await look(); }
    if (id === 'journal') { const text = () => p.textContent('[data-ink]'), before = await text(); await p.click('[data-toss]'); await p.waitForTimeout(150); if (await text() === before) say('the draft did not change'); await p.click('[data-kind=death]'); await p.waitForTimeout(150); await p.click('[data-keep]'); if (await p.isVisible('[data-toss]')) say('kept, yet still a draft'); await look(); }
    await p.screenshot({path: `rv/${w}x${h}-${lang ? 'fr' : 'en'}-${mode}-${id}.png`});
  }
  await c.close();
};
await Promise.all(Array.from({length: +process.env.LANES || 8}, async () => { for (let j; j = jobs.shift();) await one(j); }));
console.log([...new Set(found)].join('\n') || 'nothing found'); process.exitCode = found.length ? 1 : 0; await b.close();
