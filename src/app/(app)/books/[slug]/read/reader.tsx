"use client";

import { useCallback, useEffect, useLayoutEffect, useRef, useState, type CSSProperties, type MouseEvent } from "react";
import { useRouter } from "next/navigation";
import { ArrowLeft, Bookmark, BookmarkCheck, ChevronLeft, ChevronRight, Highlighter, List, Settings2, Trash2, Upload, X } from "lucide-react";
import type { BookState } from "@/lib/database.types";
import { deleteOwnText, EMPTY_BOOK, loadOwnText, logReading, saveOwnText, useBookState, type BookText } from "@/lib/book-store";
import { createReadingClock, pageFromPos, posFromPage, speakerOf, splitMarks } from "@/lib/books";
import { cn } from "@/lib/utils";

const THEMES = {
  papir: { name: "Papír", bg: "#f6f1e7", fg: "#2a241c", mute: "#6f6556", accent: "#6c5ce7", mark: "rgba(255,196,0,.45)" },
  sepie: { name: "Sépie", bg: "#efe0c4", fg: "#3b2f20", mute: "#6e5c41", accent: "#8a4b14", mark: "rgba(255,160,50,.5)" },
  noc: { name: "Noc", bg: "#101218", fg: "#d9d6cf", mute: "#9aa1b2", accent: "#8b7cff", mark: "rgba(139,124,255,.42)" },
};
const FONTS = {
  serif: { name: "Patkové", css: "Georgia, 'Times New Roman', serif" },
  sans: { name: "Bezpatkové", css: "var(--font-inter), system-ui, sans-serif" },
};
type Settings = { size: number; theme: keyof typeof THEMES; font: keyof typeof FONTS };
const SETTINGS_KEY = "maturify-reader";
const DEFAULTS: Settings = { size: 19, theme: "papir", font: "serif" };

type Panel = "toc" | "marks" | "set" | null;
type BookInfo = { slug: string; title: string; author: string; hasText: boolean; ebook: string | null };

