// Runs each test_*.lua against the addon loaded outside the game (addon.mjs).
// cd dev && npm install && node run.mjs [locale [test_x.lua]]   (npm test: every language)
import { readdirSync } from "node:fs";
import { spawn } from "node:child_process";
import { here, loadAddon } from "./addon.mjs";
import { checkTexts } from "./check_texts.mjs";

const locale = process.argv[2] || "frFR";
if (locale === "all") {
  const codes = await Promise.all("frFR enUS deDE esES esMX ptBR ruRU koKR zhCN zhTW".split(" ").map((l) =>
    new Promise((done) => spawn(process.execPath, [here + "run.mjs", l], { stdio: "inherit" }).on("close", done))));
  process.exit(codes.some((c) => c) ? 1 : 0);
}

let failed = 0;
if (locale === "frFR" && !process.argv[3]) {
  for (const problem of checkTexts()) {
    failed++;
    console.log("FAIL", problem);
  }
}
for (const test of readdirSync(here).filter((f) => /^test_.*\.lua$/.test(f) && (locale === "frFR" || /^test_(language|variety)\.lua$/.test(f)) && (!process.argv[3] || f === process.argv[3])).sort()) {
  try {
    loadAddon(locale).runFile(test);
    console.log(locale, "ok  ", test);
  } catch (e) {
    failed++;
    console.log(locale, "FAIL", test, e.message);
  }
}
process.exit(failed ? 1 : 0);
