import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { getBook } from "@/content/books";
import { getBookState } from "@/lib/dal";
import { Reader } from "./reader";

export async function generateMetadata({ params }: PageProps<"/books/[slug]/read">): Promise<Metadata> {
  return { title: `${getBook((await params).slug)?.title ?? "Knížka"} – čtení` };
}

export default async function ReadPage({ params }: PageProps<"/books/[slug]/read">) {
  const { slug } = await params;
  const book = getBook(slug);
  if (!book) notFound();
  const { userId, state } = await getBookState(slug);
  const { title, author, hasText, reading } = book;
  return <Reader userId={userId} book={{ slug, title, author, hasText, ebook: reading?.pdf ?? reading?.page ?? null }} initial={state} />;
}
