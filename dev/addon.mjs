// Loads Forever RP's Lua files outside the game, against a stubbed WoW API (stub.lua), as a client of that locale would.
// Widgets are strict: a method missing from the Forever client (widget_methods.lua) fails the run.
import fengari from "fengari";
import { readFileSync } from "node:fs";

const { lua, lauxlib, lualib, to_luastring } = fengari;
export const here = new URL(".", import.meta.url).pathname;
const addon = here + "../ForeverRP/";

export function loadAddon(locale) {
  const L = lauxlib.luaL_newstate();
  lualib.luaL_openlibs(L);
  const run = (src, name) => {
    if (lauxlib.luaL_loadbuffer(L, to_luastring(src), null, to_luastring(name)) || lua.lua_pcall(L, 0, 0, 0)) {
      throw new Error(lua.lua_tojsstring(L, -1));
    }
  };
  const runFile = (name) => run(readFileSync(here + name, "utf8"), name);
  run(`LOCALE = "${locale}"`, "locale");
  runFile("widget_methods.lua");
  runFile("stub.lua");
  // The files this locale loads: "Languages\\frFR\\Pieces.lua [AllowLoadTextLocale frFR]".
  for (const line of readFileSync(addon + "ForeverRP.toc", "utf8").split("\n")) {
    const [, path, locales] = line.trim().match(/^(\S+\.lua)(?: \[AllowLoadTextLocale (.*)\])?$/) || [];
    if (!path || (locales && !locales.split(/[, ]+/).includes(locale))) continue;
    const file = path.replaceAll("\\", "/");
    // The game passes (addon name, namespace) as the file's varargs: emulate it.
    run(`return (function(...) ${readFileSync(addon + file, "utf8")}\nend)("ForeverRP", FRP_NS)`, file);
  }
  const global = (name) => {
    lua.lua_getglobal(L, to_luastring(name));
    return lua.lua_tojsstring(L, -1);
  };
  return { run, runFile, global };
}
