import type { Metadata } from "next";
import Link from "next/link";
import type { SubjectId } from "@/lib/database.types";
import { getDueFlashcards, getSubjects, getTopics } from "@/lib/dal";
import { buttonClass, Card, EmptyState, PageHeader } from "@/components/ui";
import { ReviewSession } from "./review-session";

export const metadata: Metadata = { title: "Opakování" };

export default async function ReviewPage({ searchParams }: PageProps<"/review">) {
  const { topic, subject } = await searchParams;
  const topicId = typeof topic === "string" ? topic : undefined;
  const [topics, subjects] = await Promise.all([getTopics(), getSubjects()]);
  const subjectId = !topicId && typeof subject === "string" ? subjects.find((s) => s.id === subject)?.id : undefined;
  const cards = await getDueFlashcards({
    topicId,
    topicIds: subjectId ? topics.filter((t) => t.subject_id === subjectId).map((t) => t.id) : undefined,
  });

  const topicById = new Map(topics.map((t) => [t.id, t]));
  const subjectById = new Map(subjects.map((s) => [s.id, s]));
  const scopedTopic = topicId ? topicById.get(topicId) : undefined;

  const items = cards.map((c) => {
    const t = topicById.get(c.topic_id);
    const s = t ? subjectById.get(t.subject_id) : undefined;
    return { card: c, topicTitle: t?.title ?? "", subjectShort: s?.short ?? "", color: s?.color ?? "var(--primary)" };
  });

  return (
    <div className="animate-in mx-auto max-w-2xl">
      <PageHeader
        title="Opakování kartiček"
        subtitle={
          scopedTopic
            ? scopedTopic.title
            : subjectId
              ? `${subjectById.get(subjectId as SubjectId)?.name ?? ""} – kartičky na řadě`
              : "Všechny kartičky, které jsou dnes na řadě"
        }
        action={
          scopedTopic && (
            <Link href="/review" className={buttonClass({ variant: "ghost", size: "sm" })}>
              Všechna témata
            </Link>
          )
        }
      />
      {!scopedTopic && (
        <nav className="mb-4 flex flex-wrap gap-1.5" aria-label="Filtr předmětu">
          <Link
            href="/review"
            className={buttonClass({ variant: subjectId ? "ghost" : "secondary", size: "sm" })}
            aria-current={!subjectId ? "page" : undefined}
          >
            Vše
          </Link>
          {subjects.map((s) => (
            <Link
              key={s.id}
              href={`/review?subject=${s.id}`}
              className={buttonClass({ variant: subjectId === s.id ? "secondary" : "ghost", size: "sm" })}
              aria-current={subjectId === s.id ? "page" : undefined}
            >
              {s.name}
            </Link>
          ))}
        </nav>
      )}
      {items.length ? (
        // key: po obnovení stránky začne nové sezení s aktuálním seznamem
        <ReviewSession key={items.map((i) => i.card.id).join()} items={items} />
      ) : (
        <Card>
          <EmptyState title="Hotovo – nic k opakování 🎉">
            Další kartičky se objeví, až je začneš zapomínat. Nové přidáš u témat v{" "}
            <Link href="/subjects" className="text-primary hover:underline">Předmětech</Link>.
          </EmptyState>
        </Card>
      )}
    </div>
  );
}
