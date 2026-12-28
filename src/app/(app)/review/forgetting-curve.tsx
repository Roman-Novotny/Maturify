import { retrievability } from "@/lib/srs";

/** Křivka zapomínání právě ohodnocené kartičky: kdy vyprchá a kdy se vrátí. */
export function ForgettingCurve({ front, stability, dueDays, interval }: { front: string; stability: number; dueDays: number; interval: string }) {
  const span = Math.max(dueDays * 2.4, stability * 2, 0.5);
  const x = (d: number) => 6 + (d / span) * 288;
  const y = (r: number) => 8 + (1 - r) * 230;
  const line = (from: number, to: number) =>
    Array.from({ length: 25 }, (_, i) => {
      const d = from + ((to - from) * i) / 24;
      return `${i ? "L" : "M"}${x(d).toFixed(1)} ${y(retrievability(d, stability)).toFixed(1)}`;
    }).join(" ");
  const r = retrievability(dueDays, stability);
  return (
    <div className="pop-in rounded-2xl border border-border bg-panel p-4">
      <p className="text-sm"><span className="line-clamp-1 text-muted">{front}</span>Vrátí se za <strong>{interval}</strong></p>
      <svg viewBox="0 0 300 74" className="mt-2 w-full" role="img" aria-label={`Pravděpodobnost, že si vzpomeneš, bude při návratu ${Math.round(r * 100)} %`}>
        <path d={line(dueDays, span)} fill="none" stroke="var(--danger)" strokeWidth="2" strokeDasharray="3 5" opacity="0.7" />
        <path d={line(0, dueDays)} fill="none" stroke="var(--primary)" strokeWidth="3" strokeLinecap="round" pathLength={1} className="draw" />
        <path d={`M${x(dueDays)} ${y(r)} V${y(1)}`} stroke="var(--success)" strokeWidth="2" pathLength={1} className="draw draw-late" />
        <circle cx={x(dueDays)} cy={y(1)} r="4" fill="var(--success)" />
        <text x={x(dueDays) + 8} y={y(1) + 4} fontSize="10.5" fill="var(--muted)">zopakuješ, zase 100 %</text>
        <text x="294" y="70" textAnchor="end" fontSize="10.5" fill="var(--muted)">bez opakování</text>
      </svg>
    </div>
  );
}
