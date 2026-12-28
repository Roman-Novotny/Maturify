"use client";

import { useEffect, useState } from "react";
import { ChevronLeft, ChevronRight, Pause, Play } from "lucide-react";
import { Button, Card } from "@/components/ui";

/** Krokování schématu: tlačítka i automatické přehrávání. */
export function useSteps(count: number) {
  const [step, setStep] = useState(0);
  const [playing, setPlaying] = useState(false);
  useEffect(() => {
    if (!playing) return;
    const t = setTimeout(() => (step + 1 < count ? setStep(step + 1) : setPlaying(false)), 4200);
    return () => clearTimeout(t);
  }, [playing, step, count]);
  const go = (n: number) => {
    setPlaying(false);
    setStep(Math.max(0, Math.min(count - 1, n)));
  };
  const toggle = () => {
    if (!playing && step === count - 1) setStep(0);
    setPlaying(!playing);
  };
  return { step, playing, go, toggle, count };
}

export function Controls({ s }: { s: ReturnType<typeof useSteps> }) {
  return (
    <div className="mt-4 flex items-center justify-between gap-2">
      <Button variant="secondary" disabled={s.step === 0} onClick={() => s.go(s.step - 1)} aria-label="Předchozí krok"><ChevronLeft size={16} /></Button>
      <Button onClick={s.toggle}>{s.playing ? <Pause size={16} /> : <Play size={16} />} {s.playing ? "Pauza" : "Přehrát"}</Button>
      <span className="text-sm text-muted tabular-nums">{s.step + 1} / {s.count}</span>
      <Button variant="secondary" disabled={s.step === s.count - 1} onClick={() => s.go(s.step + 1)} aria-label="Další krok"><ChevronRight size={16} /></Button>
    </div>
  );
}

/** Vysvětlení aktuálního kroku. */
export function StepText({ step, title, text }: { step: number; title: string; text: string }) {
  return (
    <div key={step} className="flip-in mt-2 min-h-36 sm:min-h-28" aria-live="polite">
      <h2 className="font-semibold">{title}</h2>
      <p className="mt-1 text-sm leading-relaxed">{text}</p>
    </div>
  );
}

export type Message = { from: number; to: number; name: string; note: string; text: string };

/** Výměna zpráv mezi účastníky, čas běží shora dolů. */
export function Ladder({ actors, messages, tip }: { actors: string[]; messages: Message[]; tip?: string }) {
  const s = useSteps(messages.length);
  const m = messages[s.step];
  const x = (i: number) => 34 + (i * 272) / (actors.length - 1);
  const gap = messages.length > 6 ? 36 : 40;
  const height = 40 + messages.length * gap;
  return (
    <Card className="mx-auto max-w-2xl">
      <svg viewBox={`0 0 340 ${height}`} className="w-full" role="img" aria-label={`Krok ${s.step + 1}: ${m.name}, ${actors[m.from]} → ${actors[m.to]}`}>
        {actors.map((a, i) => (
          <g key={a}>
            <text x={x(i)} y="14" textAnchor="middle" fontSize="11" fontWeight="600" fill="var(--text)">{a}</text>
            <path d={`M${x(i)} 22 V${height - 4}`} stroke="var(--border)" strokeWidth="2" strokeDasharray="4 5" />
          </g>
        ))}
        {messages.slice(0, s.step + 1).map((msg, i) => {
          const y = 56 + i * gap;
          const right = msg.to > msg.from;
          const [a, b] = right ? [x(msg.from) + 5, x(msg.to) - 11] : [x(msg.from) - 5, x(msg.to) + 11];
          const mid = Math.max(74, Math.min(266, (a + b) / 2));
          const on = i === s.step;
          const color = right ? "var(--primary)" : "var(--success)";
          return (
            <g key={i} opacity={on ? 1 : 0.5}>
              <text x={mid} y={y - 16} textAnchor="middle" fontSize="11" fontWeight="700" fill="var(--text)" className="lab-halo">{msg.name}</text>
              <text x={mid} y={y - 5} textAnchor="middle" fontSize="10" fill="var(--muted)" className="lab-halo">{msg.note}</text>
              <path d={`M${a} ${y} H${b}`} stroke={color} strokeWidth="2.5" pathLength={1} className={on ? "draw" : undefined} />
              <path d={right ? `M${b} ${y - 5} L${b + 9} ${y} L${b} ${y + 5} Z` : `M${b} ${y - 5} L${b - 9} ${y} L${b} ${y + 5} Z`} fill={color} />
            </g>
          );
        })}
      </svg>
      <StepText step={s.step} title={m.name} text={m.text} />
      {tip && <p className="text-sm text-muted">{tip}</p>}
      <Controls s={s} />
    </Card>
  );
}
