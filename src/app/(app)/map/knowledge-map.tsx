"use client";

import { useState, type CSSProperties } from "react";
import Link from "next/link";
import { X } from "lucide-react";
import { Button, buttonClass, Card, EmptyState } from "@/components/ui";
import type { SubjectId } from "@/lib/database.types";
import { cn, formatDate, pct } from "@/lib/utils";

type Topic = { id: string; subject: SubjectId; title: string; label: string; difficulty: number; mastery: number; fresh: number; studied: string | null };

const FILTERS = [
  { id: "all", label: "Všechna", test: () => true },
  { id: "new", label: "Nedotčená", test: (t: Topic) => !t.studied },
  { id: "dry", label: "Vysychají", test: (t: Topic) => Boolean(t.studied) && t.fresh < 1 },
  { id: "good", label: "Umím", test: (t: Topic) => t.mastery >= 0.7 && t.fresh === 1 },
] as const;

export function KnowledgeMap({ subjects, topics }: { subjects: { id: SubjectId; name: string; color: string }[]; topics: Topic[] }) {
  const [filter, setFilter] = useState<(typeof FILTERS)[number]["id"]>("all");
  const [picked, setPicked] = useState<Topic | null>(null);
  const test = FILTERS.find((f) => f.id === filter)!.test;

  if (!topics.length) return <EmptyState title="Zatím žádná témata">Přidej je v Předmětech a mapa se zaplní.</EmptyState>;

  return (
    <div className="space-y-6 pb-32">
      <div className="flex flex-wrap gap-2" role="group" aria-label="Zvýraznit témata">
        {FILTERS.map((f) => (
          <button key={f.id} type="button" aria-pressed={filter === f.id} onClick={() => setFilter(f.id)}
            className={cn("rounded-full border px-3 py-1.5 text-sm", filter === f.id ? "border-primary bg-primary/15" : "border-border text-muted hover:text-text")}>
            {f.label} <span className="tabular-nums">{topics.filter(f.test).length}</span>
          </button>
        ))}
      </div>

      <div className="grid gap-4 lg:grid-cols-2">
        {subjects.map((s) => {
          const own = topics.filter((t) => t.subject === s.id);
          if (!own.length) return null;
          return (
            <Card key={s.id} className="px-3">
              <h2 className="mb-4 flex items-center gap-2 px-2 font-semibold">
                <span className="size-2.5 rounded-full" style={{ background: s.color }} aria-hidden />
                {s.name}
                <span className="ml-auto text-sm font-normal text-muted">{own.filter((t) => t.studied).length} z {own.length} načato</span>
              </h2>
              <div className="flex flex-wrap items-center justify-center gap-1">
                {own.map((t) => {
                  const level = t.mastery * t.fresh;
                  const size = 48 + t.difficulty * 3;
                  return (
                    <button
                      key={t.id}
                      type="button"
                      aria-label={`${t.title}, umím ${pct(t.mastery)}`}
                      aria-pressed={picked?.id === t.id}
                      onClick={() => setPicked(t)}
                      className={cn("bubble", !test(t) && "bubble-dim", t.fresh < 1 && "bubble-dry", picked?.id === t.id && "bubble-on")}
                      style={{ width: size, height: size, "--c": s.color, "--level": `${100 - level * 100}%` } as CSSProperties}
                    >
                      {level > 0 && <i aria-hidden />}
                      <span>{t.label}</span>
                    </button>
                  );
                })}
              </div>
            </Card>
          );
        })}
      </div>

      {picked && (
        <div key={picked.id} className="pop-in fixed inset-x-3 bottom-20 z-20 mx-auto max-w-lg rounded-2xl border border-border bg-panel p-4 shadow-xl md:bottom-6 md:left-60" role="status">
          <div className="flex items-start gap-2">
            <p className="line-clamp-3 min-w-0 flex-1 font-medium">{picked.title}</p>
            <Button variant="ghost" size="sm" aria-label="Zavřít" onClick={() => setPicked(null)}><X size={16} /></Button>
          </div>
          <p className="mt-1 text-sm text-muted">
            {picked.studied ? `Umíš ${pct(picked.mastery)}, naposledy ${formatDate(picked.studied)}. ` : "Ještě jsi ho neprocvičoval. "}
            {picked.fresh < 1 && "Čas na opakování, vysychá."}
          </p>
          <Link href={`/subjects/${picked.subject}/topics/${picked.id}`} className={cn(buttonClass({ size: "sm" }), "mt-3")}>Otevřít téma</Link>
        </div>
      )}
    </div>
  );
}
