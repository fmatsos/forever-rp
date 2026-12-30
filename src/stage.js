/* The people of the places, drawn live over the pictures (WebGL 2): Stage(canvas, base) puts them in one place at a time. What it draws comes from
   assets/gl (tools/world/export.mjs): the vertices one sees, the bones as matrices in textures, who stands where, the light and the camera of each place. */
const STAGE = (() => {
  const shared = {}, once = (key, make) => shared[key] ||= make().catch(e => { delete shared[key]; throw e; });
  const json = url => once(url, async () => { const r = await fetch(url); if (!r.ok) throw r.status; return r.json(); });
  const bytes = url => once(url, async () => { const r = await fetch(url); if (!r.ok) throw r.status; return new Response(r.body.pipeThrough(new DecompressionStream("gzip"))).arrayBuffer(); });
  const picture = url => once(url, async () => { const i = new Image(); i.src = url; await i.decode(); return i; });
  const smooth = x => x * x * (3 - 2 * x);

  const HEAD = "#version 300 es\nprecision highp float;precision highp int;precision highp sampler2D;";
  const PEOPLE = [HEAD + `
layout(location=0) in vec3 p; layout(location=1) in vec3 n; layout(location=2) in vec2 u; layout(location=3) in vec4 w; layout(location=4) in uvec4 b;
uniform sampler2D A, B; uniform vec2 fa, fb; uniform float mixed, flatten_, ground; uniform vec3 low, size, at, sun_; uniform vec2 turn; uniform mat4 view; out vec3 P, N; out vec2 U;
vec4 row(sampler2D t, int k, vec2 f) { return mix(texelFetch(t, ivec2(k, int(f.x)), 0), texelFetch(t, ivec2(k, int(f.y)), 0), fract(f.x)); }
void main() {
  vec4 r0 = vec4(0), r1 = vec4(0), r2 = vec4(0);
  for (int i = 0; i < 4; i++) { if (w[i] == 0.) continue; int k = int(b[i]) * 3; vec4 a0 = row(A, k, fa), a1 = row(A, k + 1, fa), a2 = row(A, k + 2, fa);
    if (mixed < 1.) { a0 = mix(row(B, k, fb), a0, mixed); a1 = mix(row(B, k + 1, fb), a1, mixed); a2 = mix(row(B, k + 2, fb), a2, mixed); } r0 += w[i] * a0; r1 += w[i] * a1; r2 += w[i] * a2; }
  vec4 q = vec4(low + p * size, 1.); vec3 x = vec3(dot(r0, q), dot(r1, q), dot(r2, q)), m = vec3(dot(r0.xyz, n), dot(r1.xyz, n), dot(r2.xyz, n));
  P = vec3(x.x * turn.x - x.y * turn.y, x.x * turn.y + x.y * turn.x, x.z) + at; N = vec3(m.x * turn.x - m.y * turn.y, m.x * turn.y + m.y * turn.x, m.z); U = u / 8192.;
  if (flatten_ > 0.) { float h = P.z - at.z; P.xy -= sun_.xy / sun_.z * h; P.z = at.z + .03; }
  gl_Position = view * vec4(P, 1.); }`, HEAD + `
in vec3 P, N; in vec2 U; out vec4 o; uniform sampler2D skin; uniform float flatten_, cut, fogA, fogB; uniform vec3 sun, sunC, amb, back, fog; uniform vec3 lp[8], lc[8]; uniform float lr[8];
void main() { if (flatten_ > 0.) { o = vec4(1); return; } vec4 t = texture(skin, U); if (t.a < cut) discard; vec3 n = normalize(N); float k = max(0., dot(n, sun)) * .85 + .15;
  vec3 l = amb * (.75 + .25 * n.z) + sunC * k + back * max(0., dot(n, -sun)) * .6;
  for (int i = 0; i < 8; i++) { vec3 v = lp[i] - P; float q = length(v); l += lc[i] * pow(max(0., 1. - q / max(lr[i], .01)), 2.) * (.45 + .55 * max(0., dot(n, v / q))); }
  vec3 c = mix(t.rgb * l, fog, smoothstep(fogA, fogB, length(P))); float y = dot(c, vec3(.299, .587, .114)); o = vec4(clamp((mix(vec3(y), c, 1.12) - .5) * 1.07 + .5, 0., 1.), 1.); }`];
  // flat things: the ground (0), the shadows (1), their blur (2), a flame (3), its glow (4)
  const FLAT = [HEAD + "layout(location=0) in vec2 p;uniform vec4 box,uv;out vec2 U,V;void main(){V=p;U=uv.xy+p*uv.zw;gl_Position=vec4(box.x+p.x*box.z,box.y-p.y*box.w,0.,1.);}", HEAD + `
in vec2 U, V; out vec4 o; uniform sampler2D t; uniform int kind; uniform vec2 step_; uniform float k; uniform vec4 uv2;
void main() { if (kind == 0) { vec2 e = smoothstep(vec2(0), vec2(.04), V) * smoothstep(vec2(0), vec2(.04), 1. - V); o = vec4(texture(t, U).rgb, 1.) * e.x * e.y; }
  else if (kind == 1) { vec2 s = texture(t, vec2(U.x, 1. - U.y)).rg; float a = 1. - (1. - .5 * s.r) * (1. - .62 * s.g); o = vec4(vec3(.031, .02, .047) * a, a); }
  else if (kind == 2) { vec4 s = vec4(0); float z = 0.; for (int i = -6; i <= 6; i++) { float g = exp(-float(i * i) / 14.); s += g * texture(t, vec2(U.x, 1. - U.y) + step_ * float(i)); z += g; } o = s / z; }
  else if (kind == 3) { vec4 a = texture(t, U), b = texture(t, uv2.xy + V * uv2.zw); o = vec4(mix(a.rgb * a.a, b.rgb * b.a, k), 0.); }
  else { float d = max(0., 1. - length(V * 2. - 1.)); o = vec4(vec3(1., .5, .14) * d * d * k, 0.); } }`];

  return async (canvas, base) => {
    const gl = canvas.getContext("webgl2", { alpha: true, premultipliedAlpha: true, antialias: true, depth: true, powerPreference: "high-performance", failIfMajorPerformanceCaveat: !location.search.includes("mesure") });
    if (!gl) throw new Error("no WebGL 2");
    const card = gl.getExtension("WEBGL_debug_renderer_info"); // without a graphics card, the pictures are smoother than this
    if (card && /swiftshader|llvmpipe|basic render/i.test(gl.getParameter(card.UNMASKED_RENDERER_WEBGL)) && !location.search.includes("mesure")) throw new Error("no graphics card");
    const DATA = await json(base + "scenes.json");
    const program = ([v, f]) => { const p = gl.createProgram(); for (const [k, s] of [[gl.VERTEX_SHADER, v], [gl.FRAGMENT_SHADER, f]]) { const x = gl.createShader(k); gl.shaderSource(x, s); gl.compileShader(x); gl.attachShader(p, x); } gl.linkProgram(p); if (!gl.getProgramParameter(p, gl.LINK_STATUS)) throw new Error(gl.getProgramInfoLog(p) + [...gl.getAttachedShaders(p)].map(x => gl.getShaderInfoLog(x))); const at = {}; return { p, u: n => at[n] ??= gl.getUniformLocation(p, n) }; };
    const people = program(PEOPLE), flat = program(FLAT);
    const texture = (wrap, filter = gl.LINEAR) => { const t = gl.createTexture(); gl.bindTexture(gl.TEXTURE_2D, t); for (const [k, v] of [[gl.TEXTURE_WRAP_S, wrap], [gl.TEXTURE_WRAP_T, wrap], [gl.TEXTURE_MIN_FILTER, filter], [gl.TEXTURE_MAG_FILTER, filter]]) gl.texParameteri(gl.TEXTURE_2D, k, v); return t; };
    const mine = {}, own = (key, make) => mine[key] ||= make().catch(e => { delete mine[key]; throw e; });
    const image = (url, mip) => own(url, async () => { const i = await picture(url), t = texture(mip ? gl.REPEAT : gl.CLAMP_TO_EDGE); gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, i); if (mip) { gl.generateMipmap(gl.TEXTURE_2D); gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR_MIPMAP_LINEAR); } t.w = i.width; t.h = i.height; return t; });
    const body = who => own(who, async () => {
      const m = DATA.models[who], [b, skin, hair] = await Promise.all([bytes(base + who + ".gz"), image(base + who + "-1.webp", true), image(base + who + "-6.webp", true)]);
      const vao = gl.createVertexArray(); gl.bindVertexArray(vao); gl.bindBuffer(gl.ARRAY_BUFFER, gl.createBuffer()); gl.bufferData(gl.ARRAY_BUFFER, new Uint8Array(b, 0, m.nv * 24), gl.STATIC_DRAW);
      for (const [i, n, k, norm, off] of [[0, 3, gl.UNSIGNED_SHORT, true, 0], [1, 3, gl.BYTE, true, 8], [2, 2, gl.SHORT, false, 12], [3, 4, gl.UNSIGNED_BYTE, true, 16]]) { gl.enableVertexAttribArray(i); gl.vertexAttribPointer(i, n, k, norm, 24, off); }
      gl.enableVertexAttribArray(4); gl.vertexAttribIPointer(4, 4, gl.UNSIGNED_BYTE, 24, 20); gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER, gl.createBuffer()); gl.bufferData(gl.ELEMENT_ARRAY_BUFFER, new Uint8Array(b, m.nv * 24, (m.n1 + m.n6) * 2), gl.STATIC_DRAW); gl.bindVertexArray(null);
      return { ...m, vao, skin, hair };
    });
    const moves = (who, name) => own(DATA.models[who].kin + "-" + name, async () => { const kin = DATA.models[who].kin, m = DATA.kin[kin], b = await bytes(base + kin + "-" + name + ".gz"), t = texture(gl.CLAMP_TO_EDGE, gl.NEAREST); gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA16F, m.bones * 3, m.a[name].n + 1, 0, gl.RGBA, gl.HALF_FLOAT, new Uint16Array(b)); return { t, ...m.a[name] }; });
    const square = gl.createVertexArray(); gl.bindVertexArray(square); gl.bindBuffer(gl.ARRAY_BUFFER, gl.createBuffer()); gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([0, 0, 1, 0, 0, 1, 1, 1]), gl.STATIC_DRAW); gl.enableVertexAttribArray(0); gl.vertexAttribPointer(0, 2, gl.FLOAT, false, 0, 0); gl.bindVertexArray(null);
    const small = [0, 1].map(() => ({ t: texture(gl.CLAMP_TO_EDGE), f: gl.createFramebuffer() }));

    let place = null, actors = [], quality = 1;
    const enter = async name => { // everything is there before anybody shows
      const S = DATA.scenes[name], x0 = Math.min(...S.clips.map(c => c.box[0])), y0 = Math.min(...S.clips.map(c => c.box[1])), x1 = Math.max(...S.clips.map(c => c.box[0] + c.box[2])), y1 = Math.max(...S.clips.map(c => c.box[1] + c.box[3]));
      const next = { S, name, box: [x0, y0, x1 - x0, y1 - y0], grounds: [], fires: [], chats: [] }, cast = [];
      await Promise.all(S.clips.map(async c => {
        if (GROUNDS.has(c.name)) next.grounds.push([c.box, await image(base + c.name + ".webp")]);
        if (c.fires.length) next.fires.push(...c.fires); if (c.fires.length) next.flame = await image(base + "fire.webp");
        for (const w of c.who) { const a = { who: w.who, w, b: await body(w.who), m: {} }, kin = DATA.kin[DATA.models[w.who].kin].a; cast.push(a);
          if (w.segs) { a.len = 0; for (const g of w.segs) { g.from = a.len; a.len += g.len; a.m[g.a] = await moves(w.who, g.a); } continue; }
          const more = name => moves(w.who, name).then(m => { a.m[name] = m; }); // what one needs to be there, then what makes it less alike from one time to the next
          await Promise.all([w.base, ...w.intro || []].map(more)); a.base = w.base; a.queue = [...w.intro || []]; a.idle = Object.keys(kin).filter(n => n.replace(/\d$/, "") === w.base);
          [...a.idle, ...w.now || [], ...w.acts || []].filter(n => !a.m[n]).reduce((p, n) => p.then(() => more(n)).catch(() => {}), new Promise(r => setTimeout(r, 400))); }
        if (c.chat) next.chats.push(c.who.map(w => cast.find(a => a.w === w)));
      }));
      const f = norm(S.dir), r = norm([f[1], -f[0], 0]), u = [r[1] * f[2] - r[2] * f[1], r[2] * f[0] - r[0] * f[2], r[0] * f[1] - r[1] * f[0]], t = 1 / Math.tan(S.fov * Math.PI / 360), [x, y, w, h] = next.box, sx = w / 100, sy = h / 100, cx = (x + w / 2) / 50 - 1, cy = 1 - (y + h / 2) / 50, n = .2, F = 3000;
      const V = [r[0], u[0], -f[0], 0, r[1], u[1], -f[1], 0, r[2], u[2], -f[2], 0, 0, 0, 0, 1], M = [t * .5 / sx, 0, 0, 0, 0, t / sy, 0, 0, cx / sx, cy / sy, (F + n) / (n - F), -1, 0, 0, 2 * F * n / (n - F), 0];
      next.view = new Float32Array(16); for (let c = 0; c < 4; c++) for (let i = 0; i < 4; i++) for (let k = 0; k < 4; k++) next.view[c * 4 + i] += M[k * 4 + i] * V[c * 4 + k];
      Object.assign(canvas.style, { left: x + "%", top: y + "%", width: w + "%", height: h + "%" }); place = next; actors = cast; canvas.dataset.place = name;
    };
    const GROUNDS = new Set(["road-borin", "camp-borin", "town-talk", "quest-captain"]), norm = v => { const l = Math.hypot(...v); return v.map(x => x / l); };
    const rect = ([x, y, w, h]) => { const [X, Y, W, H] = place.box; return [(x - X) / W * 2 - 1, 1 - (y - Y) / H * 2, w / W * 2, h / H * 2]; };
    const paint = (kind, box, tex, uv = [0, 0, 1, 1]) => { gl.uniform1i(flat.u("kind"), kind); gl.uniform4fv(flat.u("box"), box); gl.uniform4fv(flat.u("uv"), uv); if (tex) gl.bindTexture(gl.TEXTURE_2D, tex); gl.drawArrays(gl.TRIANGLE_STRIP, 0, 4); };
    const frame = (m, s) => { const x = m.loop ? (s / m.dur % 1 + 1) % 1 * m.n : Math.min(m.n, Math.max(0, s / m.dur * m.n)); return [x, Math.min(m.n, Math.floor(x) + 1)]; };

    const any = list => list[Math.floor(Math.random() * list.length)];
    const begin = (a, name, t) => { const m = a.m[name]; a.old = a.cur && { m: a.cur.m, s: t - a.cur.from }; a.cur = { name, m, from: t, len: m.dur }; };
    const idle = a => { const l = a.idle.filter(n => a.m[n] && n.replace(/\d$/, "") === a.base); let r = Math.random() * l.reduce((s, n) => s + a.m[n].f, 0); return l.find(n => (r -= a.m[n].f) <= 0) || a.base; };
    const ask = (a, names, t) => { a.queue = names.filter(n => a.m[n]); if (a.queue.length) begin(a, a.queue.shift(), t); };
    // two who talk: one speaks, with a gesture or two, the other listens and sometimes answers; never the same gesture twice running
    const SPEAK = ["talk", "talk", "exclaim", "question", "point", "talk", "no", "flex", "shy"], HEAR = ["nod", "nod", "no", "laugh", "question", "clap", "drink"];
    const chat = (two, t) => { if (t < (two.next ??= t + .4)) return; const [s, h] = two.turn ? two : [two[1], two[0]], draw = (a, list) => any(list.filter(n => a.m[n] && n !== a.last)) || a.base;
      const said = [draw(s, SPEAK)]; s.last = said[0]; if (Math.random() < .45) said.push(s.last = draw(s, SPEAK)); ask(s, said, t); const long = said.reduce((x, n) => x + s.m[n].dur, 0);
      if (Math.random() < .6) { const n = h.last = draw(h, HEAR); two.answer = { h, n, at: t + long * (.45 + Math.random() * .4) }; } two.next = t + long + .3 + Math.random() * 1.8; if (Math.random() < .75) two.turn = !two.turn; };

    const pose = (a, t) => { // which movement, how far, blended with the one before; where, and turned which way
      const { w } = a, B = .28; let i, g, s, prev, e;
      if (!w.segs) { // what is asked for, one after the other, then one of the ways of standing or sitting, drawn as often as the game draws it
        if (!a.cur || t - a.cur.from >= a.cur.len) { let n = a.queue.shift(); while (n && !a.m[n]) n = a.queue.shift(); if (!n && w.now && t > (a.next ??= t + 9 + Math.random() * 9)) { n = w.now[Math.floor(Math.random() * w.now.length)]; a.next = t + 12 + Math.random() * 14; if (!a.m[n]) n = null; } begin(a, n || idle(a), t); }
        const c = a.cur, k = t - c.from, o = a.old; a.p = { m: c.m, f: frame(c.m, k), k: o ? smooth(Math.min(1, k / B)) : 1, o: o ? o.m : c.m, g: o ? frame(o.m, o.s + k) : [0, 0] }; a.at = w.at; a.yaw = w.yaw; return;
      }
      s = t % a.len; i = w.segs.findIndex(g => s < g.from + g.len); g = w.segs[i < 0 ? i = w.segs.length - 1 : i]; e = s - g.from; prev = w.segs[(i + w.segs.length - 1) % w.segs.length]; const m = a.m[g.a];
      a.p = { m, f: frame(m, e * g.rate), k: 1, o: m, g: [0, 0] }; if (w.segs.length > 1 && e < B && t > B) { const o = a.m[prev.a]; a.p.o = o; a.p.g = frame(o, (prev.len + e) * prev.rate); a.p.k = smooth(e / B); }
      const back = k => { for (let j = 0; ; j++) { const q = w.segs[(k - j + w.segs.length * 2) % w.segs.length]; if (q.path) return q; } }, q = back(i), F = (g.path ? e / g.len : 1) * 16, j = Math.min(15, Math.floor(F)), [A, C] = [q.path[j], q.path[j + 1]]; a.at = A.map((x, c) => x + (C[c] - x) * (F - j)); a.yaw = q.yaw;
      const nx = w.segs[(i + 1) % w.segs.length]; if (!g.path && nx.path) { const d = Math.atan2(Math.sin(nx.yaw - a.yaw), Math.cos(nx.yaw - a.yaw)); a.yaw += d * smooth(Math.min(1, Math.max(0, (e - g.len + .7) / .7))); }
    };
    const crowd = (flatten, sun) => { const U = people.u; gl.useProgram(people.p); gl.uniform1f(U("flatten_"), flatten); if (sun) gl.uniform3fv(U("sun_"), sun); gl.uniformMatrix4fv(U("view"), false, place.view);
      for (const a of actors) { gl.uniform3fv(U("low"), a.b.min); gl.uniform3fv(U("size"), a.b.size); gl.uniform3fv(U("at"), a.at); gl.uniform2f(U("turn"), Math.cos(a.yaw), Math.sin(a.yaw)); gl.uniform2fv(U("fa"), a.p.f); gl.uniform2fv(U("fb"), a.p.g); gl.uniform1f(U("mixed"), a.p.k);
        gl.activeTexture(gl.TEXTURE1); gl.bindTexture(gl.TEXTURE_2D, a.p.m.t); gl.activeTexture(gl.TEXTURE2); gl.bindTexture(gl.TEXTURE_2D, a.p.o.t); gl.activeTexture(gl.TEXTURE0); gl.bindVertexArray(a.b.vao);
        gl.bindTexture(gl.TEXTURE_2D, a.b.skin); gl.uniform1f(U("cut"), 0); gl.drawElements(gl.TRIANGLES, a.b.n1, gl.UNSIGNED_SHORT, 0); gl.bindTexture(gl.TEXTURE_2D, a.b.hair); gl.uniform1f(U("cut"), .45); gl.drawElements(gl.TRIANGLES, a.b.n6, gl.UNSIGNED_SHORT, a.b.n1 * 2); } };

    const draw = t => {
      if (!place || gl.isContextLost()) return;
      const r = canvas.offsetWidth, k = Math.min(devicePixelRatio || 1, 2) * quality, fit = Math.min(1, Math.sqrt(2.6e6 / Math.max(1, r * k * canvas.offsetHeight * k))), w = Math.max(2, Math.round(r * k * fit)), h = Math.max(2, Math.round(canvas.offsetHeight * k * fit));
      if (canvas.width !== w || canvas.height !== h) { canvas.width = w; canvas.height = h; } const S = place.S, U = people.u, qw = Math.ceil(w / 4), qh = Math.ceil(h / 4);
      if (small.w !== qw || small.h !== qh) { small.w = qw; small.h = qh; for (const s of small) { gl.bindTexture(gl.TEXTURE_2D, s.t); gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, qw, qh, 0, gl.RGBA, gl.UNSIGNED_BYTE, null); gl.bindFramebuffer(gl.FRAMEBUFFER, s.f); gl.framebufferTexture2D(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.TEXTURE_2D, s.t, 0); } }
      place.chats.forEach(c => { chat(c, t); if (c.answer && t > c.answer.at) { ask(c.answer.h, [c.answer.n], t); c.answer = null; } });
      actors.forEach(a => { if (a.home && a.base !== a.home && t > a.until && !a.queue.length) { a.base = a.home; ask(a, ["sitdown"], t); } pose(a, t); });
      gl.useProgram(people.p); gl.uniform1i(U("skin"), 0); gl.uniform1i(U("A"), 1); gl.uniform1i(U("B"), 2);
      gl.disable(gl.BLEND); gl.disable(gl.DEPTH_TEST); gl.disable(gl.CULL_FACE);
      if (actors.length) { // the shadows, small, then blurred: cast in red, under the feet in green
        gl.bindFramebuffer(gl.FRAMEBUFFER, small[0].f); gl.viewport(0, 0, qw, qh); gl.clearColor(0, 0, 0, 0); gl.clear(gl.COLOR_BUFFER_BIT); gl.colorMask(true, false, false, false); crowd(1, S.cast); gl.colorMask(false, true, false, false); crowd(1, [0, 0, 1]); gl.colorMask(true, true, true, true);
        gl.useProgram(flat.p); gl.bindVertexArray(square); const s = w / place.box[2] * 100 / 2560 / 4 * 2.2; for (const [i, d] of [[1, [s / qw, 0]], [0, [0, s / qh]]]) { gl.bindFramebuffer(gl.FRAMEBUFFER, small[i].f); gl.uniform2fv(flat.u("step_"), d); paint(2, [-1, 1, 2, 2], small[1 - i].t); }
      }
      gl.bindFramebuffer(gl.FRAMEBUFFER, null); gl.viewport(0, 0, w, h); gl.clearColor(0, 0, 0, 0); gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT);
      gl.useProgram(flat.p); gl.bindVertexArray(square); gl.enable(gl.BLEND); gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_ALPHA);
      for (const [box, tex] of place.grounds) paint(0, rect(box), tex); if (actors.length) paint(1, [-1, 1, 2, 2], small[0].t); gl.disable(gl.BLEND);
      gl.enable(gl.DEPTH_TEST); gl.useProgram(people.p); for (const n of ["sun", "sunC", "amb", "back", "fog"]) gl.uniform3fv(U(n), n === "sun" ? norm(S.sun) : S[n]); gl.uniform1f(U("fogA"), S.fogA); gl.uniform1f(U("fogB"), S.fogB);
      const L = i => S.lights[i] || [[0, 0, 0], [0, 0, 0], 0], eight = [0, 1, 2, 3, 4, 5, 6, 7]; gl.uniform3fv(U("lp"), eight.flatMap(i => L(i)[0])); gl.uniform3fv(U("lc"), eight.flatMap(i => L(i)[1])); gl.uniform1fv(U("lr"), eight.map(i => L(i)[2])); crowd(0); gl.disable(gl.DEPTH_TEST);
      if (place.fires.length) { gl.useProgram(flat.p); gl.bindVertexArray(square); gl.enable(gl.BLEND); gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_COLOR); const T = place.flame, cell = i => [i % 4 / 4, Math.floor(i / 4) / 4, .25, .25];
        for (const f of place.fires) { const e = (t * f.rate + f.at0) % 16, a = Math.floor(e), fh = f.h / 12.8, fw = f.h * T.w / T.h / 25.6; gl.uniform4fv(flat.u("uv2"), cell((a + 1) % 16)); gl.uniform1f(flat.u("k"), e - a); paint(3, rect([f.x - fw / 2, f.y - fh * .86, fw, fh]), T, cell(a));
          gl.uniform1f(flat.u("k"), .13 + .07 * Math.sin(t * 3.1 + f.at0) + .05 * Math.sin(t * 9.7 + f.at0)); const gx = f.glow / 25.6, gy = f.glow / 12.8; paint(4, rect([f.x - gx, f.y - fh * .3 - gy, gx * 2, gy * 2]), T); } gl.disable(gl.BLEND); }
      gl.bindVertexArray(null);
    };
    return { enter, draw, lost: () => gl.isContextLost(), get place() { return place?.name; }, set quality(q) { quality = q; }, get quality() { return quality; },
      play: async (who, name, t) => { const a = actors.find(a => a.who === who); if (!a) return; a.m[name] ||= await moves(who, name); ask(a, [name], t()); },
      // by the fire: one sits to rest, and gets up for the rest
      alone: (who, what, t) => { const a = actors.find(a => a.who === who); if (!a) return; a.home = "sit"; const up = a.base === "sit" || a.cur?.name === "sitdown" ? ["situp"] : [];
        const DO = { rest: up.length ? ["sit1"] : ["sitdown"], look: [...up, any(["stand1", "stand2"]), "point"], tend: [...up, "use", "kneeldown", "kneeling", "kneelup"], think: [...up, "question"], leave: [...up, "talk"], nod: [...up, "nod"], wave: [...up, "wave"] }[what];
        for (const n of ["stand", "stand1", "stand2", "stand3", "sit", "sit1"]) if (!a.idle.includes(n)) a.idle.push(n); a.base = what === "rest" ? "sit" : "stand"; ask(a, DO, t()); a.until = t() + DO.reduce((s, n) => s + (a.m[n]?.dur || 0), 0) + 9; } };
  };
})();
export default STAGE;
