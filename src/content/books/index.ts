// 20 děl k ústní maturitě: rozbory, kvízy a kartičky. Data generuje scripts/books/build.mjs
// z repa Knihy-maturita. Importuj jen ze serveru – do prohlížeče posílej jen to, co je potřeba.

import data from "./books.json";
import type { Pack } from "../types";

export type BookForm = "próza" | "poezie" | "drama";
export type BookPeriod = "p18" | "p19" | "sv20" | "cz20";

export type Book = {
  slug: string;
  title: string;
  originalTitle?: string;
  author: string;
  year: number | string;
  period: BookPeriod;
  form: BookForm;
  /** Volné dílo – celý text je v public/texts/<slug>.json. */
  hasText: boolean;
  /** Legální e-kniha zdarma (Městská knihovna v Praze). */
  reading: { pdf?: string; html?: string; page?: string; source: string; note: string } | null;
  basics: { literaryKind: string; literaryGenre: string; literaryPeriod: string; note?: string };
  authorInfo: { lifespan: string; bio: string[]; otherWorks: string[]; context?: string };
  theme: { summary: string; mainIdea: string };
  plot: string[];
  characters: { name: string; desc: string }[];
  composition: string;
  narrator: string;
  styleLanguage: string;
  excerpt: { quote: string; source: string; note?: string };
  context: { points: string[] };
  quiz: { question: string; options: string[]; correctIndex: number; explanation: string }[];
  flashcards: { term: string; definition: string }[];
  sources: { label: string; url: string }[];
};

export const BOOKS = data as Book[];

export const PERIODS: { id: BookPeriod; label: string; min: number }[] = [
  { id: "p18", label: "Světová a česká literatura do konce 18. století", min: 2 },
  { id: "p19", label: "Světová a česká literatura 19. století", min: 3 },
  { id: "sv20", label: "Světová literatura 20. a 21. století", min: 4 },
  { id: "cz20", label: "Česká literatura 20. a 21. století", min: 5 },
];

export function getBook(slug: string) {
  return BOOKS.find((b) => b.slug === slug);
}

/** Výtah z rozboru jako poznámka k tématu (prochází do vyhledávání AI tutora). */
function bookNote(b: Book) {
  return [
    `# ${b.title}`,
    `**Autor:** ${b.author} · **Rok:** ${b.year}`,
    `**Druh:** ${b.basics.literaryKind} · **Žánr:** ${b.basics.literaryGenre}`,
    `**Směr / období:** ${b.basics.literaryPeriod}`,
    `## Téma a hlavní myšlenka\n${b.theme.summary}\n\n${b.theme.mainIdea}`,
    `## Děj\n${b.plot.map((p) => `- ${p}`).join("\n")}`,
    `## Postavy\n${b.characters.map((c) => `- **${c.name}** – ${c.desc}`).join("\n")}`,
    `## Kompozice\n${b.composition}`,
    `## Vypravěč\n${b.narrator}`,
    `## Jazyk a styl\n${b.styleLanguage}`,
    `## Kontext\n${b.context.points.map((p) => `- ${p}`).join("\n")}`,
  ].join("\n\n");
}

/** Knížky jako balíček: otázky do testů a kartičky do Opakování. Názvy témat = názvy děl. */
export const bookPacks: Pack[] = [
  {
    id: "cj-knizky",
    subject: "cj",
    title: "Moje knížky – kvízy a kartičky",
    description: "Tvých 20 děl k ústní zkoušce: rozbor, otázky do testů a kartičky do Opakování. U děl, která už v předmětu máš, se jen doplní.",
    topics: BOOKS.map((b) => ({
      title: b.title,
      description: `Rozbor díla – ${PERIODS.find((p) => p.id === b.period)!.label}`,
      note: bookNote(b),
      questions: b.quiz.map((q) => ({
        kind: "choice" as const,
        prompt: q.question,
        options: q.options,
        correct: q.correctIndex,
        explain: q.explanation,
      })),
      cards: b.flashcards.map((c): [string, string] => [`${b.title}: ${c.term}`, c.definition]),
    })),
  },
];
