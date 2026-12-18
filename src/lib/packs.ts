// Čistá logika importu balíčků: co z balíčku ještě chybí v databázi uživatele.
// Import je opakovatelný – existující témata, otázky, kartičky a poznámky se nezdvojí.

import type { Pack, PackQuestion, PackTopic } from "@/content/types";

export const PACK_NOTE_PREFIX = "Balíček – ";

/** Porovnání textů bez ohledu na velikost písmen a bílé znaky. */
export const normKey = (s: string) => s.replace(/\s+/g, " ").trim().toLowerCase();

export type ExistingTopic = {
  id: string;
  title: string;
  questionPrompts: string[];
  cardFronts: string[];
  materialTitles: string[];
};

export type TopicPlan = {
  topic: PackTopic;
  /** id existujícího tématu, nebo null = téma se založí. */
  existingId: string | null;
  questions: PackQuestion[];
  cards: [string, string][];
  addNote: boolean;
};

export type PackPlan = {
  topics: TopicPlan[];
  newTopics: number;
  newQuestions: number;
  newCards: number;
  newNotes: number;
};

export function noteTitle(topicTitle: string) {
  return `${PACK_NOTE_PREFIX}${topicTitle}`.slice(0, 200);
}

/** Naplánuje import: ke každému tématu balíčku jen to, co uživatel ještě nemá. */
export function planPackImport(pack: Pack, existing: ExistingTopic[]): PackPlan {
  const byTitle = new Map(existing.map((t) => [normKey(t.title), t]));
  const topics = pack.topics.map((topic): TopicPlan => {
    const have = byTitle.get(normKey(topic.title));
    const prompts = new Set((have?.questionPrompts ?? []).map(normKey));
    const fronts = new Set((have?.cardFronts ?? []).map(normKey));
    const materials = new Set((have?.materialTitles ?? []).map(normKey));
    // Duplicity i uvnitř balíčku.
    const questions = (topic.questions ?? []).filter((q) => {
      const k = normKey(q.prompt);
      if (prompts.has(k)) return false;
      prompts.add(k);
      return true;
    });
    const cards = (topic.cards ?? []).filter(([front]) => {
      const k = normKey(front);
      if (fronts.has(k)) return false;
      fronts.add(k);
      return true;
    });
    return {
      topic,
      existingId: have?.id ?? null,
      questions,
      cards,
      addNote: Boolean(topic.note?.trim()) && !materials.has(normKey(noteTitle(topic.title))),
    };
  });
  return {
    topics,
    newTopics: topics.filter((t) => !t.existingId).length,
    newQuestions: topics.reduce((a, t) => a + t.questions.length, 0),
    newCards: topics.reduce((a, t) => a + t.cards.length, 0),
    newNotes: topics.filter((t) => t.addNote).length,
  };
}

/** Řádek do tabulky questions (bez topic_id) + text vzorové odpovědi. */
export function questionRow(q: PackQuestion) {
  const base = {
    prompt: q.prompt,
    kind: q.kind,
    difficulty: Math.min(5, Math.max(1, q.difficulty ?? 3)),
    source: "Maturify – balíček",
    options: null as string[] | null,
    correct_option: null as number | null,
    numeric_answer: null as number | null,
    tolerance: 0,
  };
  if (q.kind === "choice") {
    return { row: { ...base, options: q.options, correct_option: q.correct }, reference: q.explain ?? null };
  }
  if (q.kind === "numeric") {
    return { row: { ...base, numeric_answer: q.answer, tolerance: q.tolerance ?? 0 }, reference: q.explain ?? null };
  }
  return { row: base, reference: q.answer ?? null };
}

/** Kontrola balíčku (používá test): platné indexy, žádné prázdné texty. */
export function validatePack(pack: Pack): string[] {
  const errors: string[] = [];
  const titles = new Set<string>();
  for (const t of pack.topics) {
    const where = `${pack.id} / ${t.title}`;
    if (!t.title.trim() || t.title.length > 200) errors.push(`${where}: špatný název tématu`);
    if (titles.has(normKey(t.title))) errors.push(`${where}: duplicitní téma`);
    titles.add(normKey(t.title));
    for (const q of t.questions ?? []) {
      if (!q.prompt.trim()) errors.push(`${where}: prázdná otázka`);
      if (q.kind === "choice") {
        if (q.options.length < 2) errors.push(`${where}: „${q.prompt}“ má méně než 2 možnosti`);
        if (!(q.correct >= 0 && q.correct < q.options.length)) errors.push(`${where}: „${q.prompt}“ má špatný index správné možnosti`);
        if (new Set(q.options.map(normKey)).size !== q.options.length) errors.push(`${where}: „${q.prompt}“ má duplicitní možnosti`);
      }
      if (q.kind === "numeric" && !Number.isFinite(q.answer)) errors.push(`${where}: „${q.prompt}“ nemá číselný výsledek`);
    }
    for (const [front, back] of t.cards ?? []) {
      if (!front.trim() || !back.trim()) errors.push(`${where}: prázdná kartička`);
    }
  }
  return errors;
}
