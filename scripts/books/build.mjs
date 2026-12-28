// Převezme rozbory, kvízy, kartičky a volné texty z repa Knihy-maturita:
//   node scripts/books/build.mjs ../knihy-maturita
import { cpSync, readdirSync, writeFileSync } from "node:fs";
import { resolve } from "node:path";
import { pathToFileURL } from "node:url";

const root = resolve(process.argv[2] ?? "../knihy-maturita");
const load = (p) => import(pathToFileURL(`${root}/src/data/${p}`).href);
const { BOOKS } = await load("books/index.js");
const { READING } = await load("reading.js");

// Pořadí v BOOKS odpovídá oddílům školního seznamu: 2 / 7 / 5 / 6.
const period = (i) => (i < 2 ? "p18" : i < 9 ? "p19" : i < 14 ? "sv20" : "cz20");
const POETRY = ["co-buh-clovek", "kytice", "tyrolske-elegie", "kral-lavra"];
const DRAMA = ["lakomec", "revizor", "marysa", "r-u-r", "matka", "audience", "vysetrovani-ztraty-tridni-knihy"];

const texts = readdirSync(`${root}/src/data/texts`).filter((f) => f.endsWith(".json"));
for (const f of texts) cpSync(`${root}/src/data/texts/${f}`, `public/texts/${f}`);

const out = BOOKS.map(({ authorSlug: _a, ...b }, i) => ({
  ...b,
  period: period(i),
  form: POETRY.includes(b.slug) ? "poezie" : DRAMA.includes(b.slug) ? "drama" : "próza",
  hasText: texts.includes(`${b.slug}.json`),
  reading: READING[b.slug] ?? null,
}));
writeFileSync("src/content/books/books.json", JSON.stringify(out, null, 1) + "\n");
console.log(out.map((b) => `${b.period} ${b.form} ${b.hasText ? "T" : "-"} ${b.title} (${b.author}, ${b.year}) q${b.quiz.length} c${b.flashcards.length} | ${b.basics.literaryKind}`).join("\n"));
