"use client";

import { useState } from "react";
import { Button, Card } from "@/components/ui";
import type { Book } from "@/content/books";
import { cn } from "@/lib/utils";

/** Rychlý kvíz přímo u knížky (výsledek se neukládá – na to jsou testy v předmětu). */
export function BookQuiz({ questions }: { questions: Book["quiz"] }) {
  const [i, setI] = useState(0);
  const [picked, setPicked] = useState<number | null>(null);
  const [score, setScore] = useState(0);

  if (i >= questions.length)
    return (
      <Card className="text-center">
        <p className="text-sm text-muted">Výsledek</p>
        <p className="my-2 text-3xl font-semibold">{score} / {questions.length}</p>
        <Button variant="secondary" onClick={() => { setI(0); setPicked(null); setScore(0); }}>Zkusit znovu</Button>
      </Card>
    );

  const q = questions[i];
  return (
    <Card>
      <p className="text-sm text-muted">Otázka {i + 1} z {questions.length}</p>
      <h2 className="mt-1 mb-4 text-lg font-medium">{q.question}</h2>
      <div className="space-y-2">
        {q.options.map((o, n) => (
          <button
            key={`${i}-${o}`}
            type="button"
            disabled={picked !== null}
            onClick={() => { setPicked(n); if (n === q.correctIndex) setScore((s) => s + 1); }}
            className={cn(
              "block w-full rounded-xl border px-4 py-3 text-left text-sm transition-colors",
              picked === null && "border-border hover:border-primary/60",
              picked !== null && n === q.correctIndex && "quiz-right border-success bg-success/10",
              picked === n && n !== q.correctIndex && "quiz-wrong border-danger bg-danger/10",
              picked !== null && picked !== n && n !== q.correctIndex && "border-border text-muted",
            )}
          >
            {o}
          </button>
        ))}
      </div>
      {picked !== null && (
        <div className="mt-4 space-y-4" aria-live="polite">
          <p className="text-sm">
            <strong>{picked === q.correctIndex ? "Správně." : "Špatně."}</strong> {q.explanation}
          </p>
          <Button onClick={() => { setI(i + 1); setPicked(null); }}>{i + 1 < questions.length ? "Další otázka" : "Výsledek"}</Button>
        </div>
      )}
    </Card>
  );
}

export function BookCards({ cards }: { cards: Book["flashcards"] }) {
  const [i, setI] = useState(0);
  const [open, setOpen] = useState(false);
  const move = (d: number) => { setI((i + d + cards.length) % cards.length); setOpen(false); };
  return (
    <div className="space-y-4">
      <button
        type="button"
        onClick={() => setOpen(!open)}
        className="grid min-h-52 w-full place-items-center rounded-2xl border border-border bg-panel p-6 text-center hover:border-primary/50"
      >
        <span>
          <span className="block text-xl font-semibold">{cards[i].term}</span>
          <span key={`${i}-${open}`} className={cn("mt-3 block text-muted", open && "flip-in")}>{open ? cards[i].definition : "Klepni pro odpověď"}</span>
        </span>
      </button>
      <div className="flex items-center justify-between">
        <Button variant="secondary" onClick={() => move(-1)}>Předchozí</Button>
        <span className="text-sm text-muted tabular-nums">{i + 1} / {cards.length}</span>
        <Button variant="secondary" onClick={() => move(1)}>Další</Button>
      </div>
    </div>
  );
}
