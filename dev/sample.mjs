// Prints lines drawn by the generator in random situations, to be read by a human: node sample.mjs [count] [seed]
// Each line: tone, gesture, target, place, hour, then what the character would do.
import fengari from "fengari";
import { readFileSync } from "node:fs";

const { lua, lauxlib, lualib, to_luastring } = fengari;
const here = new URL(".", import.meta.url).pathname;
const addon = here + "../ForeverRP/";
const files = readFileSync(addon + "ForeverRP.toc", "utf8").split("\n")
  .map((l) => l.replace(/\s*\[.*\]\s*$/, "").trim()).filter((l) => l.endsWith(".lua"));
const L = lauxlib.luaL_newstate();
lualib.luaL_openlibs(L);
const run = (src, name) => {
  if (lauxlib.luaL_loadbuffer(L, to_luastring(src), null, to_luastring(name)) || lua.lua_pcall(L, 0, 0, 0)) {
    throw new Error(lua.lua_tojsstring(L, -1));
  }
};
run(readFileSync(here + "widget_methods.lua", "utf8"), "widget_methods.lua");
run(readFileSync(here + "stub.lua", "utf8"), "stub.lua");
for (const f of files) run(`return (function(...) ${readFileSync(addon + f, "utf8")}\nend)("ForeverRP", FRP_NS)`, f);
run(`COUNT, SEED = ${Number(process.argv[2]) || 40}, ${Number(process.argv[3]) || 1}`, "arguments");
run(readFileSync(here + "sample.lua", "utf8"), "sample.lua");
lua.lua_getglobal(L, to_luastring("OUTPUT"));
console.log(lua.lua_tojsstring(L, -1));
