// No text in the code: what a player reads is in the language packs (ForeverRP/Languages/<locale>/). Fails on a string that
// looks like one in any other file, on a pack that misses a file or is not loaded, on a word that insults people (respect.json), and on an image or a font named but not there. Run by run.mjs; alone: node check_texts.mjs
import { existsSync, readdirSync, readFileSync } from "node:fs";
import { here } from "./addon.mjs";

const addon = here + "../ForeverRP/";
const FILES = ["Interface.lua", "Legend.lua", "Deeds.lua", "Journal.lua", "Places.lua", "Pieces.lua", "PiecesSituation.lua", "PiecesFeasts.lua", "PiecesMore.lua", "Feasts.lua", "Moments.lua", "Turns.lua", "Chapters.lua", "Threads.lua", "Ways.lua", "Traits.lua", "Solo.lua", "Regulars.lua", "Deaths.lua", "Books.lua", "GearTexts.lua", "Frames.lua", "EmoteTexts.lua", "People.lua", "Spots.lua"];
const SHARED = { esMX: ["EmoteTexts.lua", "SpotNames.lua"] }; // the rest comes from esES
// Not read by the player: the technical log, and the names of the game's own things.
const TECHNICAL = /FRP\.log(Error)?\(/;

// The strings of a line, without its comment.
function strings(line) {
  const out = [];
  for (const [token, text] of line.matchAll(/"((?:[^"\\]|\\.)*)"|--.*$/g)) if (!token.startsWith("--")) out.push(text);
  return out;
}

export function checkTexts() {
  const problems = [];
  for (const file of readdirSync(addon).filter((f) => f.endsWith(".lua"))) {
    readFileSync(addon + file, "utf8").split("\n").forEach((line, i) => {
      if (TECHNICAL.test(line)) return;
      for (const text of strings(line)) {
        const foreign = /[^\x00-\x7F]/.test(text) && /\p{L}/u.test(text.replace(/[\x00-\x7F]/g, ""));
        const sentence = /[a-z]{2,}[,.!?]? [a-z]{2,}/.test(text);
        const label = /(SetText|AddLine|print)\("[^"]*[A-Za-z]{2}/.test(line) && !/^\|cff/.test(text) && /[A-Za-z]{2}/.test(text);
        if (foreign || sentence || label) problems.push(`${file}:${i + 1}: text in the code: "${text}"`);
      }
    });
  }
  const toc = readFileSync(addon + "ForeverRP.toc", "utf8");
  for (const file of readdirSync(addon).filter((f) => /\.(lua|toc)$/.test(f))) {
    for (const [, image] of readFileSync(addon + file, "utf8").matchAll(/AddOns\\+ForeverRP\\+Media\\+([\w.]+)/g)) {
      if (!existsSync(`${addon}Media/${image}`)) problems.push(`${file}: no image ${image}`);
    }
    for (const [, font] of readFileSync(addon + file, "utf8").matchAll(/"([\w-]+\.otf)"/g)) {
      if (!existsSync(`${addon}Media/Fonts/${font}`)) problems.push(`${file}: no font ${font}`);
    }
  }
  for (const locale of readdirSync(addon + "Languages")) {
    for (const file of SHARED[locale] || FILES) if (!existsSync(`${addon}Languages/${locale}/${file}`)) problems.push(`${locale}: no ${file}`);
    for (const file of readdirSync(addon + "Languages/" + locale)) if (!toc.includes(`Languages\\${locale}\\${file}`)) problems.push(`${locale}/${file} is not in the .toc`);
  }
  // respect.json: { locale: [patterns] }, words that never stand in a pack (LANGUAGES.md, "Respect"). The names of the client and the comments are not ours.
  const respect = JSON.parse(readFileSync(here + "respect.json", "utf8"));
  for (const locale of readdirSync(addon + "Languages")) {
    const words = new RegExp(respect[locale === "esMX" ? "esES" : locale].join("|"), "iu");
    for (const file of readdirSync(addon + "Languages/" + locale).filter((f) => f !== "EmoteTexts.lua")) {
      readFileSync(`${addon}Languages/${locale}/${file}`, "utf8").split("\n").forEach((line, i) => {
        for (const text of strings(line.replace(/\b(name|region) = "[^"]*"/g, ""))) {
          const found = text.match(words);
          if (found) problems.push(`${locale}/${file}:${i + 1}: insults people: "${found[0]}" in "${text}"`);
        }
      });
    }
  }
  return problems;
}

if (process.argv[1]?.endsWith("check_texts.mjs")) {
  const problems = checkTexts();
  console.log(problems.join("\n") || "no text in the code");
  process.exit(problems.length ? 1 : 0);
}
