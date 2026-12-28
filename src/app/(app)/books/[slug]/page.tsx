import type { Metadata } from "next";
import type { ReactNode } from "react";
import Link from "next/link";
import { notFound } from "next/navigation";
import { BookOpen, ChevronLeft, ExternalLink, Upload } from "lucide-react";
import { Badge, buttonClass, Card } from "@/components/ui";
import { getBook } from "@/content/books";
import { BOOK_STATUS, STATUS_COLORS } from "@/lib/books";
import { getBookState } from "@/lib/dal";
import { cn, pct } from "@/lib/utils";
import { BookCards, BookQuiz } from "./practice";

const TABS = [
  { id: "rozbor", label: "Rozbor" },
  { id: "kviz", label: "Kvíz" },
  { id: "karticky", label: "Kartičky" },
] as const;

export async function generateMetadata({ params }: PageProps<"/books/[slug]">): Promise<Metadata> {
  return { title: getBook((await params).slug)?.title ?? "Knížka" };
}

function Part({ title, children }: { title: string; children: ReactNode }) {
  return (
    <Card>
      <h2 className="mb-3 font-semibold">{title}</h2>
      <div className="max-w-[70ch] space-y-3 text-[15px] leading-relaxed">{children}</div>
    </Card>
  );
}

export default async function BookPage({ params, searchParams }: PageProps<"/books/[slug]">) {
  const [{ slug }, sp] = await Promise.all([params, searchParams]);
  const book = getBook(slug);
  if (!book) notFound();
  const { state } = await getBookState(slug);
  const tab = TABS.find((t) => t.id === sp.tab)?.id ?? "rozbor";
  const readable = book.hasText || Boolean(state?.own_file);
  const status = state?.status ?? 0;
  const ebook = book.reading?.html ?? book.reading?.pdf ?? book.reading?.page;

  return (
    <div className="animate-in space-y-6">
      <Link href="/books" className="inline-flex items-center gap-1 text-sm text-muted hover:text-text">
        <ChevronLeft size={16} /> Knížky
      </Link>
      <header className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <h1 className="text-2xl font-semibold tracking-tight md:text-3xl">{book.title}</h1>
          <p className="mt-1 text-sm text-muted">{book.author} · {book.year}</p>
          <div className="mt-3 flex flex-wrap gap-2">
            <Badge color="var(--subject-cj)">{book.form}</Badge>
            <Badge color={STATUS_COLORS[status]}>{BOOK_STATUS[status]}</Badge>
          </div>
        </div>
        <div className="flex flex-wrap gap-2">
          {ebook && !book.hasText && (
            <a href={ebook} target="_blank" rel="noreferrer noopener" className={buttonClass({ variant: "secondary" })}>
              <ExternalLink size={16} /> E-kniha z knihovny
            </a>
          )}
          <Link href={`/books/${slug}/read`} className={buttonClass()}>
            {readable ? <BookOpen size={16} /> : <Upload size={16} />}
            {!readable ? "Nahrát PDF" : state && state.pos > 0 ? `Pokračovat (${pct(state.pos)})` : "Číst"}
          </Link>
        </div>
      </header>

      <nav className="flex gap-1 border-b border-border" aria-label="Části">
        {TABS.map((t) => (
          <Link
            key={t.id}
            href={`/books/${slug}?tab=${t.id}`}
            scroll={false}
            aria-current={tab === t.id ? "page" : undefined}
            className={cn(
              "-mb-px border-b-2 px-3 py-2 text-sm font-medium",
              tab === t.id ? "border-primary text-text" : "border-transparent text-muted hover:text-text",
            )}
          >
            {t.label}
          </Link>
        ))}
      </nav>

      {tab === "kviz" && <BookQuiz questions={book.quiz} />}
      {tab === "karticky" && <BookCards cards={book.flashcards} />}
      {tab === "rozbor" && (
        <div className="space-y-4">
          <Part title="Základní údaje">
            <p><span className="text-muted">Druh:</span> {book.basics.literaryKind}</p>
            <p><span className="text-muted">Žánr:</span> {book.basics.literaryGenre}</p>
            <p><span className="text-muted">Směr a období:</span> {book.basics.literaryPeriod}</p>
            {book.originalTitle && book.originalTitle !== book.title && (
              <p><span className="text-muted">Původní název:</span> {book.originalTitle}</p>
            )}
            {book.basics.note && <p>{book.basics.note}</p>}
          </Part>
          <Part title="Téma a hlavní myšlenka">
            <p>{book.theme.summary}</p>
            <p>{book.theme.mainIdea}</p>
          </Part>
          <Part title="Děj">
            {book.plot.map((p) => <p key={p}>{p}</p>)}
          </Part>
          <Part title="Postavy">
            <dl className="space-y-3">
              {book.characters.map((c) => (
                <div key={c.name}>
                  <dt className="font-medium">{c.name}</dt>
                  <dd className="text-muted">{c.desc}</dd>
                </div>
              ))}
            </dl>
          </Part>
          <Part title="Kompozice"><p>{book.composition}</p></Part>
          <Part title="Vypravěč"><p>{book.narrator}</p></Part>
          <Part title="Jazyk a styl"><p>{book.styleLanguage}</p></Part>
          <Part title="Ukázka">
            <blockquote className="whitespace-pre-line italic">{book.excerpt.quote}</blockquote>
            <p className="text-sm text-muted">{book.excerpt.source}</p>
            {book.excerpt.note && <p>{book.excerpt.note}</p>}
          </Part>
          <Part title="Autor">
            <p className="text-sm text-muted">{book.authorInfo.lifespan}</p>
            {book.authorInfo.bio.map((p) => <p key={p}>{p}</p>)}
            <p className="font-medium">Další díla</p>
            <ul className="list-disc space-y-1 pl-5">
              {book.authorInfo.otherWorks.map((w) => <li key={w}>{w}</li>)}
            </ul>
          </Part>
          <Part title="Kontext">
            <ul className="list-disc space-y-2 pl-5">
              {book.context.points.map((p) => <li key={p}>{p}</li>)}
            </ul>
          </Part>
          <Part title="Zdroje">
            <ul className="space-y-1 text-sm">
              {book.sources.map((s) => (
                <li key={s.url}>
                  <a href={s.url} target="_blank" rel="noreferrer noopener" className="text-primary hover:underline">{s.label}</a>
                </li>
              ))}
            </ul>
          </Part>
        </div>
      )}
    </div>
  );
}
