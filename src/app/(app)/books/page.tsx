import type { Metadata } from "next";
import Link from "next/link";
import { History, Package } from "lucide-react";
import { buttonClass, PageHeader } from "@/components/ui";
import { BOOKS, PERIODS } from "@/content/books";
import { getBookStates } from "@/lib/dal";
import { BookList } from "./book-list";

export const metadata: Metadata = { title: "Knížky" };

export default async function BooksPage() {
  const states = await getBookStates();
  const bySlug = new Map(states.map((s) => [s.slug, s]));

  return (
    <div className="animate-in">
      <PageHeader
        title="Knížky"
        subtitle="Tvých 20 děl k ústní zkoušce z češtiny – čtení, rozbory, kvízy a kartičky."
        action={
          <div className="flex flex-wrap gap-2">
            <Link href="/books/osa" className={buttonClass({ variant: "secondary" })}>
              <History size={16} /> Časová osa
            </Link>
            <Link href="/packs?subject=cj" className={buttonClass({ variant: "secondary" })}>
              <Package size={16} /> Přidat do Opakování
            </Link>
          </div>
        }
      />
      <BookList
        periods={PERIODS}
        books={BOOKS.map((b) => {
          const s = bySlug.get(b.slug);
          return {
            slug: b.slug,
            title: b.title,
            author: b.author,
            year: b.year,
            period: b.period,
            form: b.form,
            readable: b.hasText || Boolean(s?.own_file),
            status: s?.status ?? 0,
            pos: s?.pos ?? 0,
            section: s?.section ?? "",
            readAt: s?.read_at ?? null,
          };
        })}
      />
    </div>
  );
}
