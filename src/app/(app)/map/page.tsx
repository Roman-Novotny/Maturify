import type { Metadata } from "next";
import { PageHeader } from "@/components/ui";
import { getProgress, getSubjects, getTopics } from "@/lib/dal";
import { freshness, shortLabel } from "@/lib/visuals";
import { KnowledgeMap } from "./knowledge-map";

export const metadata: Metadata = { title: "Mapa znalostí" };

export default async function MapPage() {
  const [subjects, topics, progress] = await Promise.all([getSubjects(), getTopics(), getProgress()]);
  const byTopic = new Map(progress.map((p) => [p.topic_id, p]));
  return (
    <div className="animate-in">
      <PageHeader title="Mapa znalostí" subtitle="Každá bublina je téma. Plní se tím, jak ho umíš, a když ho včas nezopakuješ, vysychá." />
      <KnowledgeMap
        subjects={subjects.map(({ id, name, color }) => ({ id, name, color }))}
        topics={topics.map((t) => {
          const p = byTopic.get(t.id);
          return {
            id: t.id,
            subject: t.subject_id,
            title: t.title,
            label: shortLabel(t.title),
            difficulty: t.difficulty,
            mastery: p?.mastery ?? 0,
            fresh: freshness(p?.next_review_at ?? null),
            studied: p?.last_studied_at ?? null,
          };
        })}
      />
    </div>
  );
}
