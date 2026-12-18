import type { Metadata } from "next";
import Link from "next/link";
import { ChevronLeft, PackageCheck } from "lucide-react";
import { ActionForm } from "@/components/action-form";
import { Badge, Button, Card, PageHeader, SubjectIcon } from "@/components/ui";
import { PACKS } from "@/content";
import { getSubjects, getTopicTitlesBySubject } from "@/lib/dal";
import { normKey } from "@/lib/packs";
import { plural } from "@/lib/utils";
import { importPack } from "./actions";

export const metadata: Metadata = { title: "Balíčky obsahu" };

export default async function PacksPage({ searchParams }: PageProps<"/packs">) {
  const [{ subject: filter }, subjects, titles] = await Promise.all([searchParams, getSubjects(), getTopicTitlesBySubject()]);
  const shown = subjects.filter((s) => !filter || s.id === filter);

  return (
    <div className="animate-in space-y-6">
      <Link href="/subjects" className="inline-flex items-center gap-1 text-sm text-muted hover:text-text">
        <ChevronLeft size={16} /> Předměty
      </Link>
      <PageHeader
        title="Balíčky obsahu"
        subtitle="Hotová témata s výkladem, otázkami do testů a kartičkami. Import jde opakovat – nic se nezdvojí, jen se doplní nové."
      />

      {shown.map((subject) => {
        const packs = PACKS.filter((p) => p.subject === subject.id);
        if (!packs.length) return null;
        const have = titles.get(subject.id) ?? new Set<string>();
        return (
          <section key={subject.id} className="space-y-3">
            <h2 className="flex items-center gap-3 text-lg font-semibold">
              <SubjectIcon short={subject.short} color={subject.color} size={32} />
              {subject.name}
            </h2>
            <div className="grid gap-4 md:grid-cols-2">
              {packs.map((pack) => {
                const topics = pack.topics.length;
                const questions = pack.topics.reduce((a, t) => a + (t.questions?.length ?? 0), 0);
                const cards = pack.topics.reduce((a, t) => a + (t.cards?.length ?? 0), 0);
                const imported = pack.topics.filter((t) => have.has(normKey(t.title))).length;
                const done = imported === topics;
                return (
                  <Card key={pack.id} className="flex flex-col">
                    <div className="flex items-start justify-between gap-3">
                      <h3 className="font-semibold">{pack.title}</h3>
                      {done ? (
                        <Badge color="var(--success)">
                          <PackageCheck size={12} className="mr-1 inline" />
                          Naimportováno
                        </Badge>
                      ) : imported > 0 ? (
                        <Badge color="var(--warning)">{imported}/{topics} témat</Badge>
                      ) : null}
                    </div>
                    <p className="mt-1 flex-1 text-sm text-muted">{pack.description}</p>
                    <p className="mt-3 text-xs text-muted">
                      {topics} {plural(topics, ["téma", "témata", "témat"])} · {questions}{" "}
                      {plural(questions, ["otázka", "otázky", "otázek"])} · {cards}{" "}
                      {plural(cards, ["kartička", "kartičky", "kartiček"])}
                    </p>
                    <ActionForm
                      action={importPack}
                      resetOnSuccess={false}
                      successMessage="Hotovo – najdeš to v předmětu."
                      className="mt-3"
                    >
                      <input type="hidden" name="pack_id" value={pack.id} />
                      <Button type="submit" variant={done ? "secondary" : "primary"} className="w-full">
                        {done ? "Doplnit, co chybí" : "Importovat"}
                      </Button>
                    </ActionForm>
                  </Card>
                );
              })}
            </div>
          </section>
        );
      })}
    </div>
  );
}
