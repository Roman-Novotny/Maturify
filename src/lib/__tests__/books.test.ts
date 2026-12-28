import { existsSync, readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { BOOKS, PERIODS } from "@/content/books";
import { createReadingClock, pageFromPos, posFromPage, speakerOf, splitMarks } from "@/lib/books";

describe("knížky", () => {
  it("seznam má 20 různých děl a splňuje počty podle období a druhu", () => {
    expect(new Set(BOOKS.map((b) => b.slug)).size).toBe(20);
    for (const p of PERIODS) expect(BOOKS.filter((b) => b.period === p.id).length).toBeGreaterThanOrEqual(p.min);
    for (const f of ["próza", "poezie", "drama"]) expect(BOOKS.filter((b) => b.form === f).length).toBeGreaterThanOrEqual(2);
  });

  it("volná díla mají text a chráněná v repu nejsou", () => {
    for (const b of BOOKS) {
      const file = `public/texts/${b.slug}.json`;
      expect(existsSync(file)).toBe(b.hasText);
      if (b.hasText) expect(JSON.parse(readFileSync(file, "utf8")).sections.length).toBeGreaterThan(0);
    }
  });

  it("pozice přežije přepočet stránek", () => {
    for (const p of [0, 7, 99]) expect(pageFromPos(posFromPage(p, 100), 100)).toBe(p);
    expect(pageFromPos(1, 37)).toBe(36);
    expect(posFromPage(0, 1)).toBe(0);
  });

  it("podtržení rozdělí odstavec a nic neztratí", () => {
    const parts = splitMarks("Byl pozdní večer, první máj", ["první máj", "pozdní", "není tam"]);
    expect(parts.filter((p) => p.marked).map((p) => p.text)).toEqual(["pozdní", "první máj"]);
    expect(parts.map((p) => p.text).join("")).toBe("Byl pozdní večer, první máj");
  });

  it("pozná mluvčího v dramatu", () => {
    expect(speakerOf("LÍZAL. Dobré ráno.")).toBe("LÍZAL");
    expect(speakerOf("Dobré ráno vám přeju.")).toBeNull();
  });

  it("stopky čtení počítají listování, ne odložený mobil", () => {
    const min = 60_000;
    const c = createReadingClock(0);
    c.turn(1.5 * min);
    c.turn(61.5 * min); // hodina bez otočení = nejvýš 3 minuty
    expect(c.take(61.5 * min)).toBe(4);
    c.resume(100 * min);
    expect(c.take(100.5 * min)).toBe(1); // 0,5 zbylo z minula
    c.giveBack(1);
    expect(c.take(100.5 * min)).toBe(1);
  });
});
