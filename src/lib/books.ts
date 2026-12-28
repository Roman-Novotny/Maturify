// Čistá logika knížek (sdílí server i prohlížeč).

export const BOOK_STATUS = ["Nečteno", "Čtu", "Přečteno", "Umím rozbor"] as const;
export const STATUS_COLORS = ["var(--muted)", "var(--warning)", "var(--secondary)", "var(--success)"] as const;

/** Číslo stránky (od 0) z uložené pozice 0–1. Pozice nezávisí na velikosti písma ani displeje. */
export function pageFromPos(pos: number, pages: number) {
  return Math.max(0, Math.min(pages - 1, Math.round(pos * (pages - 1))));
}

export function posFromPage(page: number, pages: number) {
  return pages > 1 ? Math.max(0, Math.min(1, page / (pages - 1))) : 0;
}

/** Rozdělí odstavec na úseky podle podtržených citátů (v pořadí, bez překryvů). */
export function splitMarks(text: string, quotes: string[]) {
  const spots = quotes
    .map((q) => ({ at: q ? text.indexOf(q) : -1, len: q.length }))
    .filter((s) => s.at >= 0)
    .sort((a, b) => a.at - b.at || b.len - a.len);
  const out: { text: string; marked: boolean }[] = [];
  let i = 0;
  for (const s of spots) {
    if (s.at < i) continue;
    if (s.at > i) out.push({ text: text.slice(i, s.at), marked: false });
    out.push({ text: text.slice(s.at, s.at + s.len), marked: true });
    i = s.at + s.len;
  }
  if (i < text.length) out.push({ text: text.slice(i), marked: false });
  return out;
}

const UP = "A-ZÁČĎÉĚÍŇÓŘŠŤÚŮÝŽ";
const LOW = "a-záčďéěíňóřšťúůýž";
const SPEAKER = new RegExp(
  `^([${UP}0-9][${UP}0-9 ,’'-]{1,40}?(?=[.:]|\\s\\(|\\s*$)|[${UP}][${LOW}]+(?: [${UP}]?[${LOW}]+)?(?=:))`,
);

/** Jméno mluvčího na začátku repliky (jen u dramat). */
export function speakerOf(text: string) {
  const name = text.match(SPEAKER)?.[1];
  if (!name) return null;
  return name.replace(/[^A-ZÁ-Ž]/g, "").length >= 2 || text[name.length] === ":" ? name : null;
}

/** Jedna stránka se počítá nejvýš 3 minuty – kdo odejde od mobilu, tomu čas neběží. */
const MAX_PAGE_MS = 3 * 60_000;

/** Stopky čtení: čas mezi otočením stránek, zaokrouhlený na celé minuty (zbytek se přenáší dál). */
export function createReadingClock(start: number) {
  let last = start;
  let ms = 0;
  const turn = (now: number) => {
    ms += Math.max(0, Math.min(MAX_PAGE_MS, now - last));
    last = now;
  };
  return {
    turn,
    resume: (now: number) => {
      last = now;
    },
    take: (now: number) => {
      turn(now);
      const minutes = Math.floor(ms / 60_000);
      ms -= minutes * 60_000;
      return minutes;
    },
    giveBack: (minutes: number) => {
      ms += minutes * 60_000;
    },
  };
}
