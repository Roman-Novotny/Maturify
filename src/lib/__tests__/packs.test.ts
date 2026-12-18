import { describe, expect, it } from "vitest";
import { PACKS } from "@/content";
import type { Pack } from "@/content/types";
import { autoGrade } from "@/lib/grading";
import { noteTitle, planPackImport, questionRow, validatePack } from "@/lib/packs";

const sample: Pack = {
  id: "t",
  subject: "ma",
  title: "Test",
  description: "",
  topics: [
    {
      title: "Lineární rovnice",
      note: "# Výklad",
      questions: [
        { kind: "numeric", prompt: "2x = 4", answer: 2 },
        { kind: "choice", prompt: "1 + 1", options: ["1", "2"], correct: 1 },
      ],
      cards: [["a", "b"], ["c", "d"]],
    },
    { title: "Nové téma", questions: [{ kind: "oral", prompt: "Pověz", answer: "Vzor" }] },
  ],
};

describe("balíčky obsahu", () => {
  it("všechny balíčky jsou platné a mají unikátní id", () => {
    expect(new Set(PACKS.map((p) => p.id)).size).toBe(PACKS.length);
    for (const pack of PACKS) expect(validatePack(pack)).toEqual([]);
  });

  it("číselné odpovědi v balíčcích projdou automatickým hodnocením", () => {
    for (const pack of PACKS)
      for (const t of pack.topics)
        for (const q of t.questions ?? []) {
          if (q.kind !== "numeric") continue;
          const { row } = questionRow(q);
          expect(autoGrade(row, String(q.answer).replace(".", ","))).toBe(1);
        }
  });

  it("do prázdné databáze naplánuje všechno", () => {
    const plan = planPackImport(sample, []);
    expect(plan).toMatchObject({ newTopics: 2, newQuestions: 3, newCards: 2, newNotes: 1 });
  });

  it("opakovaný import nic nezdvojí (velikost písmen a mezery nevadí)", () => {
    const plan = planPackImport(sample, [
      {
        id: "x",
        title: " lineární  rovnice ",
        questionPrompts: ["2x  = 4"],
        cardFronts: ["A"],
        materialTitles: [noteTitle("Lineární rovnice")],
      },
    ]);
    expect(plan.topics[0].existingId).toBe("x");
    expect(plan.topics[0].questions.map((q) => q.prompt)).toEqual(["1 + 1"]);
    expect(plan.topics[0].cards).toEqual([["c", "d"]]);
    expect(plan.topics[0].addNote).toBe(false);
    expect(plan.newTopics).toBe(1);
  });

  it("odhalí chybný index správné možnosti", () => {
    const bad: Pack = { ...sample, topics: [{ title: "X", questions: [{ kind: "choice", prompt: "?", options: ["a", "b"], correct: 2 }] }] };
    expect(validatePack(bad).length).toBe(1);
  });
});
