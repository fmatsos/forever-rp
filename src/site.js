(() => {
  const html = document.documentElement, root = document.body.dataset.root, fr = html.lang === "fr";
  const $ = (s, el = document) => el.querySelector(s), $$ = (s, el = document) => [...el.querySelectorAll(s)];
  const moving = () => html.dataset.motion === "on";
  const TAG = { enUS: "en", frFR: "fr", deDE: "de", esES: "es", ptBR: "pt-BR", ruRU: "ru", koKR: "ko", zhCN: "zh-Hans", zhTW: "zh-Hant" };
  const mine = fr ? "frFR" : "enUS", loaded = {};
  const get = name => loaded[name] ||= fetch(`${root}samples/${name}.json`).then(r => { if (!r.ok) throw r.status; return r.json(); }).catch(e => { delete loaded[name]; throw e; });
  const said = (data, line) => data.me + (/[\u4e00-\u9fff]/.test(data.me) ? "" : " ") + line;
  const press = (buttons, on) => buttons.forEach(b => b.setAttribute("aria-pressed", String(b === on)));

  // every animation can be stopped, and the choice sticks
  const sun = $("[data-motion-toggle]");
  sun.hidden = false;
  sun.setAttribute("aria-pressed", String(moving()));
  sun.addEventListener("click", () => {
    html.dataset.motion = moving() ? "off" : "on";
    sun.setAttribute("aria-pressed", String(moving()));
    try { localStorage.setItem("site-motion", html.dataset.motion); } catch (e) { /* private browsing */ }
  });

  // the land, the minimap, the action bar and the experience follow the scroll
  const parts = $$("[data-part]"), lands = $$("[data-land]"), size = matchMedia("(max-width: 700px)").matches ? 960 : 1920;
  const picture = name => `url(${root}assets/${name}-${size}.avif)`;
  const paint = name => { const l = lands.find(x => x.dataset.land === name); if (l && l.localName === "div" && !l.style.backgroundImage) l.style.backgroundImage = picture(name); };
  let now;
  const follow = () => {
    const middle = innerHeight / 2, end = html.scrollHeight - innerHeight;
    html.style.setProperty("--xp", end > 0 ? scrollY / end : 0);
    const part = parts.findLast(p => p.getBoundingClientRect().top <= middle) || parts[0], box = part.getBoundingClientRect();
    html.style.setProperty("--drift", Math.max(-1, Math.min(1, (middle - box.top) / box.height * 2 - 1)));
    if (part === now) return;
    now = part;
    const land = part.dataset.part;
    paint(land);
    paint(parts[parts.indexOf(part) + 1]?.dataset.part);
    lands.forEach(l => l.classList.toggle("on", l.dataset.land === land));
    $("[data-zone]").textContent = part.dataset.name;
    $("[data-map]").style.backgroundImage = `url(${root}assets/${land}-960.avif)`;
    $$(".actionbar a").forEach(a => a.hash === "#" + part.id ? a.setAttribute("aria-current", "true") : a.removeAttribute("aria-current"));
  };
  let asked = false;
  const ask = () => { if (!asked) { asked = true; requestAnimationFrame(() => { asked = false; follow(); }); } };
  addEventListener("scroll", ask, { passive: true });
  addEventListener("resize", ask);
  follow();
  const seen = new IntersectionObserver(all => all.forEach(e => { if (e.isIntersecting) { e.target.classList.add("seen"); seen.unobserve(e.target); } }), { rootMargin: "0px 0px -12% 0px" });
  $$(".enter").forEach(e => seen.observe(e));

  // the chat of the first screen goes on by itself
  const hero = $("[data-hero-chat]");
  setInterval(() => {
    if (!moving() || document.hidden || now !== parts[0]) return;
    const li = hero.firstElementChild;
    hero.append(li);
    li.classList.remove("new"); void li.offsetWidth; li.classList.add("new");
  }, 3200);

  // the gesture bar: what is read on hover is what the click says
  const play = $("[data-play]"), tones = $$("[data-tone]", play), select = $("[data-locale]"), log = $("[data-log]"), next = {};
  let tone = "noble", shown;
  const failed = () => { $("[data-tip-line]").textContent = fr ? "Les répliques n'ont pas pu être chargées." : "The lines could not be loaded."; };
  const line = (data, gesture) => {
    const key = [select.value, tone, gesture].join(), list = data.lines[tone][gesture];
    return [list[(next[key] || 0) % list.length], () => { next[key] = (next[key] || 0) + 1; }];
  };
  const show = async gesture => {
    shown = gesture;
    const data = await get(select.value);
    if (shown !== gesture) return;
    $("[data-tip]").lang = TAG[select.value];
    $("[data-tip-name]").textContent = data.gestures[gesture];
    $("[data-tip-line]").textContent = said(data, line(data, gesture)[0]);
  };
  $$("[data-gesture]").forEach(b => {
    const gesture = b.dataset.gesture, preview = () => show(gesture).catch(failed);
    b.addEventListener("pointerenter", preview);
    b.addEventListener("focus", preview);
    b.addEventListener("click", async () => {
      try {
        const data = await get(select.value), [text, used] = line(data, gesture), p = document.createElement("p");
        p.textContent = said(data, text); p.lang = TAG[select.value]; p.className = "new";
        log.append(p); used();
        while (log.children.length > 60) log.firstElementChild.remove();
        log.scrollTop = log.scrollHeight;
        await show(gesture);
      } catch (e) { failed(); }
    });
  });
  tones.forEach(b => b.addEventListener("click", () => { tone = b.dataset.tone; press(tones, b); if (shown) show(shown).catch(failed); }));
  select.addEventListener("change", async () => {
    try {
      const data = await get(select.value);
      $$("[data-gesture]").forEach(b => { const s = $(".sr-only", b); s.textContent = data.gestures[b.dataset.gesture]; s.lang = TAG[select.value]; });
      tones.forEach(b => { b.textContent = data.tones[b.dataset.tone]; b.lang = TAG[select.value]; });
      if (shown) await show(shown);
    } catch (e) { failed(); }
  });

  // the pages of the journal
  const pages = $("[data-pages]"), inks = $$("[data-page-tones] button"), turn = $("[data-turn]");
  let ink = "noble", leaf = 0;
  const write = async () => {
    const all = (await get(mine)).pages[ink];
    pages.replaceChildren(...["travel", "met", "death"].map(kind => { const p = document.createElement("p"); p.textContent = all[kind][leaf % all[kind].length]; return p; }));
  };
  turn.hidden = false;
  turn.addEventListener("click", () => { leaf++; write().catch(() => {}); });
  inks.forEach(b => b.addEventListener("click", () => { ink = b.dataset.tone; press(inks, b); write().catch(() => {}); }));

  // a thousand squares, a line each
  const grid = $("[data-grid]"), list = $("[data-grid-list]"), tip = $("[data-grid-tip]"), count = $("[data-count]"), roll = $("[data-reroll]");
  const columns = () => innerWidth <= 760 ? 40 : 100;
  let rolls = [], fresh = [];
  const draw = (box, lit, upTo = 1000, hot = -1) => {
    const canvas = $("canvas", box), c = canvas.getContext("2d"), n = columns(), rows = 1000 / n, k = Math.min(2, devicePixelRatio || 1);
    const w = canvas.width = canvas.clientWidth * k, h = canvas.height = canvas.clientHeight * k, a = w / n, b = h / rows;
    for (let i = 0; i < upTo; i++) {
      c.fillStyle = i === hot ? "#fff" : lit(i) ? "#e2ab2e" : "#3b342c";
      c.fillRect((i % n) * a + k / 2, Math.floor(i / n) * b + k / 2, a - k, b - k);
    }
  };
  const unlike = i => fresh.length ? fresh[i] : true;
  const number = n => n.toLocaleString(html.lang);
  const both = () => { draw(grid, unlike); draw(list, i => i < 30); };
  const start = async () => {
    try {
      rolls = await get(`roll-${mine}`);
      const before = new Set();
      fresh = rolls.map(t => !before.has(t) && !!before.add(t));
      roll.hidden = false;
    } catch (e) { both(); return; }
    if (!moving()) { both(); return; }
    draw(list, i => i < 30);
    const from = performance.now();
    const step = t => {
      const n = Math.max(0, Math.min(1000, Math.round((t - from) / 2.2)));
      draw(grid, unlike, n);
      count.textContent = number(fresh.slice(0, n).filter(Boolean).length);
      if (n < 1000) requestAnimationFrame(step);
    };
    requestAnimationFrame(step);
  };
  new IntersectionObserver((all, me) => { if (all.some(e => e.isIntersecting)) { me.disconnect(); start(); } }, { rootMargin: "0px 0px -20% 0px" }).observe(grid);
  addEventListener("resize", () => { if (rolls.length) both(); });
  grid.addEventListener("pointermove", e => {
    if (!rolls.length) return;
    const r = $("canvas", grid).getBoundingClientRect(), n = columns(), x = e.clientX - r.left, y = e.clientY - r.top;
    const i = Math.floor(y / r.height * 1000 / n) * n + Math.floor(x / r.width * n);
    if (!rolls[i]) return;
    draw(grid, unlike, 1000, i);
    tip.hidden = false;
    tip.innerHTML = "<b></b><span></span>";
    tip.firstChild.textContent = `${number(i + 1)} / ${number(1000)}`;
    tip.lastChild.textContent = "Borin " + rolls[i];
    tip.style.left = Math.max(0, Math.min(r.width - tip.offsetWidth, x - tip.offsetWidth / 2)) + "px";
    tip.style.top = y + 18 + "px";
  });
  grid.addEventListener("pointerleave", () => { tip.hidden = true; if (rolls.length) draw(grid, unlike); });
  roll.addEventListener("click", () => { const i = Math.floor(Math.random() * rolls.length); $("[data-one]").textContent = `${number(i + 1)} : Borin ${rolls[i]}`; draw(grid, unlike, 1000, i); });

  html.classList.add("ready");
})();
