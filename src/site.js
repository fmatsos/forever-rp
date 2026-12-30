(() => {
  const html = document.documentElement, root = document.body.dataset.root;
  const $ = (s, el = document) => el.querySelector(s), $$ = (s, el = document) => [...el.querySelectorAll(s)];
  const FILMS = {{actors}};
  const TAG = { enUS: "en", frFR: "fr", deDE: "de", esES: "es", ptBR: "pt-BR", ruRU: "ru", koKR: "ko", zhCN: "zh-Hans", zhTW: "zh-Hant" }, HERE = "[[enUS||frFR]]";
  const wait = ms => new Promise(r => setTimeout(r, ms)), moves = () => html.classList.contains("motion");
  const keep = (key, on) => { try { localStorage.setItem(key, on ? "on" : "off"); } catch (e) { /* for this visit only */ } };
  const loaded = {}, get = name => loaded[name] ||= fetch(root + "samples/" + name + ".json").then(r => { if (!r.ok) throw r.status; return r.json(); }).catch(e => { delete loaded[name]; throw e; });
  const used = {}, next = (key, list) => list[(used[key] = (used[key] ?? -1) + 1) % list.length];

  /* ---- the two buttons */
  const sky = $("[data-night]"), pause = $("[data-motion]");
  const label = () => { sky.setAttribute("aria-pressed", String(html.classList.contains("night"))); pause.title = $("[data-motion-name]").textContent = moves() ? "[[Stop the animations||Arrêter les animations]]" : "[[Play the animations||Lancer les animations]]"; };
  sky.addEventListener("click", () => { keep("site-night", html.classList.toggle("night")); label(); });
  pause.addEventListener("click", () => { const on = html.classList.toggle("motion"); html.classList.toggle("still", !on); keep("site-animations", on); label(); if (on) requestAnimationFrame(tick); });
  label();

  /* ---- actors: the game's own emotes, filmed (tools/film); a film is only fetched once its place is on the screen */
  const films = {}, film = name => films[name] ||= (async () => { const i = new Image(); i.src = root + "assets/actors/" + name + ".webp"; await i.decode(); })().catch(e => { delete films[name]; throw e; });
  class Actor {
    constructor(el) { this.el = el; this.who = el.dataset.actor; this.stage = el.closest(".stage"); this.rest = $("img", el).src.match(/still-\w+-(\w+)/)[1]; if (this.rest === "wave") this.rest = "stand"; this.sprite = document.createElement("div"); this.sprite.className = "sprite"; this.turn = 0; }
    async play(what) { // a gesture ends in the pose of rest; a loop goes on
      const turn = ++this.turn, name = this.who + "-" + what, f = FILMS[name];
      try { await film(name); } catch (e) { return; }
      if (turn !== this.turn) return;
      if (!this.sprite.parentNode) { $("img", this.el).remove(); this.el.append(this.sprite); }
      Object.assign(this, { f, from: performance.now(), shown: -1 });
      const s = this.sprite.style;
      s.backgroundImage = "url(" + root + "assets/actors/" + name + ".webp)"; s.backgroundSize = "600% " + Math.ceil(f.n / 6) * 100 + "%";
      for (const k of ["x", "y", "w", "h"]) s.setProperty("--" + k, f[k]);
      this.show(moves() || f.loop ? 0 : Math.floor(f.n * .45));
      if (f.loop) return;
      await wait(f.ms);
      if (turn === this.turn) this.play(this.rest);
    }
    show(i) { if (i === this.shown) return; this.shown = i; const rows = Math.ceil(this.f.n / 6); this.sprite.style.backgroundPosition = i % 6 * 20 + "% " + (rows > 1 ? Math.floor(i / 6) / (rows - 1) * 100 : 0) + "%"; }
    tick(t) { if (!this.f || !this.stage.classList.contains("seen")) return; const k = Math.max(0, t - this.from) / this.f.ms; this.show(this.f.loop ? Math.floor(k % 1 * this.f.n) : Math.min(this.f.n - 1, Math.floor(k * this.f.n))); }
    say(text, lang) { // one bubble at a time in a place
      $$(".bubble", this.stage).forEach(b => b.remove());
      if (!text) return;
      const b = document.createElement("div"); b.className = "bubble"; b.lang = lang; b.textContent = text; this.el.style.setProperty("--tall", this.rest === "sit" ? 205 : this.who === "brenna" ? 425 : 340); this.el.append(b);
      setTimeout(() => b.remove(), 2600 + text.length * 60);
    }
  }
  const actors = $$(".actor").map(el => new Actor(el)), at = (stage, who) => actors.find(a => a.stage.dataset.stage === stage && a.who === who);
  function tick(t) { if (!moves()) return; actors.forEach(a => a.tick(t)); requestAnimationFrame(tick); }
  requestAnimationFrame(tick);
  const look = new IntersectionObserver(all => all.forEach(e => { e.target.classList.toggle("seen", e.isIntersecting); if (e.isIntersecting) actors.filter(a => a.stage === e.target && !a.turn).forEach(a => a.play(e.target.dataset.stage === "road" ? "wave" : a.rest)); }), { rootMargin: "120px" });
  $$(".stage").forEach(s => look.observe(s));

  /* ---- the chat window under a place: a line is written as the gesture begins */
  const write = (log, name, line, lang) => { const p = document.createElement("p"); p.lang = lang; p.textContent = name + (/[\u4e00-\u9fff]/.test(name) ? "" : " ") + line; log.append(p); while (log.children.length > 40) log.firstElementChild.remove(); log.scrollTop = log.scrollHeight; };
  const tied = line => line.replace(/ (?=[»:;!?])/g, "\u00a0").replace(/« /g, "«\u00a0"); // no line begins with a sign, in French
  const spoken = line => (line.match(/[«"“「„](.+)[»"”」“]/) || [])[1]?.trim();
  const emote = (actor, name, line, move, lang) => { line = tied(line); write($(".log", actor.stage.parentNode), name, line, lang); actor.say(spoken(line), lang); actor.play(move); };

  /* ---- you meet someone: one gesture, and Brenna answers. The emote the addon gives to the words, and what the game plays for it (its table Emotes) */
  const MOVES = { HAIL: "wave", WAVE: "wave", BYE: "wave", KISS: "wave", BOW: "bow", DRINK: "drink", VICTORY: "cheer", CHEER: "cheer", THANK: "talk", NOD: "nod", SALUTE: "salute", CLAP: "clap", PRAY: "kneel" };
  const move = (who, token) => FILMS[who + "-" + MOVES[token]] ? MOVES[token] : "talk";
  const borin = at("tavern", "borin"), brenna = at("tavern", "brenna"), select = $("[data-locale]"), tones = $$("[data-tone]");
  const press = (all, one) => all.forEach(b => b.setAttribute("aria-pressed", String(b === one)));
  const failed = log => write(log, "[[The lines could not be loaded.||Les répliques n'ont pas pu être chargées.]]", "", html.lang);
  let tone = "noble", scene = 0, last = "greet";
  const act = async gesture => {
    const mine = ++scene, code = select.value, lang = TAG[code], answer = gesture === "thanks" ? "toast" : gesture;
    last = gesture;
    let data;
    try { data = await get(code); } catch (e) { failed($("#meet .log")); return; }
    if (mine !== scene) return;
    const [line, token] = next(code + tone + gesture, data.lines[tone][gesture]), [back, reply] = next(code + "-" + answer, data.replies[answer]);
    film("brenna-" + move("brenna", reply)).catch(() => {});
    emote(borin, data.me, line, move("borin", token), lang);
    await wait(2200);
    if (mine === scene) emote(brenna, data.she, back, move("brenna", reply), lang);
  };
  $$("[data-gesture]").forEach(b => b.addEventListener("click", () => act(b.dataset.gesture)));
  tones.forEach(b => b.addEventListener("click", () => { tone = b.dataset.tone; press(tones, b); act(last); }));
  select.addEventListener("change", () => act(last));

  /* ---- nobody around */
  const solo = at("camp", "borin");
  $$("[data-solo]").forEach(b => b.addEventListener("click", async () => {
    try { const data = await get(HERE); emote(solo, data.me, next("solo" + b.dataset.solo, data.lines.noble[b.dataset.solo])[0], "sit", html.lang); } catch (e) { failed($("#alone .log")); }
  }));

  /* ---- the journal: a draft in pale ink until one keeps it */
  const ink = $("[data-ink]"), kinds = $$("[data-kind]"), kept = $("[data-kept]"), choice = $$("[data-toss], [data-keep]");
  let kind = "travel";
  used["page" + kind] = 0; // the first one is already on the page
  const draft = async () => { try { ink.textContent = tied(next("page" + kind, (await get(HERE)).pages.noble[kind])); } catch (e) { return; } ink.className = "draft"; kept.textContent = ""; choice.forEach(b => { b.hidden = false; }); };
  kinds.forEach(b => b.addEventListener("click", () => { kind = b.dataset.kind; press(kinds, b); draft(); }));
  $("[data-toss]").addEventListener("click", draft);
  $("[data-keep]").addEventListener("click", () => { ink.className = ""; choice.forEach(b => { b.hidden = true; }); kept.textContent = "[[Kept. The addon will not touch it again.||Gardé. L'addon n'y touchera plus.]]"; $("[data-kind='" + kind + "']").focus({ preventScroll: true }); });

  /* ---- the quest */
  $("[data-accept]").addEventListener("click", () => { $("[data-step]").classList.add("done"); at("quest", "captain").play("salute"); });

  /* ---- the tab of the part being read */
  const tabs = $$("nav a"), spy = new IntersectionObserver(all => all.forEach(e => { if (e.isIntersecting) tabs.forEach(a => a.hash === "#" + e.target.id ? a.setAttribute("aria-current", "true") : a.removeAttribute("aria-current")); }), { rootMargin: "-45% 0px -54%" });
  $$("main > section").forEach(s => spy.observe(s));
})();