export function Reader({ userId, book, initial }: { userId: string; book: BookInfo; initial: BookState | null }) {
  const router = useRouter();
  const { slug } = book;
  const { state, update, flush, offline } = useBookState(userId, slug, initial ?? EMPTY_BOOK);
  const [settings, setSettings] = useState(DEFAULTS);
  const [data, setData] = useState<BookText | null>(null);
  const [error, setError] = useState("");
  const [busy, setBusy] = useState<number | null>(null);
  const [panel, setPanel] = useState<Panel>(null);
  const [selection, setSelection] = useState<{ p: string; text: string }[]>([]);
  const [box, setBox] = useState({ w: 0, h: 0 });
  const [pages, setPages] = useState(1);
  const viewRef = useRef<HTMLDivElement>(null);
  const colRef = useRef<HTMLDivElement>(null);
  const touchX = useRef<number | null>(null);

  // Čas čtení do statistik: počítá se jen, když je stránka vidět a listuje se.
  const clock = useRef<ReturnType<typeof createReadingClock> | null>(null);
  useEffect(() => {
    const c = (clock.current = createReadingClock(Date.now()));
    const send = () => {
      const minutes = c.take(Date.now());
      if (minutes) void logReading(book.title, minutes).then((ok) => ok || c.giveBack(minutes)).catch(() => c.giveBack(minutes));
    };
    const onVis = () => {
      if (document.visibilityState === "hidden") send();
      else c.resume(Date.now());
    };
    document.addEventListener("visibilitychange", onVis);
    return () => {
      document.removeEventListener("visibilitychange", onVis);
      send();
    };
  }, [book.title]);

  const available = book.hasText || Boolean(state.own_file);
  const page = pageFromPos(state.pos, pages);
  const th = THEMES[settings.theme];

  // Nastavení čtečky je pro každé zařízení zvlášť (jiný displej = jiné písmo).
  useEffect(() => {
    const t = setTimeout(() => {
      try {
        const s = JSON.parse(localStorage.getItem(SETTINGS_KEY) ?? "null") as Settings | null;
        if (s && s.theme in THEMES && s.font in FONTS && s.size >= 14 && s.size <= 30) setSettings(s);
      } catch {
        // Výchozí nastavení.
      }
    }, 0);
    return () => clearTimeout(t);
  }, []);
  function change(patch: Partial<Settings>) {
    const next = { ...settings, ...patch };
    setSettings(next);
    try {
      localStorage.setItem(SETTINGS_KEY, JSON.stringify(next));
    } catch {
      // Jen pro tuhle návštěvu.
    }
  }

  const load = useCallback(async () => {
    if (!available) return;
    try {
      let text: BookText;
      if (book.hasText) {
        const res = await fetch(`/texts/${slug}.json`);
        if (!res.ok) throw new Error("Knížku se nepodařilo načíst. Zkus to znovu.");
        text = (await res.json()) as BookText;
      } else text = await loadOwnText(userId, slug);
      setData(text);
      setError("");
    } catch (e) {
      setError(e instanceof Error ? e.message : "Knížku se nepodařilo načíst.");
    }
  }, [available, book.hasText, slug, userId]);
  useEffect(() => {
    if (data) return;
    const t = setTimeout(() => void load(), 0);
    return () => clearTimeout(t);
  }, [data, load]);

  // Velikost stránky a počet stránek.
  useEffect(() => {
    const el = viewRef.current;
    if (!el) return;
    const ro = new ResizeObserver(() => setBox({ w: el.clientWidth, h: el.clientHeight }));
    ro.observe(el);
    return () => ro.disconnect();
  }, []);
  const measure = useCallback(() => {
    const c = colRef.current;
    if (c && box.w) setPages(Math.max(1, Math.round(c.scrollWidth / box.w)));
  }, [box.w]);
  useLayoutEffect(() => {
    measure();
  }, [measure, data, settings, box.h]);
  useEffect(() => {
    void document.fonts?.ready.then(measure);
  }, [measure]);

  const pageOf = useCallback(
    (el: Element) => Math.floor((el.getBoundingClientRect().left - colRef.current!.getBoundingClientRect().left + 2) / box.w),
    [box.w],
  );
  const sectionAt = useCallback(
    (p: number) => {
      let name = "";
      colRef.current?.querySelectorAll<HTMLElement>("[data-s]").forEach((el) => {
        if (pageOf(el) <= p) name = data?.sections[Number(el.dataset.s)]?.title || name;
      });
      return name;
    },
    [data, pageOf],
  );

  const go = useCallback(
    (n: number) => {
      const p = Math.max(0, Math.min(pages - 1, n));
      setSelection([]);
      if (p === page) return;
      clock.current?.turn(Date.now());
      update({
        pos: posFromPage(p, pages),
        section: sectionAt(p),
        read_at: new Date().toISOString(),
        ...(state.status === 0 ? { status: 1 } : {}),
      });
    },
    [page, pages, sectionAt, state.status, update],
  );
  function jumpTo(selector: string) {
    const el = colRef.current?.querySelector(selector);
    if (el) go(pageOf(el));
    setPanel(null);
  }

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if ((e.target as HTMLElement).closest?.("input,textarea")) return;
      if (e.key === "ArrowRight" || e.key === "PageDown") go(page + 1);
      if (e.key === "ArrowLeft" || e.key === "PageUp") go(page - 1);
      if (e.key === "Escape") setPanel(null);
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [go, page]);

  const marked = state.bookmarks.find((b) => pageFromPos(b.pos, pages) === page);
  function toggleBookmark() {
    if (marked) return update({ bookmarks: state.bookmarks.filter((b) => b !== marked) });
    const first = [...(colRef.current?.querySelectorAll("[data-p]") ?? [])].find((el) => pageOf(el) >= page);
    const text = first && pageOf(first) === page ? (first.textContent ?? "").slice(0, 90) : "";
    const next = [...state.bookmarks, { pos: posFromPage(page, pages), section: sectionAt(page), text, at: Date.now() }];
    update({ bookmarks: next.sort((a, b) => a.pos - b.pos) });
  }

  /** Vybraný text rozdělený po odstavcích (výběr může jít přes několik replik). */
  function readSelection() {
    const s = window.getSelection();
    if (!s?.rangeCount || s.isCollapsed) return setSelection([]);
    const range = s.getRangeAt(0);
    const out: { p: string; text: string }[] = [];
    colRef.current?.querySelectorAll<HTMLElement>("[data-p]").forEach((el) => {
      if (!range.intersectsNode(el)) return;
      const r = document.createRange();
      r.selectNodeContents(el);
      if (el.contains(range.startContainer)) r.setStart(range.startContainer, range.startOffset);
      if (el.contains(range.endContainer)) r.setEnd(range.endContainer, range.endOffset);
      const text = r.toString().trim();
      if (text.length > 1) out.push({ p: el.dataset.p!, text });
    });
    setSelection(out.slice(0, 20));
  }
  function addMarks() {
    const at = Date.now();
    update({ marks: [...state.marks, ...selection.map((s, i) => ({ ...s, note: "", at: at + i }))] });
    window.getSelection()?.removeAllRanges();
    setSelection([]);
  }

  function onTap(e: MouseEvent) {
    if (!data || window.getSelection()?.toString()) return;
    if (panel) return setPanel(null);
    const r = viewRef.current!.getBoundingClientRect();
    const x = (e.clientX - r.left) / r.width;
    if (x < 0.3) go(page - 1);
    else if (x > 0.7) go(page + 1);
  }

  async function importPdf(file: File | undefined) {
    if (!file) return;
    setBusy(0);
    setError("");
    try {
      const { pdfToBook } = await import("@/lib/pdf-to-book");
      const text = (await pdfToBook(file, (f: number) => setBusy(f))) as BookText;
      await saveOwnText(userId, slug, text);
      setData(text);
      update({ own_file: file.name.slice(0, 200), pos: 0, section: "" });
    } catch (e) {
      console.error(e);
      setError(e instanceof Error && /^[A-ZÁ-Ž].*(PDF|Knížku)/.test(e.message) ? e.message : "PDF se nepodařilo převést. Zkus jiný soubor.");
    }
    setBusy(null);
  }
  async function removeOwn() {
    if (!confirm("Odstranit nahranou knížku? Záložky a podtržené citáty zůstanou.")) return;
    try {
      await deleteOwnText(userId, slug);
      update({ own_file: null });
      setData(null);
      setPanel(null);
    } catch (e) {
      setError(e instanceof Error ? e.message : "Knížku se nepodařilo smazat.");
    }
  }

  async function close() {
    await flush();
    router.push(`/books/${slug}`);
    router.refresh();
  }

  const icon = "grid size-10 shrink-0 place-items-center rounded-full hover:bg-black/10 disabled:opacity-30";
  const line = { borderColor: `${th.mute}55` };
  const mute = { color: th.mute };
  const padX = Math.max(22, (box.w - 640) / 2);

  return (
    <div className="fixed inset-0 z-50 flex flex-col pb-[env(safe-area-inset-bottom)] pt-[env(safe-area-inset-top)]" style={{ background: th.bg, color: th.fg }}>
      <header className="flex items-center gap-1 border-b px-2 py-1.5" style={line}>
        <button type="button" className={icon} onClick={() => void close()} aria-label="Zpět na rozbor"><ArrowLeft size={20} /></button>
        <div className="min-w-0 flex-1 px-1">
          <h1 className="truncate text-sm font-semibold">{book.title}</h1>
          <p className="truncate text-xs" style={mute}>{offline ? "Bez připojení – uložím později" : book.author}</p>
        </div>
        {data && (
          <>
            <button type="button" className={icon} onClick={toggleBookmark} aria-pressed={Boolean(marked)} aria-label={marked ? "Odebrat záložku" : "Založit stránku"} style={marked ? { color: th.accent } : undefined}>
              {marked ? <BookmarkCheck size={20} /> : <Bookmark size={20} />}
            </button>
            <button type="button" className={icon} onClick={() => setPanel(panel === "toc" ? null : "toc")} aria-expanded={panel === "toc"} aria-label="Obsah a záložky"><List size={20} /></button>
            <button type="button" className={icon} onClick={() => setPanel(panel === "marks" ? null : "marks")} aria-expanded={panel === "marks"} aria-label="Podtržené citáty"><Highlighter size={20} /></button>
          </>
        )}
        <button type="button" className={icon} onClick={() => setPanel(panel === "set" ? null : "set")} aria-expanded={panel === "set"} aria-label="Nastavení čtení"><Settings2 size={20} /></button>
      </header>

      <div
        ref={viewRef}
        className="relative min-h-0 flex-1 overflow-hidden"
        onClick={onTap}
        onMouseUp={readSelection}
        onTouchStart={(e) => { touchX.current = e.touches[0].clientX; }}
        onTouchEnd={(e) => {
          readSelection();
          const from = touchX.current;
          touchX.current = null;
          if (from === null || window.getSelection()?.toString()) return;
          const dx = e.changedTouches[0].clientX - from;
          if (Math.abs(dx) > 50) go(page + (dx < 0 ? 1 : -1));
        }}
      >
        {!available ? (
          <div className="grid h-full place-items-center overflow-auto p-6 text-center">
            <div className="max-w-sm space-y-4">
              <h2 className="text-lg font-semibold">Nahraj si svoje PDF</h2>
              <p className="text-sm leading-relaxed">
                Tohle dílo je chráněné autorským právem, takže text v aplikaci není. Vyber svoje PDF, převedu ho na knížku a uložím do tvého
                soukromého úložiště. Uvidíš ho jen ty, na mobilu i na počítači.
              </p>
              {busy === null ? (
                <label className="inline-flex cursor-pointer items-center gap-2 rounded-xl px-5 py-3 text-sm font-semibold text-white focus-within:outline-2 focus-within:outline-offset-2" style={{ background: th.accent }}>
                  <Upload size={16} /> Vybrat PDF
                  <input type="file" accept="application/pdf,.pdf" className="sr-only" onChange={(e) => void importPdf(e.target.files?.[0])} />
                </label>
              ) : (
                <p role="status" className="text-sm font-medium">{busy < 1 ? `Převádím… ${Math.round(busy * 100)} %` : "Ukládám…"}</p>
              )}
              {book.ebook && (
                <p className="text-sm">
                  <a href={book.ebook} target="_blank" rel="noreferrer noopener" className="underline">E-kniha zdarma v Městské knihovně v Praze</a>
                </p>
              )}
              {error && <p role="alert" className="text-sm font-medium text-red-600">{error}</p>}
            </div>
          </div>
        ) : !data ? (
          <div className="grid h-full place-items-center p-6 text-center text-sm">
            {error ? (
              <div className="space-y-3">
                <p role="alert">{error}</p>
                <button type="button" className="rounded-xl border px-4 py-2" style={line} onClick={() => void load()}>Zkusit znovu</button>
              </div>
            ) : (
              <p style={mute}>Načítám knížku…</p>
            )}
          </div>
        ) : (
          <div className="h-full py-6">
            <div
              ref={colRef}
              className="reader-cols h-full"
              style={{
                columnWidth: box.w || undefined,
                transform: `translateX(${-page * box.w}px)`,
                fontFamily: FONTS[settings.font].css,
                fontSize: settings.size,
                "--mark": th.mark,
              } as CSSProperties}
            >
              <div style={{ paddingInline: padX }}>
                <p className="reader-title">{book.title}</p>
                <p style={{ ...mute, marginBottom: "2em" }}>{book.author}</p>
                {data.sections.map((s, i) => (
                  <section key={i} data-s={i}>
                    {s.title && <h2>{s.title}</h2>}
                    {s.paras.map((t, j) => (
                      <Para key={j} id={`${i}-${j}`} text={t} drama={data.drama} quotes={state.marks.filter((m) => m.p === `${i}-${j}`).map((m) => m.text)} />
                    ))}
                  </section>
                ))}
                <p style={{ ...mute, fontSize: ".8em", marginTop: "3em" }}>{data.source}</p>
              </div>
            </div>
          </div>
        )}

        {data && page === pages - 1 && pages > 1 && state.status < 2 && (
          <button
            type="button"
            data-splash=""
            onClick={(e) => { e.stopPropagation(); update({ status: 2 }); }}
            className="absolute bottom-4 left-1/2 -translate-x-1/2 rounded-xl px-5 py-3 text-sm font-semibold whitespace-nowrap text-white shadow-lg"
            style={{ background: th.accent }}
          >
            Označit jako přečtené
          </button>
        )}
        {selection.length > 0 && (
          <button
            type="button"
            onMouseUp={(e) => e.stopPropagation()}
            onTouchEnd={(e) => e.stopPropagation()}
            onClick={(e) => { e.stopPropagation(); addMarks(); }}
            className="absolute bottom-4 left-1/2 z-10 flex -translate-x-1/2 items-center gap-2 rounded-xl px-5 py-3 text-sm font-semibold text-white shadow-lg"
            style={{ background: th.accent }}
          >
            <Highlighter size={16} /> Podtrhnout
          </button>
        )}
      </div>

      {data && (
        <footer className="flex items-center gap-2 border-t px-2 py-1.5" style={line}>
          <button type="button" className={icon} disabled={page === 0} onClick={() => go(page - 1)} aria-label="Předchozí strana"><ChevronLeft size={20} /></button>
          <div className="min-w-0 flex-1">
            <div className="h-1 overflow-hidden rounded-full" style={{ background: `${th.mute}33` }}>
              <div className="h-full rounded-full" style={{ width: `${posFromPage(page, pages) * 100}%`, background: th.accent }} />
            </div>
            <p className="mt-1 truncate text-center text-xs tabular-nums" style={mute}>
              Strana {page + 1} z {pages}{state.section && page > 0 ? ` · ${state.section}` : ""}
            </p>
          </div>
          <button type="button" className={icon} disabled={page >= pages - 1} onClick={() => go(page + 1)} aria-label="Další strana"><ChevronRight size={20} /></button>
        </footer>
      )}

      {panel && (
        <div role="dialog" aria-label="Panel čtečky" className="absolute inset-x-3 top-16 z-20 max-h-[70dvh] overflow-auto rounded-2xl border p-4 text-sm shadow-xl sm:left-auto sm:w-96" style={{ background: th.bg, ...line }}>
          <div className="mb-2 flex items-center justify-between">
            <h2 className="font-semibold">{panel === "toc" ? "Obsah a záložky" : panel === "marks" ? "Podtržené citáty" : "Nastavení čtení"}</h2>
            <button type="button" className={icon} onClick={() => setPanel(null)} aria-label="Zavřít"><X size={16} /></button>
          </div>

          {panel === "toc" && data && (
            <>
              <h3 className="mb-1 font-medium" style={mute}>Moje záložky</h3>
              {state.bookmarks.length === 0 && <p style={mute}>Stránku založíš ikonou záložky nahoře. Kde jsi skončil, se ukládá samo.</p>}
              {state.bookmarks.map((b) => (
                <div key={b.at} className="flex items-start gap-1">
                  <button type="button" className="min-w-0 flex-1 rounded-lg px-2 py-2 text-left hover:bg-black/10" onClick={() => { go(pageFromPos(b.pos, pages)); setPanel(null); }}>
                    <span className="font-medium">Strana {pageFromPos(b.pos, pages) + 1}</span>{b.section && ` · ${b.section}`}
                    {b.text && <span className="block truncate" style={mute}>{b.text}</span>}
                  </button>
                  <button type="button" className={icon} aria-label="Smazat záložku" onClick={() => update({ bookmarks: state.bookmarks.filter((x) => x !== b) })}><Trash2 size={16} /></button>
                </div>
              ))}
              <h3 className="mt-3 mb-1 font-medium" style={mute}>Obsah</h3>
              {data.sections.map((s, i) => s.title && (
                <button key={i} type="button" className="block w-full rounded-lg px-2 py-2 text-left hover:bg-black/10" onClick={() => jumpTo(`[data-s="${i}"]`)}>{s.title}</button>
              ))}
            </>
          )}

          {panel === "marks" && (state.marks.length === 0 ? (
            <p style={mute}>Označ v textu kus věty a klepni na „Podtrhnout“. Hodí se na citáty k ústní zkoušce.</p>
          ) : (
            <ul className="space-y-3">
              {state.marks.map((m) => (
                <li key={m.at} className="rounded-xl border p-3" style={line}>
                  <button type="button" className="text-left italic" onClick={() => jumpTo(`[data-p="${m.p}"]`)}>„{m.text.length > 160 ? `${m.text.slice(0, 160)}…` : m.text}“</button>
                  <div className="mt-2 flex items-start gap-1">
                    <textarea rows={2} value={m.note} placeholder="Poznámka" aria-label="Poznámka k citátu" maxLength={1000}
                      onChange={(e) => update({ marks: state.marks.map((x) => (x === m ? { ...x, note: e.target.value } : x)) })}
                      className="min-w-0 flex-1 rounded-lg border bg-transparent px-2 py-1" style={line} />
                    <button type="button" className={icon} aria-label="Smazat citát" onClick={() => update({ marks: state.marks.filter((x) => x !== m) })}><Trash2 size={16} /></button>
                  </div>
                </li>
              ))}
            </ul>
          ))}

          {panel === "set" && (
            <div className="space-y-4">
              <div className="flex items-center justify-between">
                <span>Velikost písma</span>
                <span className="flex items-center gap-2">
                  <button type="button" className="size-10 rounded-full border" style={line} aria-label="Menší písmo" disabled={settings.size <= 14} onClick={() => change({ size: settings.size - 1 })}>A−</button>
                  <span className="w-6 text-center tabular-nums">{settings.size}</span>
                  <button type="button" className="size-10 rounded-full border" style={line} aria-label="Větší písmo" disabled={settings.size >= 30} onClick={() => change({ size: settings.size + 1 })}>A+</button>
                </span>
              </div>
              <div className="grid grid-cols-3 gap-2" role="group" aria-label="Barvy">
                {(Object.keys(THEMES) as Settings["theme"][]).map((k) => (
                  <button key={k} type="button" aria-pressed={settings.theme === k} onClick={() => change({ theme: k })} className={cn("rounded-xl py-3", settings.theme === k ? "border-2" : "border")}
                    style={{ background: THEMES[k].bg, color: THEMES[k].fg, borderColor: settings.theme === k ? th.accent : `${THEMES[k].mute}88` }}>{THEMES[k].name}</button>
                ))}
              </div>
              <div className="grid grid-cols-2 gap-2" role="group" aria-label="Písmo">
                {(Object.keys(FONTS) as Settings["font"][]).map((k) => (
                  <button key={k} type="button" aria-pressed={settings.font === k} onClick={() => change({ font: k })} className={cn("rounded-xl py-3", settings.font === k ? "border-2" : "border")}
                    style={{ fontFamily: FONTS[k].css, borderColor: settings.font === k ? th.accent : `${th.mute}88` }}>{FONTS[k].name}</button>
                ))}
              </div>
              {state.own_file && (
                <button type="button" className="flex w-full items-center justify-center gap-2 rounded-xl border py-2" style={line} onClick={() => void removeOwn()}>
                  <Trash2 size={16} /> Odstranit nahrané PDF
                </button>
              )}
            </div>
          )}
        </div>
      )}
    </div>
  );
}

function Para({ id, text, quotes, drama }: { id: string; text: string; quotes: string[]; drama?: boolean }) {
  if (text.startsWith("## ")) return <h3 data-p={id}>{text.slice(3)}</h3>;
  if (text === "*") return <p style={{ textAlign: "center" }}>*</p>;
  if (quotes.length)
    return <p data-p={id}>{splitMarks(text, quotes).map((s, i) => (s.marked ? <mark key={i}>{s.text}</mark> : s.text))}</p>;
  const speaker = drama ? speakerOf(text) : null;
  if (speaker) return <p data-p={id}><b>{speaker}</b>{text.slice(speaker.length)}</p>;
  return <p data-p={id}>{text}</p>;
}
