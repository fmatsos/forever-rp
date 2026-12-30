(() => {
  const html = document.documentElement, root = document.body.dataset.root;
  const $ = (s, el = document) => el.querySelector(s), $$ = (s, el = document) => [...el.querySelectorAll(s)];
  const POSES = {{poses}};
  const TAG = { enUS: "en", frFR: "fr", deDE: "de", esES: "es", ptBR: "pt-BR", ruRU: "ru", koKR: "ko", zhCN: "zh-Hans", zhTW: "zh-Hant" }, HERE = "[[enUS||frFR]]";
  const wait = ms => new Promise(r => setTimeout(r, ms)), moves = () => html.classList.contains("motion");
  const keep = (key, on) => { try { localStorage.setItem(key, on ? "on" : "off"); } catch (e) { /* for this visit only */ } };
  const loaded = {}, get = name => loaded[name] ||= fetch(root + "samples/" + name + ".json").then(r => { if (!r.ok) throw r.status; return r.json(); }).catch(e => { delete loaded[name]; throw e; });
  const used = {}, next = (key, list) => list[(used[key] = (used[key] ?? -1) + 1) % list.length];
  const parts = $$("main > section");

  const again = (el, name) => { el.classList.remove(name); void el.offsetWidth; el.classList.add(name); }; // the same little animation, once more

  /* ---- the two buttons */
  const sky = $("[data-night]"), pause = $("[data-motion]");
  const label = () => { sky.setAttribute("aria-pressed", String(html.classList.contains("night"))); pause.title = $("[data-motion-name]").textContent = moves() ? "[[Stop the animations||Arrêter les animations]]" : "[[Play the animations||Lancer les animations]]"; };
  sky.addEventListener("click", () => { again(sky, "turned"); keep("site-night", html.classList.toggle("night")); label(); });
  pause.addEventListener("click", () => { // the parts are longer with the animations: the one being read stays where it was
    const part = parts.findLast(p => p.getBoundingClientRect().top <= innerHeight / 2) || parts[0], was = part.getBoundingClientRect().top;
    const on = html.classList.toggle("motion"); html.classList.toggle("still", !on); keep("site-animations", on); label(); fit();
    scrollBy({ top: part.getBoundingClientRect().top - Math.max(was, -innerHeight * .2), behavior: "instant" });
  });
  label();

  /* ---- what is on the screen, and what is about to be */
  const near = new IntersectionObserver(all => all.forEach(e => e.target.classList.toggle("near", e.isIntersecting)) || roll(), { rootMargin: "60% 0px" });
  parts.forEach(p => near.observe(p));
  const air = $(".air"), tabs = $$("nav a"); let here = parts[0];
  const spy = new IntersectionObserver(all => all.forEach(e => { if (!e.isIntersecting) return; here = e.target; const id = "#" + (here.dataset.tab || here.id); tabs.forEach(a => a.hash === id ? a.setAttribute("aria-current", "true") : a.removeAttribute("aria-current")); air.dataset.air = here.dataset.air; calm(); if (here.id === "variety") tally(); }), { rootMargin: "-45% 0px -54%" });
  parts.forEach(p => spy.observe(p));
  const fit = () => parts.forEach(p => { const c = $(".content", p); c.classList.toggle("pin", c.getBoundingClientRect().height <= innerHeight + 2); }); // a part that does not fit the screen is not held
  new ResizeObserver(fit).observe(document.body); fit();
  if (!CSS.supports("animation-timeline: view()")) { // the same animations, moved by hand
    const move = () => { for (const p of parts) { const r = p.getBoundingClientRect(), y = innerHeight - r.top; p.style.setProperty("--e", Math.min(1, Math.max(0, y / innerHeight)).toFixed(3)); p.style.setProperty("--d", Math.min(1, Math.max(0, -r.top / r.height)).toFixed(4)); p.style.setProperty("--c", Math.min(1, Math.max(0, y / (innerHeight + r.height))).toFixed(4)); } html.style.setProperty("--xp", (scrollY / Math.max(1, html.scrollHeight - innerHeight)).toFixed(4)); };
    addEventListener("scroll", move, { passive: true }); addEventListener("resize", move); move();
  }

  /* ---- the people of the places, drawn live: large screens only, with the animations (src/stage.js). Two canvases go from part to part */
  const cinema = matchMedia("(min-width: 900px) and (min-aspect-ratio: 3/4)"), roomy = () => cinema.matches && moves() && !html.classList.contains("slow") && !navigator.connection?.saveData;
  const lives = parts.filter(p => $("[data-live]", p)), stages = [], clock = () => performance.now() / 1000;
  const stageOf = p => stages[lives.indexOf(p) % 2];
  const calm = () => { air.hidden = roomy() && !!$(".live.on", here); }; // where somebody moves, nothing else does: the rest of the screen is not drawn again
  const enter = async p => { // the canvas of this part comes, and those of the place with it
    const i = lives.indexOf(p) % 2, s = stages[i] ||= { canvas: Object.assign(document.createElement("canvas"), { className: "live" }) }, name = $("[data-live]", p).dataset.live;
    if (s.name === name) return; s.name = name; s.shown = false; s.canvas.classList.remove("on");
    try {
      s.stage ||= (await import(new URL(root + "assets/gl/stage.js", location.href))).default(s.canvas, new URL(root + "assets/gl/", location.href).href);
      const stage = await s.stage; if (s.name !== name) return;
      s.canvas.remove(); await stage.enter(name); if (s.name !== name) return;
      $("[data-live]", p).append(s.canvas); s.live = stage; s.part = p; s.since = clock(); s.shown = true; stage.draw(0); s.canvas.classList.add("on"); calm(); go();
    } catch (e) { console.warn(e); s.name = null; if (!s.live) html.classList.add("slow"); }
  };
  const gauge = location.search.includes("mesure") && document.body.appendChild(Object.assign(document.createElement("p"), { className: "gauge" })); // ?mesure: what this computer manages
  let going = false, before = 0, pace = [];
  const go = () => { if (!going) { going = true; before = 0; pace = []; requestAnimationFrame(tick); } };
  const tick = t => {
    const on = roomy() && !document.hidden ? stages.filter(s => s.shown && s.part.classList.contains("seen")) : [];
    if (!on.length) { going = false; return; }
    on.forEach(s => s.live.draw(clock() - s.since));
    if (before) pace.push(t - before); before = t;
    if (gauge) { gauge.beats = (gauge.beats || []).filter(x => t - x < 1000); gauge.beats.push(t); gauge.textContent = gauge.beats.length + " [[images a second||images par seconde]] · " + on.map(s => s.canvas.width + "x" + s.canvas.height).join(" + ") + " · " + innerWidth + "x" + innerHeight + " @" + devicePixelRatio; }
    if (pace.length > 90 || pace.length > 5 && pace.reduce((a, b) => a + b) > 2500) { // as fluid as the game: fewer pixels first, then the pictures
      const ms = pace.sort((a, b) => a - b)[Math.floor(pace.length * .66)]; pace = [];
      if (ms > 24) { const q = on[0].live.quality; if (q > .45) stages.forEach(s => { if (s.live) s.live.quality = q * .75; }); else if (ms > 60 && !gauge) { html.classList.add("slow"); stages.forEach(s => { s.shown = false; s.canvas.classList.remove("on"); }); calm(); } }
    }
    requestAnimationFrame(tick);
  };
  const roll = () => { if (roomy()) { const want = lives.filter(p => p.classList.contains("seen")); want.push(...lives.filter(p => p.classList.contains("near") && !want.some(q => lives.indexOf(q) % 2 === lives.indexOf(p) % 2))); want.slice(0, 2).forEach(enter); } calm(); go(); };
  const seen = new IntersectionObserver(all => { all.forEach(e => e.target.classList.toggle("seen", e.isIntersecting)); roll(); }, { rootMargin: "-3% 0px" });
  parts.forEach(p => seen.observe(p)); cinema.addEventListener("change", roll); pause.addEventListener("click", roll); document.addEventListener("visibilitychange", roll);

  /* ---- what floats in the air: embers by a fire, fireflies in the evening, motes in the sun */
  const some = (a, b) => a + Math.random() * (b - a);
  air.append(...Array.from({ length: 22 }, () => { const i = document.createElement("i"); i.style.cssText = "--x:" + some(0, 100) + "%;--s:" + some(8, 16) + "px;--w:" + some(-40, 40) + "px;--t:" + some(18, 40) + "s;--d:" + some(-40, 0) + "s"; return i; }));

  /* ---- the chat window */
  const write = (log, name, line, lang) => { const p = document.createElement("p"); p.lang = lang; p.textContent = name + (/[\u4e00-\u9fff]/.test(name) ? "" : " ") + line; log.append(p); while (log.children.length > 40) log.firstElementChild.remove(); log.scrollTop = log.scrollHeight; };
  const tied = line => line.replace(/ (?=[»:;!?])/g, "\u00a0").replace(/« /g, "«\u00a0"); // no line begins with a sign, in French
  const spoken = line => (line.match(/[«"“「„](.+)[»"”」“]/) || [])[1]?.trim();
  const failed = log => write(log, "[[The lines could not be loaded.||Les répliques n'ont pas pu être chargées.]]", "", html.lang);

  /* ---- you meet someone: they stand in the inn, drawn there in each pose (tools/world); a gesture shows its own, then they stand again */
  const map = $("#meet .map"), log = $("#meet .log"), turns = {};
  // the emote the addon gives to the words, and what the game plays for it (its table Emotes)
  const MOVES = { HAIL: "wave", WAVE: "wave", HELLO: "wave", BYE: "wave", KISS: "wave", BOW: "bow", DRINK: "drink", VICTORY: "cheer", CHEER: "cheer", THANK: "talk", NOD: "nod", SALUTE: "salute", CLAP: "clap", PRAY: "kneel" };
  const move = (who, token) => POSES[who + "-" + MOVES[token]] ? MOVES[token] : "talk";
  const show = async (who, what) => {
    const inn = stageOf($("#meet")); if (roomy() && inn?.shown && inn.name === "tavern") { if (what !== "stand") inn.live.play(who, what, () => clock() - inn.since); return; } // she turns to it from the pose she is in
    const turn = turns[who] = (turns[who] || 0) + 1, f = POSES[who + "-" + what], i = new Image(f.px, f.py);
    i.src = root + "assets/pose-" + who + "-" + what + ".webp"; i.alt = ""; i.className = "pose new"; i.dataset.who = who;
    Object.assign(i.style, { left: f.x + "%", top: f.y + "%", width: f.w + "%", height: f.h + "%" });
    try { await i.decode(); } catch (e) { return; }
    if (turn !== turns[who]) return;
    const before = $$("[data-who=" + who + "]", map); $(".bubble", map)?.before(i) ?? map.append(i);
    await wait(moves() ? 200 : 0); before.forEach(b => b.remove());
    if (what !== "stand") { await wait(2600); if (turn === turns[who]) show(who, "stand"); }
  };
  const say = (who, text, lang) => {
    $(".bubble", map)?.remove(); if (!text) return;
    const f = POSES[who + "-stand"], b = document.createElement("div"); b.className = "bubble"; b.lang = lang; b.textContent = text; b.style.setProperty("--top", f.top + "%"); b.style.setProperty("--mid", f.mid + "%"); map.append(b);
    setTimeout(() => b.remove(), 2600 + text.length * 60);
  };
  const emote = (who, name, line, token, lang) => { const what = move(who, token); line = tied(line); write(log, name, line, lang); say(who, spoken(line), lang); show(who, what); };
  const select = $("[data-locale]"), tone = $("[data-tone]");
  let scene = 0, last = "greet";
  const act = async gesture => {
    const mine = ++scene, code = select.value, lang = TAG[code], answer = { thanks: "toast", friend: "greet" }[gesture] || gesture;
    last = gesture;
    let data;
    try { data = await get(code); } catch (e) { failed(log); return; }
    if (mine !== scene) return;
    const [line, token] = next(code + tone.value + gesture, data.lines[tone.value][gesture]), [back, reply] = next(code + "-" + answer, data.replies[answer]);
    emote("borin", data.me, line, token, lang);
    await wait(2300);
    if (mine === scene) emote("brenna", data.she, back, reply, lang);
  };
  $$("[data-gesture]").forEach(b => b.addEventListener("click", () => { again(b, "used"); act(b.dataset.gesture); }));
  tone.addEventListener("change", () => act(last)); select.addEventListener("change", () => act(last));

  /* ---- the variety: the count runs once; a line is taken to pieces */
  let counted = false;
  const tally = () => {
    if (counted || !moves()) return; counted = true;
    const b = $("[data-count]"), end = b.textContent, n = +end.replace(/\D/g, ""), from = performance.now();
    requestAnimationFrame(function run(t) { const k = Math.min(1, Math.max(0, t - from) / 1600); b.textContent = k < 1 ? Math.round(n * (1 - (1 - k) ** 3)).toLocaleString(html.lang).replace(/\s/g, "\u202f") : end; if (k < 1) requestAnimationFrame(run); });
  };
  let pieces;
  $("[data-again]").addEventListener("click", async () => {
    try { pieces ||= await get(HERE).then(d => Object.values(d.lines).flatMap(t => ["greet", "present", "friend", "toast", "battle", "victory", "thanks", "farewell"].flatMap(g => t[g])).map(([line]) => line.match(/^([^,:«"]+), ([^:«"]+?) ?: ([«"].+)$/)).filter(Boolean).sort(() => Math.random() - .5)); } catch (e) { return; }
    const [, a, m, w] = next("pieces", pieces); $("[data-act]").textContent = "Borin " + a; $("[data-manner]").textContent = m; $("[data-words]").textContent = tied(w); $$(".made dd").forEach(d => again(d, "new"));
  });

  /* ---- nobody around: a gesture, or a scene, one click a step */
  const quiet = $("#alone .log"), stage = $("[data-scene]"), steps = stage.dataset.scene.split("|");
  let step = 0;
  const camp = what => { const s = stageOf($("#alone")); if (roomy() && s?.shown && s.name === "camp") s.live.alone("borin", what, () => clock() - s.since); }; // he does what the line says
  $$("[data-solo]").forEach(b => b.addEventListener("click", async () => { try { const d = await get(HERE), [line, token] = next("solo" + b.dataset.solo, d.lines.noble[b.dataset.solo]); write(quiet, d.me, tied(line), html.lang); camp({ NOD: "nod", WAVE: "wave" }[token] || b.dataset.solo); } catch (e) { failed(quiet); } }));
  stage.addEventListener("click", () => { camp(["rest", "rest", "leave"][step]); write(quiet, "Borin", tied(steps[step]), html.lang); step = (step + 1) % steps.length; $("[data-step-of]").textContent = step + 1 + "/" + steps.length; });

  /* ---- the journal: a draft in pale ink until one keeps it */
  const ink = $("[data-ink]"), kinds = $$("[data-kind]"), kept = $("[data-kept]"), choice = $$("[data-toss], [data-keep]");
  let kind = "travel";
  used["page" + kind] = 0; // the first one is already on the page
  const draft = async () => { try { ink.textContent = tied(next("page" + kind, (await get(HERE)).pages.noble[kind])); } catch (e) { return; } ink.className = "draft"; again(ink, "new"); kept.textContent = ""; choice.forEach(b => { b.hidden = false; }); };
  kinds.forEach(b => b.addEventListener("click", () => { kind = b.dataset.kind; kinds.forEach(x => x.setAttribute("aria-pressed", String(x === b))); draft(); }));
  $("[data-toss]").addEventListener("click", draft);
  $("[data-keep]").addEventListener("click", () => { ink.className = ""; choice.forEach(b => { b.hidden = true; }); kept.textContent = "[[Kept. The addon will not touch it again.||Gardé. L'addon n'y touchera plus.]]"; $("[data-kind='" + kind + "']").focus({ preventScroll: true }); });

  /* ---- the settings: one page at a time */
  const leaves = $$("[data-leaf]"), sheets = $$(".sheet");
  leaves.forEach((b, i) => b.addEventListener("click", () => { leaves.forEach(x => x.setAttribute("aria-pressed", String(x === b))); sheets.forEach((s, k) => s.classList.toggle("shown", k === i)); }));

  $("[data-accept]").addEventListener("click", () => $("[data-step]").classList.add("done"));
})();
