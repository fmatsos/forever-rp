(() => {
  const html = document.documentElement, body = document.body, root = body.dataset.root, walk = html.classList.contains("walk");
  const $ = (s, el = document) => el.querySelector(s), $$ = (s, el = document) => [...el.querySelectorAll(s)];
  const FILMS = {{actors}};
  const TAG = { enUS: "en", frFR: "fr", deDE: "de", esES: "es", ptBR: "pt-BR", ruRU: "ru", koKR: "ko", zhCN: "zh-Hans", zhTW: "zh-Hant" };
  const wait = ms => new Promise(r => setTimeout(r, ms)), pick = list => list[Math.floor(Math.random() * list.length)];
  const loaded = {}, get = name => loaded[name] ||= fetch(`${root}samples/${name}.json`).then(r => { if (!r.ok) throw r.status; return r.json(); }).catch(e => { delete loaded[name]; throw e; });

  const again = () => { history.scrollRestoration = "manual"; history.replaceState(null, "", "#" + here.id); location.reload(); }; // the pages of the two modes differ in height: back to the same place
  addEventListener("load", () => setTimeout(() => { history.scrollRestoration = "auto"; }, 500));
  $("[data-motion-name]").textContent = walk ? "[[Stop the animations||Arrêter les animations]]" : "[[Play the animations||Lancer les animations]]"; $("[data-motion]").title = $("[data-motion-name]").textContent;
  $("[data-motion]").addEventListener("click", () => { try { localStorage.setItem("site-animations", walk ? "off" : "on"); } catch (e) { return; } again(); });
  const sky = $("[data-night]"), dusk = () => sky.setAttribute("aria-pressed", String(html.classList.contains("night")));
  sky.addEventListener("click", () => { const night = html.classList.toggle("night"); dusk(); try { localStorage.setItem("site-night", night ? "on" : "off"); } catch (e) { /* for this visit only */ } }); dusk();

  /* ---- actors: the game's own emotes, filmed (tools/film) */
  const films = {}, film = name => films[name] ||= (async () => { const i = new Image(); i.src = `${root}assets/actors/${name}.webp`; await i.decode(); return i; })().catch(e => { delete films[name]; throw e; });
  const narrow = matchMedia("(max-width: 860px)"); // one bubble at a time there
  class Actor {
    constructor(el) { this.el = el; this.who = el.dataset.actor; this.sprite = document.createElement("div"); this.sprite.className = "sprite"; this.turn = 0; el.style.setProperty("--tall", this.who === "borin" || this.who === "stout" ? 300 : 425); }
    get rest() { return FILMS[this.who + "-stand"] ? "stand" : "talk"; }
    async play(what) { // resolves when a gesture is over; a loop goes on until something else is played
      const turn = ++this.turn, name = `${this.who}-${what}`, f = FILMS[name];
      try { await film(name); } catch (e) { return; }
      if (turn !== this.turn) return;
      if (this.sprite.parentNode !== this.el) { $("img", this.el)?.remove(); this.el.append(this.sprite); }
      Object.assign(this, { what, f, from: performance.now(), shown: -1 });
      const s = this.sprite.style, rows = Math.ceil(f.n / 6);
      s.backgroundImage = `url(${root}assets/actors/${name}.webp)`; s.backgroundSize = `600% ${rows * 100}%`;
      for (const k of ["x", "y", "w", "h"]) s.setProperty("--" + k, f[k]);
      this.el.style.setProperty("--tall", what === "sit" ? 200 : this.who === "borin" || this.who === "stout" ? 300 : 425);
      this.show(walk ? 0 : Math.floor(f.n * (f.loop ? 0 : .45)));
      if (f.loop) return;
      await wait(f.ms);
      if (turn === this.turn) this.play(this.rest);
    }
    show(i) { if (i === this.shown) return; this.shown = i; const rows = Math.ceil(this.f.n / 6); this.sprite.style.backgroundPosition = `${i % 6 * 20}% ${rows > 1 ? Math.floor(i / 6) / (rows - 1) * 100 : 0}%`; }
    tick(t) { if (!this.f || !walk) return; const k = (t - this.from) / this.f.ms; this.show(this.f.loop ? Math.floor(k % 1 * this.f.n) : Math.min(this.f.n - 1, Math.floor(k * this.f.n))); }
    say(text, lang) { // the bubble over the head
      (narrow.matches ? $$(".bubble") : [this.bubble]).forEach(b => b?.remove()); clearTimeout(this.hush);
      const b = this.bubble = document.createElement("div"); b.className = "bubble"; b.lang = lang || html.lang; b.textContent = text; this.el.append(b);
      this.hush = setTimeout(() => b.remove(), 2600 + text.length * 45);
    }
  }
  const beats = $$(".beat"), cast = {}, still = {};
  $$(".actor").forEach(el => { const a = new Actor(el), beat = el.closest(".beat").id; if (a.who === "borin") still[beat] = a; else cast[a.who] = a; });
  let here = beats[0], walker = null;
  if (walk) { const el = document.createElement("div"); el.id = "walker"; el.className = "actor"; el.dataset.actor = "borin"; el.setAttribute("aria-hidden", "true"); el.append($("#road .actor img").cloneNode()); $(".world").append(el); walker = new Actor(el); }
  const borin = () => walker || still[here.id];
  const everyone = [...Object.values(cast), ...(walker ? [walker] : [])];
  if (walk) requestAnimationFrame(function tick(t) { everyone.forEach(a => a.tick(t)); requestAnimationFrame(tick); });

  /* ---- the chat window: a line is written as the gesture begins */
  const log = $("[data-log]");
  const write = (text, kind = "", lang = html.lang) => { const p = document.createElement("p"); p.className = kind; p.lang = lang; p.textContent = text; log.append(p); while (log.children.length > 80) log.firstChild.remove(); log.scrollTop = log.scrollHeight; };
  const spoken = line => (line.match(/[«"“「„](.+)[»"”」“]/) || [])[1]?.trim();
  const emote = (actor, name, line, move, lang) => { write(name + (/[\u4e00-\u9fff]/.test(name) ? "" : " ") + line, "", lang); const words = spoken(line); if (words) actor.say(words, lang); else actor.bubble?.remove(); return actor.play(move); };
  const says = (actor, name, text, move = "talk") => { write(`[[{n} says: {t}||{n} dit : {t}]]`.replace("{n}", name).replace("{t}", text), "say"); actor.say(text); return actor.play(move); };

  /* ---- the hall: one gesture, and Brenna answers */
  // the emote the addon gives to the words, and what the game plays for it (its table Emotes)
  const MOVES = { HAIL: "wave", WAVE: "wave", BYE: "wave", KISS: "wave", BOW: "bow", DRINK: "drink", VICTORY: "cheer", CHEER: "cheer", THANK: "talk", NOD: "nod", SALUTE: "salute", CLAP: "clap", PRAY: "kneel" };
  const move = (who, token) => FILMS[`${who}-${MOVES[token]}`] ? MOVES[token] : "talk";
  const answer = gesture => gesture === "thanks" ? "toast" : gesture;
  const select = $("[data-locale]"), tones = $$(".tones [data-tone]"), used = {};
  let tone = "noble", scene = 0, met = 0;
  const next = (key, list) => list[(used[key] = (used[key] ?? -1) + 1) % list.length];
  const act = async gesture => {
    const mine = ++scene, code = select.value, lang = TAG[code];
    let data;
    try { data = await get(code); } catch (e) { write("[[The lines could not be loaded.||Les répliques n'ont pas pu être chargées.]]", "sys"); return; }
    if (mine !== scene) return;
    met++;
    cast.brenna.bubble?.remove();
    const [line, token] = next(code + tone + gesture, data.lines[tone][gesture]), [back, reply] = next(code + answer(gesture), data.replies[answer(gesture)]);
    film("brenna-" + move("brenna", reply)).catch(() => {});
    emote(borin(), data.me, line, move("borin", token), lang);
    await wait(walk ? 1900 : 900);
    if (mine === scene) emote(cast.brenna, data.she, back, move("brenna", reply), lang);
  };
  $$("[data-gesture]").forEach(b => { b.addEventListener("click", () => { $(".slot.call")?.classList.remove("call"); act(b.dataset.gesture); }); });
  tones.forEach(b => b.addEventListener("click", () => { tone = b.dataset.tone; tones.forEach(x => x.setAttribute("aria-pressed", String(x === b))); act("greet"); }));
  select.addEventListener("change", () => { if (here.id === "tavern") act("greet"); });

  /* ---- a thousand greetings, all over the screen */
  const flood = $("[data-flood]"), canvas = $("canvas", flood), count = $("[data-count]"), verdict = $("[data-verdict]");
  const digits = $$("[data-digits] .lt");
  let pouring = 0;
  $("[data-thousand]").addEventListener("click", async () => {
    let lines;
    try { lines = await get("[[roll-enUS||roll-frFR]]"); } catch (e) { return; }
    const mine = ++pouring, k = Math.min(2, devicePixelRatio || 1), c = canvas.getContext("2d"), seen = new Set();
    flood.hidden = false; verdict.textContent = ""; $("[data-dry]").focus(); borin().play("dance"); cast.brenna.play("laugh");
    const w = canvas.width = innerWidth * k, h = canvas.height = innerHeight * k, rows = Math.floor(h / (17 * k)), step = i => {
      for (; seen.n < i; seen.n++) { const n = seen.n, line = "Borin " + lines[n]; seen.add(lines[n]); c.fillStyle = "rgba(6, 4, 2, .8)"; const size = (11 + Math.random() * 7) * k, x = (Math.random() * 1.25 - .25) * w, y = ((n * 37 % rows) + 1) * 17 * k; c.globalAlpha = 1; c.font = `${size}px Marcellus, serif`; c.fillRect(x - 6 * k, y - 13 * k, c.measureText(line).width + 12 * k, 17 * k); c.globalAlpha = .4 + Math.random() * .6; c.fillStyle = n % 7 ? "#ff9c60" : "#ffd100"; c.fillText(line, x, y); }
      const n = String(seen.size); count.replaceChildren(...[...n].flatMap((c, k) => [...(k && (n.length - k) % 3 === 0 ? [document.createTextNode("\u2009")] : []), digits[c].cloneNode(true)])); count.setAttribute("aria-label", n);
    };
    seen.n = 0;
    const end = () => { step(1000); verdict.textContent = "[[greetings. Not one repeated.||saluts. Pas un en double.]]"; };
    if (!walk) { end(); return; }
    const from = performance.now();
    requestAnimationFrame(function pour(t) { if (mine !== pouring) return; const x = Math.min(1, Math.max(0, (t - from) / 5200)); if (x < 1) { step(Math.floor(1000 * x * x)); requestAnimationFrame(pour); } else end(); });
  });
  const dry = () => { if (flood.hidden) return; pouring++; flood.hidden = true; borin().play(borin().rest); $("[data-thousand]").focus(); };
  $("[data-dry]").addEventListener("click", dry);
  addEventListener("keydown", e => { if (e.key === "Escape") dry(); if (e.key === "Tab" && !flood.hidden) { e.preventDefault(); $("[data-dry]").focus(); } });

  /* ---- the journal, as the addon shows it: what is kept is in ink, a draft in pale ink until one keeps it */
  const DAYS = "[[Day 10,Day 11,Day 12,Day 13,Day 14,Day 15,Day 16||Dixième jour,Onzième jour,Douzième jour,Treizième jour,Quatorzième jour,Quinzième jour,Seizième jour]]".split(",");
  const MOMENTS = { travel: "[[In the morning||Au matin]]", met: "[[In the daytime||En journée]]", death: "[[In the evening||Au soir]]" };
  const kept = $("[data-kept]"), ink = $("[data-ink]"), when = $("[data-moment]"), foot = $("[data-book] .foot"), days = [];
  let day = 2, writing = 0, aloud = 0;
  const moment = kind => MOMENTS[kind] + ", Loch Modan";
  const page = async kind => next("page" + tone + kind, (await get("[[enUS||frFR]]")).pages[tone][kind]);
  const open = async (typed) => { // shows the day; typed: the draft is being written
    const d = days[day] ||= { kept: [ ["travel", await page("travel")] ], draft: [day % 2 ? "death" : "met", await page(day % 2 ? "death" : "met")], done: day < 2 }, mine = ++writing;
    $("[data-day]").textContent = DAYS[day];
    kept.replaceChildren(...d.kept.flatMap(([kind, text]) => { const m = document.createElement("p"), p = document.createElement("p"); m.className = "moment"; m.textContent = moment(kind); p.textContent = text; return [m, p]; }));
    when.textContent = moment(d.draft[0]); ink.classList.toggle("draft", !d.done); foot.hidden = d.done;
    $("[data-turn='-1']").disabled = day === 0; $("[data-turn='1']").disabled = day === DAYS.length - 1 || !d.done;
    const text = d.draft[1];
    if (!walk || !typed) { ink.style.minHeight = ""; ink.textContent = text; return; }
    ink.setAttribute("aria-live", "off"); ink.style.minHeight = ""; ink.textContent = text; ink.style.minHeight = ink.offsetHeight + "px"; ink.textContent = ""; // its room is kept: the book does not grow
    for (let i = 1; i <= text.length; i++) { if (mine !== writing) return; ink.textContent = text.slice(0, i); await wait(24); }
  };
  const pen = () => open(true).catch(() => {});
  const hush = () => { aloud++; };
  $("[data-keep]").addEventListener("click", async () => { hush(); const d = days[day]; if (!d) return; d.done = true; await open(false); write("[[Kept in the journal.||Gardé dans le journal.]]", "sys"); if (day === DAYS.length - 1) return; const mine = writing; await wait(1400); if (mine === writing) { day++; pen(); } });
  $("[data-toss]").addEventListener("click", async () => { hush(); const d = days[day]; if (!d) return; d.draft = [d.draft[0], await page(d.draft[0])]; pen(); });
  $$("[data-turn]").forEach(b => b.addEventListener("click", () => { hush(); day += +b.dataset.turn; open(!days[day] && day > 1).catch(() => {}); }));
  $$("[data-tell]").forEach(b => b.addEventListener("click", () => write(b.dataset.tell, "sys")));
  $("[data-read]").addEventListener("click", async () => { // aloud, for those around
    const d = days[day], mine = ++aloud; if (!d) return;
    write("Borin [[opens a notebook and reads aloud.||ouvre son carnet et lit à voix haute.]]");
    for (const [, text] of [...d.kept, ...(d.done ? [d.draft] : [])]) { await wait(900); if (mine !== aloud || here.id !== "camp") break; says(borin(), "Borin", text, "sit"); await wait(1600 + text.length * 45); }
    if (mine === aloud && here.id === "camp") borin().play("sit");
  });

  /* ---- the rumours */
  const facts = $$(".facts li").map(li => { const b = document.createElement("button"); b.type = "button"; b.className = "bronze"; b.append(...li.childNodes); b.setAttribute("aria-pressed", "false"); li.append(b); b.addEventListener("click", () => rumour(b)); return b; });
  let told = 0, gossip = 0;
  const rumour = async b => {
    const mine = ++gossip, [who, name, other] = told++ % 2 ? [cast.mira, "Mira", cast.stout] : [cast.stout, "Orik", cast.mira];
    facts.forEach(x => x.setAttribute("aria-pressed", String(x === b)));
    other.bubble?.remove(); other.play("laugh"); says(who, name, b.parentNode.dataset.rumour);
    await wait(1500);
    if (mine === gossip && here.id === "town") borin().play(told % 2 ? "laugh" : "bow");
  };

  /* ---- the quest */
  $("[data-accept]").addEventListener("click", () => { $("[data-step]").classList.add("done"); write("[[Quest accepted: A Story of Your Own||Quête acceptée : Une histoire à soi]]", "sys"); borin().play("cheer"); says(cast.captain, "[[Captain Ulfa||Capitaine Ulfa]]", "[[Go on, then. The world is listening.||Allez-y. Le monde vous écoute.]]", "salute"); });

  /* ---- arriving somewhere, for the first time or not */
  const been = new Set();
  const arrive = async beat => {
    const first = !been.has(beat.id); been.add(beat.id);
    if (beat.id === "camp") { borin().play("sit"); if (first) { pen(); get("[[enUS||frFR]]").then(d => emote(borin(), d.me, d.lines[tone].rest[0][0], "sit")).catch(() => {}); } return; }
    if (!first) return;
    if (beat.id === "road") { write("[[Welcome to Forever RP.||Bienvenue dans Forever RP.]]", "sys"); borin().play("wave"); borin().say(COME); }
    if (beat.id === "tavern") { await wait(500); if (here !== beat) { been.delete(beat.id); return; } await act("greet"); if (met < 2) $("[data-gesture=toast]").classList.add("call"); }
    if (beat.id === "town") rumour(facts[0]);
    if (beat.id === "install") says(cast.captain, "[[Captain Ulfa||Capitaine Ulfa]]", "[[I have a task for you.||J'ai une tâche pour vous.]]");
  };
  const enter = beat => {
    here = beat;
    beats.forEach(b => body.classList.toggle("at-" + b.id, b === beat));
    $$(".steps a").forEach(a => a.hash === "#" + beat.id ? a.setAttribute("aria-current", "true") : a.removeAttribute("aria-current"));
    const after = beats[beats.indexOf(beat) + 1]; if (after) $$("img", after).forEach(i => { i.loading = "eager"; });
    Object.values(cast).filter(a => beat.contains(a.el) && !a.f).forEach(a => a.play(a.rest));
  };
  const progress = () => html.style.setProperty("--xp", Math.min(1, scrollY / Math.max(1, $("main").offsetHeight - innerHeight)));
  const ends = () => body.classList.toggle("at-end", $("footer").getBoundingClientRect().top < innerHeight * .97);

  /* ---- how tall they stand: under what is written over their heads, and the rumour they tell */
  const SIZE = {}, COME = "[[Come along?||Vous venez ?]]", RUMOURS = $$(".facts li").map(li => li.dataset.rumour);
  const SCENES = [["road", ".title", ".me", 340, [COME]], ["tavern", ".title", ".them", 425, RUMOURS], ["camp", ".book", ".me", 200, []], ["town", ".facts", ".far", 425, RUMOURS], ["install", ".quest", ".them", 425, []]];
  const fit = () => {
    for (const [id, above, by, tall, lines] of SCENES) {
      const beat = $("#" + id), me = still[id].el; beat.style.removeProperty("--u"); me.style.display = "block";
      let u = parseFloat(getComputedStyle(me, "::before").width) / 150;
      if (id === "town" || narrow.matches) {
        const top = $(above, beat), who = $(by, beat), b = document.createElement("div"); b.className = "bubble"; who.append(b);
        const bubble = Math.max(0, ...lines.map(line => { b.textContent = line; return b.offsetHeight + 26; })); b.remove();
        u = Math.max(.15, Math.min(u, (beat.offsetHeight - parseFloat(getComputedStyle(who).bottom) - top.offsetTop - top.offsetHeight - bubble - 12) / tall)); beat.style.setProperty("--u", u + "px");
      }
      SIZE[id] = u; me.style.display = "";
    }
  };
  fit(); addEventListener("resize", fit); document.fonts.ready.then(fit); new ResizeObserver(() => { if (narrow.matches) fit(); }).observe($(".book"));

  if (walk) {
    let vw, vh, dwell, pace, wide, x = 0, at = 0, moving = false, stopped = 0, arrived = null, last = 0;
    const stop = i => i * (dwell + pace) + (i ? dwell * .5 : 0);
    const want = y => { const i = Math.min(beats.length - 1, Math.floor(y / (dwell + pace))), r = y - i * (dwell + pace); return i === beats.length - 1 || r < dwell ? i : i + (r - dwell) / pace; };
    const layout = () => { const y = at; vw = html.clientWidth; vh = beats[0].offsetHeight; dwell = vh * .5; pace = vh * 1.1; wide = vw + vh * .45; html.style.setProperty("--long", (beats.length - 1) * (dwell + pace) + dwell + $(".world").offsetHeight + "px"); return y; };
    layout(); at = x = want(scrollY);
    addEventListener("resize", layout);
    const world = $(".world");
    let leaping = false;
    const go = async (i, smooth = true) => { // to the next place on foot, further in the blink of an eye
      if (!smooth || Math.abs(i - x) <= 1.3) { scrollTo({ top: stop(i), behavior: smooth ? "smooth" : "instant" }); return; }
      leaping = true; world.classList.add("leap"); await wait(300);
      scrollTo({ top: stop(i), behavior: "instant" }); x = want(scrollY); walker.play("stand"); walker.el.classList.remove("back"); place(); await wait(120);
      world.classList.remove("leap"); leaping = false;
    };
    const place = () => {
      beats.forEach((b, i) => { b.style.transform = `translateX(${(i - x) * wide}px)`; b.style.setProperty("--slip", (x - i) * vw * .035 + "px"); b.style.setProperty("--near", Math.max(0, Math.min(1, 1 - (Math.abs(i - x) - .1) * 3.4)).toFixed(3)); });
      const i = Math.floor(x), f = x - i, spot = n => parseFloat(LEFT[beats[Math.min(n, beats.length - 1)].id] ?? 0);
      walker.el.style.left = (spot(i) * (1 - f) + spot(i + 1) * f) + "px";
      const size = n => SIZE[beats[Math.min(n, beats.length - 1)].id]; walker.el.style.setProperty("--u", size(i) * (1 - f) + size(i + 1) * f + "px");
      walker.el.style.bottom = (FLOOR[beats[i].id] * (1 - f) + FLOOR[beats[Math.min(i + 1, beats.length - 1)].id] * f) + world.offsetHeight - beats[0].offsetHeight + "px";
    };
    let LEFT = {}, FLOOR = {};
    const measure = () => { Object.entries(still).forEach(([id, a]) => { a.el.style.display = "block"; const s = getComputedStyle(a.el); LEFT[id] = parseFloat(s.left); FLOOR[id] = parseFloat(s.bottom); a.el.style.display = ""; }); };
    measure(); addEventListener("resize", () => { measure(); place(); }); document.fonts.ready.then(() => place()); new ResizeObserver(() => place()).observe($(".book"));
    const near = () => beats[Math.round(x)];
    enter(near()); place();
    requestAnimationFrame(function step(t) {
      const dt = Math.min(50, t - last); last = t;
      const y = want(scrollY), gap = y - x;
      if (Math.abs(gap) > .0008) {
        x += gap * (1 - Math.exp(-dt / 140)); if (Math.abs(y - x) < .0008) x = y;
        place();
        if (Math.abs(gap) > .004) { stopped = 0; if (!moving) { moving = true; walker.bubble?.remove(); arrived = null; } if (walker.what !== "walk") walker.play("walk"); walker.el.classList.toggle("back", gap < 0); }
      }
      if (moving && Math.abs(gap) <= .004 && (stopped += dt) > 90) { moving = false; walker.el.classList.remove("back"); walker.play("stand"); }
      if (near() !== here) enter(near());
      if (!moving && arrived !== here && Math.abs(x - Math.round(x)) < .02) { arrived = here; arrive(here); }
      requestAnimationFrame(step);
    });
    // nobody stays between two places: once the scroll rests, Borin walks on to the one he was heading for
    let resting, touching = false, before = scrollY, heading = 1;
    const rest = () => { clearTimeout(resting); resting = setTimeout(() => { const y = want(scrollY), f = y % 1; if (touching || leaping || f < .001) return; go(heading > 0 ? (f > .12 ? Math.ceil(y) : Math.floor(y)) : (f < .88 ? Math.floor(y) : Math.ceil(y))); }, 260); };
    addEventListener("touchstart", () => { touching = true; }, { passive: true });
    for (const e of ["touchend", "touchcancel"]) addEventListener(e, () => { touching = false; rest(); }, { passive: true });
    addEventListener("scroll", () => { progress(); ends(); if (Math.abs(scrollY - before) > 1) heading = Math.sign(scrollY - before); before = scrollY; rest(); }, { passive: true });
    const byHash = (hash, smooth) => { const i = beats.findIndex(b => "#" + b.id === hash); if (i < 0) return false; go(i, smooth); return true; };
    addEventListener("click", e => { const a = e.target.closest("a[href^='#']"); if (a && byHash(a.hash, true)) { e.preventDefault(); history.replaceState(null, "", a.hash); } });
    addEventListener("focusin", e => { const i = beats.indexOf(e.target.closest(".beat")); if (i >= 0 && Math.abs(want(scrollY) - i) > .05) go(i, false); });
    if (location.hash) requestAnimationFrame(() => byHash(location.hash, false));
  } else {
    const look = new IntersectionObserver(all => all.forEach(e => { if (e.isIntersecting) { enter(e.target); arrive(e.target); } }), { threshold: .55 });
    beats.forEach(b => look.observe(b));
    if (location.hash) requestAnimationFrame(() => beats.find(b => "#" + b.id === location.hash)?.scrollIntoView());
    addEventListener("scroll", () => { progress(); ends(); }, { passive: true });
  }
  if (walk) ink.textContent = when.textContent = ""; // written once there
  matchMedia("(max-height: 479px)").addEventListener("change", again);
  progress(); ends();
})();
