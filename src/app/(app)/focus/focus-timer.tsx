"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import { Pause, Play, Square } from "lucide-react";
import { LiquidCircle } from "@/components/liquid";
import { Button, Card } from "@/components/ui";
import type { SubjectId } from "@/lib/database.types";
import { cn, plural } from "@/lib/utils";
import { logFocus } from "./actions";

type Run = { total: number; doneMs: number; since: number | null; subject: SubjectId | null };
const KEY = "maturify-focus";
const LENGTHS = [15, 25, 45, 60];
const minutesWord = (n: number) => `${n} ${plural(n, ["minuta", "minuty", "minut"])}`;

function store(run: Run | null) {
  try {
    if (run) localStorage.setItem(KEY, JSON.stringify(run));
    else localStorage.removeItem(KEY);
  } catch {
    // Časovač poběží jen do zavření stránky.
  }
}

export function FocusTimer({ subjects }: { subjects: { id: SubjectId; name: string; color: string }[] }) {
  const [length, setLength] = useState(25);
  const [subject, setSubject] = useState<SubjectId | null>(null);
  const [run, setRun] = useState<Run | null>(null);
  const [now, setNow] = useState(0);
  const [message, setMessage] = useState("");
  const [unsaved, setUnsaved] = useState<{ minutes: number; subject: SubjectId | null } | null>(null);
  const ending = useRef(false);

  useEffect(() => {
    try {
      const saved = JSON.parse(localStorage.getItem(KEY) ?? "null") as Run | null;
      // eslint-disable-next-line react-hooks/set-state-in-effect -- běžící časovač zná jen prohlížeč
      if (saved) setRun(saved);
    } catch {
      // Začne se od nuly.
    }
    setNow(Date.now());
  }, []);

  useEffect(() => {
    if (!run?.since) return;
    const t = setInterval(() => setNow(Date.now()), 500);
    return () => clearInterval(t);
  }, [run?.since]);

  const totalMs = (run?.total ?? length) * 60_000;
  const elapsed = run ? Math.min(totalMs, run.doneMs + (run.since ? Math.max(0, now - run.since) : 0)) : 0;
  const left = Math.ceil((totalMs - elapsed) / 1000);

  const log = useCallback(async (minutes: number, subj: SubjectId | null) => {
    const ok = await logFocus({ minutes, subject: subj }).catch(() => false);
    setUnsaved(ok ? null : { minutes, subject: subj });
    setMessage(ok ? `Zapsáno: ${minutesWord(minutes)}.` : "Čas se nepodařilo zapsat.");
  }, []);

  const finish = useCallback(
    async (r: Run, ms: number) => {
      if (ending.current) return;
      ending.current = true;
      store(null);
      setRun(null);
      const minutes = Math.round(ms / 60_000);
      if (minutes >= 1) await log(minutes, r.subject);
      else setMessage("Méně než minuta se nezapisuje.");
      ending.current = false;
    },
    [log],
  );

  // Doběhlo (i když byla stránka mezitím zavřená).
  useEffect(() => {
    if (!run || elapsed < totalMs) return;
    const t = setTimeout(() => void finish(run, totalMs), 0);
    return () => clearTimeout(t);
  }, [run, elapsed, totalMs, finish]);

  function set(r: Run) {
    setNow(Date.now());
    setRun(r);
    store(r);
  }

  const active = run ? run.subject : subject;
  const color = subjects.find((s) => s.id === active)?.color ?? "var(--primary)";

  return (
    <Card className="mx-auto max-w-xl">
      <div className="relative mx-auto w-fit">
        <LiquidCircle value={run ? elapsed / totalMs : 0.12} color={color} size={260} />
        <p role="timer" className="absolute inset-0 grid place-items-center text-5xl font-semibold tabular-nums">
          {Math.floor(left / 60)}:{String(left % 60).padStart(2, "0")}
        </p>
      </div>

      {!run ? (
        <div className="mt-6 space-y-5">
          <div className="grid grid-cols-4 gap-2" role="group" aria-label="Délka v minutách">
            {LENGTHS.map((m) => (
              <Button key={m} variant={length === m ? "primary" : "secondary"} aria-pressed={length === m} onClick={() => setLength(m)}>
                {m} min
              </Button>
            ))}
          </div>
          <div className="flex flex-wrap justify-center gap-2" role="group" aria-label="Předmět">
            {subjects.map((s) => (
              <button
                key={s.id}
                type="button"
                aria-pressed={subject === s.id}
                onClick={() => setSubject(subject === s.id ? null : s.id)}
                className={cn(
                  "inline-flex items-center gap-2 rounded-full border px-3 py-1.5 text-sm",
                  subject === s.id ? "border-primary bg-primary/15" : "border-border text-muted hover:text-text",
                )}
              >
                <span className="size-2 rounded-full" style={{ background: s.color }} aria-hidden />
                {s.name}
              </button>
            ))}
          </div>
          <Button className="w-full" onClick={() => { setMessage(""); setUnsaved(null); set({ total: length, doneMs: 0, since: Date.now(), subject }); }}>
            <Play size={16} /> Začít
          </Button>
        </div>
      ) : (
        <div className="mt-6 flex justify-center gap-3">
          {run.since ? (
            <Button variant="secondary" onClick={() => set({ ...run, doneMs: run.doneMs + (Date.now() - run.since!), since: null })}>
              <Pause size={16} /> Pauza
            </Button>
          ) : (
            <Button onClick={() => set({ ...run, since: Date.now() })}>
              <Play size={16} /> Pokračovat
            </Button>
          )}
          <Button variant="secondary" onClick={() => void finish(run, elapsed)}>
            <Square size={16} /> Ukončit a zapsat
          </Button>
        </div>
      )}
      <div className="mt-4 min-h-6 text-center text-sm" aria-live="polite">
        {message}{" "}
        {unsaved && (
          <button type="button" className="text-primary hover:underline" onClick={() => void log(unsaved.minutes, unsaved.subject)}>
            Zkusit znovu
          </button>
        )}
      </div>
    </Card>
  );
}
