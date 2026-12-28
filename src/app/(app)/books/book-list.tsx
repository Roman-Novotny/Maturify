"use client";

import { useState } from "react";
import Link from "next/link";
import { BookOpen, Check, Dices, Upload } from "lucide-react";
import { Badge, Button, buttonClass, Card, ProgressBar } from "@/components/ui";
import type { BookForm, BookPeriod } from "@/content/books";
import { pushBook } from "@/lib/book-store";
import { BOOK_STATUS, STATUS_COLORS } from "@/lib/books";
import { cn, pct } from "@/lib/utils";
import { Shelf } from "./shelf";

export type BookItem = {
  slug: string;
  title: string;
  author: string;
  year: number | string;
  period: BookPeriod;
  form: BookForm;
  readable: boolean;
  status: number;
  pos: number;
  section: string;
  readAt: string | null;
};

const FORMS: BookForm[] = ["próza", "poezie", "drama"];

export function BookList({ books, periods }: { books: BookItem[]; periods: { id: BookPeriod; label: string; min: number }[] }) {
  const [status, setStatus] = useState<Record<string, number>>(() => Object.fromEntries(books.map((b) => [b.slug, b.status])));
  const [filter, setFilter] = useState<number | null>(null);
  const [drawn, setDrawn] = useState<BookItem | null>(null);
  const [error, setError] = useState("");

  async function change(slug: string, next: number) {
    const before = status[slug];
    setStatus((s) => ({ ...s, [slug]: next }));
    setError("");
    const ok = await pushBook(slug, { status: next }).catch(() => false);
    if (!ok) {
      setStatus((s) => ({ ...s, [slug]: before }));
      setError("Stav se nepodařilo uložit. Zkontroluj připojení a zkus to znovu.");
    }
  }

  function draw() {
    // Losuje se z přečtených; dokud žádná není, ze všech. Stejná dvakrát po sobě ne.
    const read = books.filter((b) => status[b.slug] >= 2);
    const pool = (read.length > 1 ? read : books).filter((b) => b.slug !== drawn?.slug);
    setDrawn(pool[Math.floor(Math.random() * pool.length)]);
  }

  const read = books.filter((b) => status[b.slug] >= 2).length;
  const known = books.filter((b) => status[b.slug] === 3).length;
  const last = books.filter((b) => b.readAt && b.pos > 0 && b.pos < 1).sort((a, b) => b.readAt!.localeCompare(a.readAt!))[0];
  const checks = [
    ...periods.map((p) => ({ label: p.label, have: books.filter((b) => b.period === p.id).length, min: p.min })),
    ...FORMS.map((f) => ({ label: f, have: books.filter((b) => b.form === f).length, min: 2 })),
  ];

  return (
    <div className="space-y-6">
      <div className="grid gap-4 md:grid-cols-2">
        <Card>
          <div className="mb-2 flex items-baseline justify-between">
            <p className="font-medium">Přečteno {read} z {books.length}</p>
            <p className="text-sm text-muted">umím rozbor: {known}</p>
          </div>
          <ProgressBar value={read / books.length} color="var(--subject-cj)" />
          <details className="mt-3 text-sm">
            <summary className="cursor-pointer text-muted hover:text-text">Kontrola seznamu podle pravidel</summary>
            <ul className="mt-2 space-y-1">
              {checks.map((c) => (
                <li key={c.label} className="flex items-start gap-2">
                  <Check size={16} className={cn("mt-0.5 shrink-0", c.have >= c.min ? "text-success" : "text-danger")} />
                  <span className="flex-1 first-letter:uppercase">{c.label}</span>
                  <span className="whitespace-nowrap text-muted">{c.have} (min. {c.min})</span>
                </li>
              ))}
            </ul>
          </details>
        </Card>

        {last ? (
          <Card>
            <p className="text-sm text-muted">Kde jsi skončil</p>
            <p className="mt-1 font-medium">{last.title}</p>
            <p className="mb-3 truncate text-sm text-muted">{[last.section, pct(last.pos)].filter(Boolean).join(" · ")}</p>
            <Link href={`/books/${last.slug}/read`} className={buttonClass({ size: "sm" })}>
              <BookOpen size={16} /> Pokračovat
            </Link>
          </Card>
        ) : (
          <Card>
            <p className="font-medium">Začni číst</p>
            <p className="mt-1 text-sm text-muted">
              Tlačítko „Číst“ otevře knížku rovnou tady. U děl s „Nahrát PDF“ si jednou vybereš vlastní soubor.
            </p>
          </Card>
        )}
      </div>

      <Shelf books={books} status={status} periods={periods} />

      <Card className="flex flex-wrap items-center gap-3">
        <Button variant="secondary" size="sm" onClick={draw}>
          <Dices size={16} /> Vylosovat knížku
        </Button>
        <p className="min-w-0 flex-1 text-sm" aria-live="polite">
          {drawn ? (
            <>
              Zkus si nahlas rozebrat{" "}
              <Link href={`/books/${drawn.slug}`} className="font-medium text-primary hover:underline">
                {drawn.title}
              </Link>
              .
            </>
          ) : (
            <span className="text-muted">Jako u ústní zkoušky: vytáhneš si dílo a řekneš rozbor.</span>
          )}
        </p>
      </Card>

      <div className="flex flex-wrap gap-2" role="group" aria-label="Filtr podle stavu">
        {[null, 0, 1, 2, 3].map((f) => (
          <button
            key={String(f)}
            type="button"
            aria-pressed={filter === f}
            onClick={() => setFilter(f)}
            className={cn(
              "rounded-full border px-3 py-1.5 text-sm transition-colors",
              filter === f ? "border-primary bg-primary/15 text-text" : "border-border text-muted hover:text-text",
            )}
          >
            {f === null ? "Všechny" : BOOK_STATUS[f]}{" "}
            <span className="tabular-nums">{f === null ? books.length : books.filter((b) => status[b.slug] === f).length}</span>
          </button>
        ))}
      </div>
      {error && <p role="alert" className="text-sm text-danger">{error}</p>}

      {periods.map((p) => {
        const list = books.filter((b) => b.period === p.id && (filter === null || status[b.slug] === filter));
        if (!list.length) return null;
        return (
          <section key={p.id}>
            <h2 className="mb-3 font-semibold">{p.label}</h2>
            <div className="grid gap-4 md:grid-cols-2 xl:grid-cols-3">
              {list.map((b) => (
                <Card key={b.slug} className="flex flex-col">
                  <div className="flex items-start justify-between gap-3">
                    <div className="min-w-0">
                      <h3 className="font-semibold">
                        <Link href={`/books/${b.slug}`} className="hover:text-primary">{b.title}</Link>
                      </h3>
                      <p className="text-sm text-muted">{b.author} · {b.year}</p>
                    </div>
                    <Badge color="var(--subject-cj)">{b.form}</Badge>
                  </div>
                  <label className="mt-4 flex items-center gap-2 text-sm">
                    <span className="size-2 shrink-0 rounded-full" style={{ background: STATUS_COLORS[status[b.slug]] }} aria-hidden />
                    <span className="sr-only">Stav: {b.title}</span>
                    <select
                      value={status[b.slug]}
                      onChange={(e) => void change(b.slug, Number(e.target.value))}
                      className="h-9 flex-1 rounded-xl border border-border bg-panel-2 px-2 text-sm outline-none focus:border-primary"
                    >
                      {BOOK_STATUS.map((s, i) => (
                        <option key={s} value={i}>{s}</option>
                      ))}
                    </select>
                  </label>
                  <div className="mt-3 flex gap-2">
                    <Link href={`/books/${b.slug}/read`} className={cn(buttonClass({ size: "sm", variant: b.readable ? "primary" : "secondary" }), "flex-1")}>
                      {b.readable ? <BookOpen size={16} /> : <Upload size={16} />}
                      {!b.readable ? "Nahrát PDF" : b.pos > 0 ? pct(b.pos) : "Číst"}
                    </Link>
                    <Link href={`/books/${b.slug}`} className={cn(buttonClass({ size: "sm", variant: "secondary" }), "flex-1")}>
                      Rozbor
                    </Link>
                  </div>
                </Card>
              ))}
            </div>
          </section>
        );
      })}
      {filter !== null && !books.some((b) => status[b.slug] === filter) && (
        <p className="text-sm text-muted">V tomhle stavu teď žádnou knížku nemáš.</p>
      )}
    </div>
  );
}
