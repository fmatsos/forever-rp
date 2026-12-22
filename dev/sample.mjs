// Prints lines drawn by the generator in random situations, to be read by a human: node sample.mjs [count] [seed] [gesture,gesture...] [Race] [locale] ("" keeps the default)
// Each line: one's race, tone, gesture, target, place, hour, then what the character would do.
import { loadAddon } from "./addon.mjs";

const [count, seed, gestures, race, locale] = process.argv.slice(2);
const { run, runFile, global } = loadAddon(locale || "frFR");
run(`COUNT, SEED = ${Number(count) || 40}, ${Number(seed) || 1}
ONLY = "${(gestures || "greet,present,npc,friend,toast,battle,victory,thanks,farewell").replace(/[^a-z,]/g, "")}"
RACE = "${(race || "").replace(/[^A-Za-z]/g, "")}"`, "arguments");
runFile("sample.lua");
console.log(global("OUTPUT"));
