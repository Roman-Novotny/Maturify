"use client";

import { useCallback, useEffect, useRef, useState, type CSSProperties } from "react";
import Link from "next/link";
import { Pause, Play } from "lucide-react";
import { motionOff } from "@/components/juice";
import { Button, buttonClass, Card } from "@/components/ui";
import { cn } from "@/lib/utils";
import { assignLanes, timelineX } from "@/lib/visuals";

type Item = { slug: string; title: string; author: string; year: number; form: string; period: string; life: [number, number] | null };

const ERAS: { name: string; from: number; to: number; lane: number; color: string }[] = [
  { name: "Baroko", from: 1650, to: 1700, lane: 0, color: "var(--warning)" },
  { name: "Klasicismus", from: 1650, to: 1700, lane: 1, color: "var(--secondary)" },
  { name: "Romantismus", from: 1820, to: 1855, lane: 0, color: "var(--primary)" },
  { name: "Národní obrození", from: 1820, to: 1850, lane: 1, color: "var(--success)" },
  { name: "Realismus", from: 1840, to: 1900, lane: 2, color: "var(--warning)" },
  { name: "Naturalismus", from: 1865, to: 1900, lane: 0, color: "var(--danger)" },
  { name: "Moderna", from: 1890, to: 1914, lane: 1, color: "var(--secondary)" },
  { name: "Meziválečná literatura", from: 1918, to: 1939, lane: 0, color: "var(--primary)" },
  { name: "Válka a poválečná léta", from: 1939, to: 1959, lane: 1, color: "var(--danger)" },
  { name: "Zlatá šedesátá", from: 1960, to: 1968, lane: 0, color: "var(--success)" },
  { name: "Normalizace", from: 1969, to: 1989, lane: 1, color: "var(--muted)" },
];
const PAD = 24;
const CARD = 136;
const WIDTH = timelineX(1992) + PAD * 2;
const AXIS = 116;
const TICKS = [1650, 1700, ...Array.from({ length: 18 }, (_, i) => 1820 + i * 10)];

export function Timeline({ items }: { items: Item[] }) {
  const [active, setActive] = useState(0);
  const [playing, setPlaying] = useState(false);
  const scroller = useRef<HTMLDivElement>(null);
  const xs = items.map((b) => timelineX(b.year) + PAD);
  const lanes = assignLanes(xs, CARD + 8);
  const height = AXIS + 44 + (Math.max(...lanes) + 1) * 66;
  const item = items[active];

  const show = useCallback(
    (i: number) => {
      setActive(i);
      const el = scroller.current;
      el?.scrollTo({ left: timelineX(items[i].year) + PAD + CARD / 2 - el.clientWidth / 2, behavior: motionOff() ? "auto" : "smooth" });
    },
    [items],
  );

  useEffect(() => {
    if (!playing) return;
    const t = setTimeout(() => {
      if (active + 1 < items.length) show(active + 1);
      else setPlaying(false);
    }, 2200);
    return () => clearTimeout(t);
  }, [playing, active, items.length, show]);

  return (
    <div className="space-y-4">
      <Card className="flex flex-wrap items-center gap-4">
        <div key={item.slug} className="flip-in min-w-52 flex-1" aria-live={playing ? "off" : "polite"}>
          <p className="text-lg font-semibold">{item.title} <span className="font-normal text-muted">({item.year})</span></p>
          <p className="text-sm text-muted">{item.author}{item.life && `, ${item.life[0]}–${item.life[1]}`} · {item.form}</p>
          <p className="mt-1 line-clamp-2 text-sm">{item.period}</p>
        </div>
        <div className="flex gap-2">
          <Button onClick={() => { if (!playing) show(active === items.length - 1 ? 0 : active); setPlaying(!playing); }}>
            {playing ? <Pause size={16} /> : <Play size={16} />} {playing ? "Pauza" : "Projít dějiny"}
          </Button>
          <Link href={`/books/${item.slug}`} className={buttonClass({ variant: "secondary" })}>Rozbor</Link>
        </div>
      </Card>

      <div ref={scroller} tabIndex={0} role="group" aria-label="Časová osa, posouvá se do stran" className="overflow-x-auto rounded-2xl border border-border bg-panel">
        <div className="relative" style={{ width: WIDTH, height }}>
          {ERAS.map((e) => (
            <div key={e.name} className="absolute truncate rounded-lg px-2 py-1 text-xs font-medium"
              style={{ left: timelineX(e.from) + PAD, width: timelineX(e.to) - timelineX(e.from) - 4, top: 12 + e.lane * 32, background: `color-mix(in srgb, ${e.color} 22%, transparent)` }}>
              {e.name}
            </div>
          ))}
          <div className="absolute grid place-items-center rounded-lg border border-dashed border-border text-center text-xs text-muted" style={{ left: timelineX(1700) + PAD, width: 120, top: 12, height: 88 }}>
            1700–1820
            <br />zkráceno
          </div>
          <div className="absolute inset-x-6 h-0.5 bg-border" style={{ top: AXIS }} />
          {item.life && (
            <div key={`life-${item.slug}`} className="life-bar absolute h-1.5 rounded-full bg-primary"
              style={{ left: Math.max(PAD, timelineX(item.life[0]) + PAD), width: Math.min(WIDTH - PAD, timelineX(item.life[1]) + PAD) - Math.max(PAD, timelineX(item.life[0]) + PAD), top: AXIS - 2 }} />
          )}
          {TICKS.map((y) => (
            <span key={y} className="absolute text-xs text-muted tabular-nums" style={{ left: timelineX(y) + PAD, top: AXIS + 8 }}>{y}</span>
          ))}
          {items.map((b, i) => (
            <span key={b.slug} aria-hidden className={cn("absolute w-px", i === active ? "bg-primary" : "bg-border")} style={{ left: xs[i], top: AXIS, height: 34 + lanes[i] * 66 }} />
          ))}
          {items.map((b, i) => (
              <button key={b.slug} type="button" aria-pressed={i === active} onClick={() => { setPlaying(false); show(i); }}
                className={cn("era-card absolute rounded-xl border px-2.5 py-1.5 text-left", i === active ? "era-on border-primary" : "border-border bg-panel-2")}
                style={{ left: xs[i], top: AXIS + 34 + lanes[i] * 66, width: CARD, "--i": i } as CSSProperties}>
                <span className="block truncate text-sm font-medium">{b.title}</span>
                <span className="block truncate text-xs text-muted">{b.year} · {b.author.split(" ").at(-1)}</span>
              </button>
          ))}
        </div>
      </div>
      <p className="text-sm text-muted">Fialový pruh na ose je život autora vybraného díla.</p>
    </div>
  );
}
