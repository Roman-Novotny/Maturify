"use client";

import { useState, type CSSProperties } from "react";
import Link from "next/link";
import { BookOpen, Upload } from "lucide-react";
import { buttonClass, Card } from "@/components/ui";
import type { BookPeriod } from "@/content/books";
import { BOOK_STATUS } from "@/lib/books";
import { cn, pct } from "@/lib/utils";
import type { BookItem } from "./book-list";

const COLOR = { próza: "var(--secondary)", poezie: "var(--spine-poetry, var(--primary))", drama: "var(--subject-en)" };

/** Knihovna: přečtené hřbety svítí, z rozečtených kouká záložka v místě, kde jsi skončil. */
export function Shelf({ books, status, periods }: { books: BookItem[]; status: Record<string, number>; periods: { id: BookPeriod; label: string }[] }) {
  const [slug, setSlug] = useState<string | null>(null);
  const open = books.find((b) => b.slug === slug);
  return (
    <Card>
      <div className="grid gap-x-6 gap-y-5 sm:grid-cols-2">
        {periods.map((p) => (
          <div key={p.id}>
            <div className="flex h-44 items-end gap-1 px-1">
              {books.filter((b) => b.period === p.id).map((b) => {
                const st = status[b.slug];
                const seed = [...b.slug].reduce((a, c) => a + c.charCodeAt(0), 0);
                return (
                  <button key={b.slug} type="button" aria-pressed={slug === b.slug} aria-label={`${b.title}, ${BOOK_STATUS[st].toLowerCase()}`}
                    onClick={() => setSlug(slug === b.slug ? null : b.slug)}
                    className={cn("spine", st >= 2 && "spine-read", st === 3 && "spine-known", slug === b.slug && "spine-out")}
                    style={{ height: `${76 + (seed % 5) * 5}%`, "--c": COLOR[b.form] } as CSSProperties}>
                    {st === 1 && <i style={{ height: `${12 + b.pos * 80}%` }} aria-hidden />}
                    <span>{b.title}</span>
                  </button>
                );
              })}
            </div>
            <div className="h-2 rounded-sm bg-border" />
            <p className="mt-1.5 text-xs text-muted">{p.label}</p>
          </div>
        ))}
      </div>
      <div className="mt-4 flex min-h-16 flex-wrap items-center gap-3 border-t border-border pt-4" aria-live="polite">
        {open ? (
          <>
            <div className="min-w-40 flex-1">
              <p className="font-medium">{open.title}</p>
              <p className="text-sm text-muted">{open.author} · {BOOK_STATUS[status[open.slug]]}{open.pos > 0 && ` · ${pct(open.pos)}`}</p>
            </div>
            <Link href={`/books/${open.slug}/read`} className={buttonClass({ size: "sm" })}>
              {open.readable ? <BookOpen size={16} /> : <Upload size={16} />} {open.readable ? "Číst" : "Nahrát PDF"}
            </Link>
            <Link href={`/books/${open.slug}`} className={buttonClass({ size: "sm", variant: "secondary" })}>Rozbor</Link>
          </>
        ) : (
          <p className="text-sm text-muted">Klepni na hřbet. Barevné máš přečtené, šedé čekají a záložka ukazuje, kde jsi skončil.</p>
        )}
      </div>
    </Card>
  );
}
