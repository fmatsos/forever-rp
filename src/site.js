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

  /* ---- the two buttons */
  const sky = $("[data-night]"), pause = $("[data-motion]");
  const label = () => { sky.setAttribute("aria-pressed", String(html.classList.contains("night"))); pause.title = $("[data-motion-name]").textContent = moves() ? "[[Stop the animations||Arrêter les animations]]" : "[[Play the animations||Lancer les animations]]"; };
  sky.addEventListener("click", () => { keep("site-night", html.classList.toggle("night")); label(); });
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

  /* ---- the films of the places: large screens only, with the animations, one part at a time (tools/world/film.mjs) */
  const cinema = matchMedia("(min-width: 900px) and (min-aspect-ratio: 3/4)"), roomy = () => cinema.matches && moves() && !html.classList.contains("slow") && !navigator.connection?.saveData;
  const load = v => { if (!v.src) { v.addEventListener("playing", () => v.classList.add("rolling")); v.preload = "auto"; v.src = root + "assets/" + v.dataset.film + ".webm"; } };
  const calm = () => { air.hidden = roomy() && !!$(".film[loop]", here); }; // where a film plays, nothing else moves: the rest of the screen is not drawn again
  const roll = () => parts.forEach(p => $$(".film[loop]", p).forEach(v => { if (roomy() && (p.classList.contains("near") || p.classList.contains("seen"))) load(v); if (roomy() && p.classList.contains("seen")) v.play().catch(() => {}); else if (v.src) v.pause(); }));
  // as fluid as the game, or not at all: a computer that skips more than half of them goes back to the pictures
  const count = v => { const q = v.getVideoPlaybackQuality?.(); return q ? [q.totalVideoFrames, q.droppedVideoFrames] : [0, 0]; };
  const watch = setInterval(() => {
    let shown = 0, missed = 0; const on = $$(".film[loop].rolling").filter(v => !v.paused);
    on.forEach(v => { const [a, b] = count(v), [x, y] = v.was || [a, b]; v.was = [a, b]; shown += a - x; missed += b - y; });
    if (shown < 60) return; slow = missed / shown > .55 ? slow + 1 : 0;
    if (slow > 2) { clearInterval(watch); html.classList.add("slow"); roll(); calm(); $$(".film").forEach(v => v.classList.remove("rolling")); }
  }, 2000);
  let slow = 0;
  const seen = new IntersectionObserver(all => { all.forEach(e => e.target.classList.toggle("seen", e.isIntersecting)); roll(); }, { rootMargin: "-3% 0px" });
  parts.forEach(p => seen.observe(p)); cinema.addEventListener("change", () => { roll(); calm(); }); pause.addEventListener("click", roll);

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
  const INN = {{inn}};
  const act60 = (who, what) => new Promise((done, fail) => { // the gesture as the game plays it, over the one who stands
    const [x, y, w, h] = INN[who], v = document.createElement("video"), end = () => { v.classList.remove("rolling"); setTimeout(() => v.remove(), 300); done(); };
    Object.assign(v, { className: "film", muted: true, playsInline: true, src: root + "assets/inn-" + who + "-" + what + ".webm" }); v.dataset.gestureOf = who; Object.assign(v.style, { left: x + "%", top: y + "%", width: w + "%", height: h + "%" });
    v.addEventListener("playing", () => { $$("[data-gesture-of=" + who + "]", map).forEach(o => { if (o !== v) { o.classList.remove("rolling"); setTimeout(() => o.remove(), 300); } }); v.classList.add("rolling"); });
    v.addEventListener("ended", end); v.addEventListener("error", () => { v.remove(); fail(); }); map.append(v); v.play().catch(() => { v.remove(); fail(); });
  });
  const show = async (who, what) => {
    if (roomy() && what !== "stand") { try { await act60(who, what); return; } catch (e) { /* no film: the picture of the gesture */ } }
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
  $$("[data-gesture]").forEach(b => b.addEventListener("click", () => act(b.dataset.gesture)));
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
    const [, a, m, w] = next("pieces", pieces); $("[data-act]").textContent = "Borin " + a; $("[data-manner]").textContent = m; $("[data-words]").textContent = tied(w);
  });

  /* ---- nobody around: a gesture, or a scene, one click a step */
  const quiet = $("#alone .log"), stage = $("[data-scene]"), steps = stage.dataset.scene.split("|");
  let step = 0;
  $$("[data-solo]").forEach(b => b.addEventListener("click", async () => { try { const d = await get(HERE); write(quiet, d.me, tied(next("solo" + b.dataset.solo, d.lines.noble[b.dataset.solo])[0]), html.lang); } catch (e) { failed(quiet); } }));
  stage.addEventListener("click", () => { write(quiet, "Borin", tied(steps[step]), html.lang); step = (step + 1) % steps.length; $("[data-step-of]").textContent = step + 1 + "/" + steps.length; });

  /* ---- the journal: a draft in pale ink until one keeps it */
  const ink = $("[data-ink]"), kinds = $$("[data-kind]"), kept = $("[data-kept]"), choice = $$("[data-toss], [data-keep]");
  let kind = "travel";
  used["page" + kind] = 0; // the first one is already on the page
  const draft = async () => { try { ink.textContent = tied(next("page" + kind, (await get(HERE)).pages.noble[kind])); } catch (e) { return; } ink.className = "draft"; kept.textContent = ""; choice.forEach(b => { b.hidden = false; }); };
  kinds.forEach(b => b.addEventListener("click", () => { kind = b.dataset.kind; kinds.forEach(x => x.setAttribute("aria-pressed", String(x === b))); draft(); }));
  $("[data-toss]").addEventListener("click", draft);
  $("[data-keep]").addEventListener("click", () => { ink.className = ""; choice.forEach(b => { b.hidden = true; }); kept.textContent = "[[Kept. The addon will not touch it again.||Gardé. L'addon n'y touchera plus.]]"; $("[data-kind='" + kind + "']").focus({ preventScroll: true }); });

  /* ---- the settings: one page at a time */
  const leaves = $$("[data-leaf]"), sheets = $$(".sheet");
  leaves.forEach((b, i) => b.addEventListener("click", () => { leaves.forEach(x => x.setAttribute("aria-pressed", String(x === b))); sheets.forEach((s, k) => s.classList.toggle("shown", k === i)); }));

  $("[data-accept]").addEventListener("click", () => $("[data-step]").classList.add("done"));
})();
