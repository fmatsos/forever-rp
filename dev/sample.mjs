// Prints lines drawn by the generator in random situations, to be read by a human: node sample.mjs [count] [seed] [gesture,gesture...] [Race] [locale] ("" keeps the default)
// Each line: one's race, tone, gesture, target, place, hour, then what the character would do.
import fengari from "fengari";
import { readFileSync } from "node:fs";

const { lua, lauxlib, lualib, to_luastring } = fengari;
const here = new URL(".", import.meta.url).pathname;
const addon = here + "../ForeverRP/";
const locale = process.argv[6] || "frFR";
// The files this locale loads: "Pieces.lua [AllowLoadTextLocale frFR]".
const files = readFileSync(addon + "ForeverRP.toc", "utf8").split("\n").map((l) => l.trim().match(/^(\S+\.lua)(?: \[AllowLoadTextLocale (.*)\])?$/))
  .filter((m) => m && (!m[2] || m[2].split(/[, ]+/).includes(locale))).map((m) => m[1].replace("\\", "/"));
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
for (const f of files) run(`return (function(...) ${readFileSync(addon + f, "utf8")}\nend)("ForeverRP", FRP_NS)`, f);
run(`COUNT, SEED = ${Number(process.argv[2]) || 40}, ${Number(process.argv[3]) || 1}
ONLY = "${(process.argv[4] || "greet,present,npc,friend,toast,battle,victory,thanks,farewell").replace(/[^a-z,]/g, "")}"
RACE = "${(process.argv[5] || "").replace(/[^A-Za-z]/g, "")}"`, "arguments");
run(readFileSync(here + "sample.lua", "utf8"), "sample.lua");
lua.lua_getglobal(L, to_luastring("OUTPUT"));
console.log(lua.lua_tojsstring(L, -1));
