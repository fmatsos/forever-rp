// Runs Forever RP's Lua files outside the game against a stubbed WoW API (stub.lua), then each test_*.lua.
// cd dev && npm install && node run.mjs [locale]   (npm test: every language)
// Widgets are strict: a method missing from the Forever client (widget_methods.lua)
// fails the test.
import fengari from "fengari";
import { readFileSync, readdirSync } from "node:fs";
import { spawn } from "node:child_process";

const { lua, lauxlib, lualib, to_luastring } = fengari;
const here = new URL(".", import.meta.url).pathname;
const addon = here + "../ForeverRP/";
const locale = process.argv[2] || "frFR";
if (locale === "all") {
  const codes = await Promise.all("frFR enUS deDE esES esMX ptBR ruRU koKR zhCN zhTW".split(" ").map((l) =>
    new Promise((done) => spawn(process.execPath, [here + "run.mjs", l], { stdio: "inherit" }).on("close", done))));
  process.exit(codes.some((c) => c) ? 1 : 0);
}
// The files this locale loads: "Pieces.lua [AllowLoadTextLocale frFR]".
const files = readFileSync(addon + "ForeverRP.toc", "utf8").split("\n").map((l) => l.trim().match(/^(\S+\.lua)(?: \[AllowLoadTextLocale (.*)\])?$/))
  .filter((m) => m && (!m[2] || m[2].split(/[, ]+/).includes(locale))).map((m) => m[1].replace("\\", "/"));

function runTest(test) {
  const L = lauxlib.luaL_newstate();
  lualib.luaL_openlibs(L);
  const run = (src, name) => {
    if (lauxlib.luaL_loadbuffer(L, to_luastring(src), null, to_luastring(name)) || lua.lua_pcall(L, 0, 0, 0)) {
      throw new Error(lua.lua_tojsstring(L, -1));
    }
  };
  run(`LOCALE = "${locale}"`, "locale");
  run(readFileSync(here + "widget_methods.lua", "utf8"), "widget_methods.lua");
  run(readFileSync(here + "stub.lua", "utf8"), "stub.lua");
  // The game passes (addon name, namespace) as the file's varargs: emulate it.
  for (const f of files) run(`return (function(...) ${readFileSync(addon + f, "utf8")}\nend)("ForeverRP", FRP_NS)`, f);
  run(readFileSync(here + test, "utf8"), test);
}

let failed = 0;
for (const test of readdirSync(here).filter((f) => /^test_.*\.lua$/.test(f) && (locale === "frFR" || f === "test_language.lua")).sort()) {
  try {
    runTest(test);
    console.log(locale, "ok  ", test);
  } catch (e) {
    failed++;
    console.log(locale, "FAIL", test, e.message);
  }
}
process.exit(failed ? 1 : 0);
