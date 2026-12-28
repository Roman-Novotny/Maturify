import type { Metadata } from "next";
import Link from "next/link";
import { ChevronLeft } from "lucide-react";
import { PageHeader } from "@/components/ui";
import { BOOKS } from "@/content/books";
import { Timeline } from "./timeline";

export const metadata: Metadata = { title: "Časová osa literatury" };

/** Roky života autora; u dvojic (bratři Mrštíkové, Smoljak a Svěrák) by jeden pruh lhal. */
function life(author: string, lifespan: string): [number, number] | null {
  if (author.includes(" a ")) return null;
  const years = [...lifespan.matchAll(/\b(1[5-9]\d\d|20\d\d)\b/g)].map((m) => Number(m[1]));
  return years.length >= 2 ? [Math.min(...years), Math.max(...years)] : null;
}

export default function TimelinePage() {
  const items = BOOKS.map((b) => ({
    slug: b.slug,
    title: b.title,
    author: b.author,
    year: Number(b.year),
    form: b.form,
    period: b.basics.literaryPeriod,
    life: life(b.author, b.authorInfo.lifespan),
  })).sort((a, b) => a.year - b.year);
  return (
    <div className="animate-in">
      <Link href="/books" className="mb-4 inline-flex items-center gap-1 text-sm text-muted hover:text-text">
        <ChevronLeft size={16} /> Knížky
      </Link>
      <PageHeader title="Časová osa literatury" subtitle="Tvých 20 děl, jejich autoři a směry kolem nich. Hranice směrů jsou přibližné." />
      <Timeline items={items} />
    </div>
  );
}
