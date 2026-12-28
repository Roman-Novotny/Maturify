"use client";

import { useEffect, useRef, useState } from "react";
import { Pause, Play, RotateCcw } from "lucide-react";
import { Badge, Button, Card } from "@/components/ui";
import { GATES, pipelineChart, RAID_DISKS, raidLayout, raidSurvives, raidUsable, simulatePid, STAGES, type Gate, type RaidLevel } from "@/lib/labs";
import { cn } from "@/lib/utils";

function Choice<T extends string | number>({ options, value, onChange, label, name }: { options: readonly T[]; value: T; onChange: (v: T) => void; label: string; name?: (v: T) => string }) {
  return (
    <div className="flex flex-wrap gap-2" role="group" aria-label={label}>
      {options.map((o) => (
        <Button key={o} size="sm" variant={o === value ? "primary" : "secondary"} aria-pressed={o === value} onClick={() => onChange(o)}>{name ? name(o) : o}</Button>
      ))}
    </div>
  );
}

// ---------------------------------------------------------------------------
const RAID_INFO: Record<RaidLevel, { name: string; text: string; use: string }> = {
  0: { name: "Prokládání (striping)", text: "Data se střídavě rozdělí na všechny disky. Je to rychlé a využije se celá kapacita, ale žádná ochrana. Stačí jeden vadný disk a je po všem.", use: "Dočasná data, kde jde jen o rychlost." },
  1: { name: "Zrcadlení (mirroring)", text: "Na obou discích je totéž. Přijdeš o polovinu kapacity, ale jeden disk může vypadnout a pořád se čte i zapisuje.", use: "Systémový disk serveru." },
  5: { name: "Prokládání s paritou", text: "Ke každému pruhu dat se dopočítá parita P (XOR) a střídá se mezi disky. Když jeden disk vypadne, jeho data se z ostatních dopočítají. Minimum jsou 3 disky.", use: "Souborové servery, kde se hlavně čte." },
  6: { name: "Dvojitá parita", text: "Dvě různé parity P a Q, takže přežije i výpadek dvou disků najednou. Zápis je pomalejší. Minimum jsou 4 disky.", use: "Velká pole, kde obnova trvá dlouho." },
  10: { name: "Zrcadlení a prokládání", text: "Disky tvoří zrcadlené dvojice a mezi dvojicemi se prokládá. Rychlé i bezpečné, ale stojí polovinu kapacity. Nesmí vypadnout oba disky z jedné dvojice.", use: "Databáze a virtualizace." },
};

export function RaidLab() {
  const [level, setLevel] = useState<RaidLevel>(5);
  const [failed, setFailed] = useState<number[]>([]);
  const layout = raidLayout(level);
  const ok = raidSurvives(level, failed);
  const info = RAID_INFO[level];
  return (
    <div className="grid gap-4 lg:grid-cols-[1.3fr_1fr]">
      <Card>
        <Choice label="Typ RAID" options={[0, 1, 5, 6, 10] as const} value={level} onChange={(l) => { setLevel(l); setFailed([]); }} name={(l) => `RAID ${l}`} />
        <div key={level} className="mt-5 flex justify-center gap-2 sm:gap-4">
          {Array.from({ length: RAID_DISKS[level] }, (_, d) => {
            const bad = failed.includes(d);
            return (
              <button key={d} type="button" aria-pressed={bad} aria-label={`Disk ${d + 1}, ${bad ? "vadný, opravit" : "funkční, vyřadit"}`}
                onClick={() => setFailed(bad ? failed.filter((x) => x !== d) : [...failed, d])}
                className={cn("disk w-full max-w-24 rounded-2xl border-2 p-2", bad ? "disk-bad border-danger" : "border-border bg-panel-2")}>
                <span className="mb-2 block text-xs text-muted">Disk {d + 1}</span>
                {layout.map((row, r) => {
                  const parity = row[d] === "P" || row[d] === "Q";
                  return (
                    <span key={r} className="split mb-1 block rounded-md py-1.5 text-sm font-semibold" style={{ animationDelay: `${r * 60 + d * 40}ms`, background: `color-mix(in srgb, var(${parity ? "--warning" : "--primary"}) ${bad ? 8 : 32}%, transparent)` }}>
                      {bad ? (ok ? <span className="rebuilt">{row[d]}</span> : "?") : row[d]}
                    </span>
                  );
                })}
              </button>
            );
          })}
        </div>
        <p className="mt-4 text-center font-medium" role="status">
          {!failed.length ? "Klepni na disk a vyřaď ho." : ok ? <span className="text-success">Data žijí dál. Vyměň disk a pole se obnoví.</span> : <span className="text-danger">Data jsou ztracená.</span>}
        </p>
      </Card>
      <Card className="space-y-3 text-sm leading-relaxed">
        <h2 className="text-base font-semibold">{info.name}</h2>
        <p>{info.text}</p>
        <p><span className="text-muted">Použití:</span> {info.use}</p>
        <p><span className="text-muted">Na data zbude:</span> <strong>{Math.round(raidUsable(level) * 100)} %</strong> kapacity</p>
        <p className="text-muted">RAID není záloha. Proti smazání souboru, viru nebo požáru nepomůže.</p>
      </Card>
    </div>
  );
}

// ---------------------------------------------------------------------------
export function GatesLab() {
  const [gate, setGate] = useState<Gate>("AND");
  const [a, setA] = useState(1);
  const [b, setB] = useState(0);
  const g = GATES[gate];
  const one = gate === "NOT";
  const out = g.fn(a, b);
  const wire = (d: string, on: number) => <path d={d} fill="none" strokeWidth="4" strokeLinecap="round" stroke={on ? "var(--success)" : "var(--border)"} strokeDasharray={on ? "8 7" : undefined} className={on ? "flow" : undefined} />;
  const rows = one ? [[0, 0], [1, 0]] : [[0, 0], [0, 1], [1, 0], [1, 1]];
  const input = (name: string, v: number, set: (n: number) => void) => (
    <button type="button" role="switch" aria-checked={v === 1} aria-label={`Vstup ${name}`} onClick={() => set(1 - v)}
      className={cn("size-14 rounded-2xl border-2 text-lg font-bold", v ? "border-success bg-success/25" : "border-border bg-panel-2 text-muted")}>{v}</button>
  );
  return (
    <div className="grid gap-4 lg:grid-cols-[1.3fr_1fr]">
      <Card>
        <Choice label="Hradlo" options={Object.keys(GATES) as Gate[]} value={gate} onChange={setGate} />
        <div className="mx-auto mt-6 flex max-w-md items-center">
          <div className="flex h-40 flex-col justify-around">
            {input("A", a, setA)}
            {!one && input("B", b, setB)}
          </div>
          <div className="relative h-40 min-w-0 flex-1">
          <svg viewBox="0 0 220 160" className="size-full" preserveAspectRatio="none" aria-hidden>
            {one ? wire("M4 80 H70", a) : <>{wire("M4 40 H40 V62 H70", a)}{wire("M4 120 H40 V98 H70", b)}</>}
            {wire("M150 80 H216", out)}
            <rect x="70" y="40" width="80" height="80" rx="16" fill="var(--panel-2)" stroke="var(--primary)" strokeWidth="2.5" />
          </svg>
          <span className="absolute inset-0 grid place-items-center font-bold">{gate}</span>
          </div>
          <span className={cn("bulb grid size-16 shrink-0 place-items-center rounded-full border-2 text-xl font-bold", out ? "bulb-on" : "border-border text-muted")} role="status" aria-label={`Výstup ${out}`}>{out}</span>
        </div>
        <p className="mt-4 text-center text-sm text-muted">Klepni na vstupy a sleduj, kudy teče jednička.</p>
      </Card>
      <Card>
        <h2 className="font-semibold">{gate} <span className="font-normal text-muted">Y = {g.expr}</span></h2>
        <p className="mt-1 text-sm">Výstup: {g.rule}.</p>
        <table className="mt-4 w-full text-center text-sm tabular-nums">
          <thead className="text-muted"><tr><th className="py-1">A</th>{!one && <th>B</th>}<th>Y</th></tr></thead>
          <tbody>
            {rows.map(([x, y]) => {
              const on = x === a && (one || y === b);
              return <tr key={`${x}${y}`} className={cn("border-t border-border", on && "bg-primary/20 font-bold")}><td className="py-1.5">{x}</td>{!one && <td>{y}</td>}<td>{g.fn(x, y)}</td></tr>;
            })}
          </tbody>
        </table>
        <p className="mt-4 text-sm text-muted">Jen z NAND (nebo jen z NOR) jde poskládat jakékoli jiné hradlo. Říká se jim univerzální.</p>
      </Card>
    </div>
  );
}

// ---------------------------------------------------------------------------
export function NumbersLab() {
  const [n, setN] = useState(172);
  const [run, setRun] = useState(false);
  useEffect(() => {
    if (!run) return;
    const t = setInterval(() => setN((v) => (v + 1) % 256), 450);
    return () => clearInterval(t);
  }, [run]);
  const bits = n.toString(2).padStart(8, "0");
  const hex = n.toString(16).toUpperCase().padStart(2, "0");
  const parts = [...bits].map((b, i) => (b === "1" ? 2 ** (7 - i) : 0)).filter(Boolean);
  return (
    <Card className="mx-auto max-w-2xl">
      <div className="grid grid-cols-8 gap-1 sm:gap-2">
        {[...bits].map((b, i) => (
          <button key={i} type="button" role="switch" aria-checked={b === "1"} aria-label={`Bit s vahou ${2 ** (7 - i)}`} onClick={() => { setRun(false); setN(n ^ (2 ** (7 - i))); }}
            className={cn("rounded-xl border-2 py-3 text-lg font-bold tabular-nums", b === "1" ? "border-primary bg-primary/30" : "border-border bg-panel-2 text-muted", i === 4 && "ml-1")}>
            {b}
            <span className="block text-[11px] font-normal text-muted">{2 ** (7 - i)}</span>
          </button>
        ))}
      </div>
      <dl className="mt-6 grid grid-cols-3 gap-3 text-center">
        {([["Desítkově", String(n)], ["Dvojkově", `${bits.slice(0, 4)} ${bits.slice(4)}`], ["Šestnáctkově", `0x${hex}`]] as const).map(([k, v]) => (
          <div key={k} className="rounded-xl bg-panel-2 px-1 py-3"><dt className="text-xs text-muted">{k}</dt><dd className="mt-1 font-semibold tabular-nums sm:text-xl">{v}</dd></div>
        ))}
      </dl>
      <div className="mt-5 min-h-24 space-y-2 text-sm">
        <p><span className="text-muted">Do desítkové sečti váhy jedniček:</span> {parts.length ? `${parts.join(" + ")} = ${n}` : "žádná jednička, takže 0"}</p>
        <p><span className="text-muted">Do šestnáctkové vezmi čtveřice bitů:</span> {bits.slice(0, 4)} = {hex[0]}, {bits.slice(4)} = {hex[1]}</p>
      </div>
      <div className="mt-3 flex flex-wrap gap-2">
        <Button onClick={() => setRun(!run)}>{run ? <Pause size={16} /> : <Play size={16} />} {run ? "Zastavit" : "Počítat po jedné"}</Button>
        <Button variant="secondary" onClick={() => { setRun(false); setN(Math.floor(Math.random() * 256)); }}>Náhodné číslo</Button>
      </div>
    </Card>
  );
}

// ---------------------------------------------------------------------------
const STAGE_INFO = ["načtení instrukce", "dekódování a čtení registrů", "výpočet v ALU", "přístup do paměti", "zápis výsledku"];
const STAGE_COLOR = ["var(--secondary)", "var(--primary)", "var(--warning)", "var(--subject-en)", "var(--success)"];

export function PipelineLab() {
  const [mode, setMode] = useState<"Bez pipeline" | "Pipeline" | "S hazardem">("Pipeline");
  const [tick, setTick] = useState(1);
  const [run, setRun] = useState(false);
  const chart = pipelineChart(5, { pipelined: mode !== "Bez pipeline", hazard: mode === "S hazardem" });
  const total = Math.max(...chart.flat());
  const scroller = useRef<HTMLDivElement>(null);
  // Na mobilu se tabulka posouvá s aktuálním taktem.
  useEffect(() => {
    const el = scroller.current;
    if (el) el.scrollTo({ left: (tick / total) * el.scrollWidth - el.clientWidth * 0.7, behavior: "smooth" });
  }, [tick, total]);
  useEffect(() => {
    if (!run) return;
    const t = setTimeout(() => (tick < total ? setTick(tick + 1) : setRun(false)), 650);
    return () => clearTimeout(t);
  }, [run, tick, total]);
  return (
    <Card className="mx-auto max-w-4xl">
      <Choice label="Režim" options={["Bez pipeline", "Pipeline", "S hazardem"] as const} value={mode} onChange={(m) => { setMode(m); setTick(1); setRun(true); }} />
      <div ref={scroller} className="mt-5 overflow-x-auto pb-2" tabIndex={0} role="group" aria-label="Průběh instrukcí po taktech">
        <div className="grid gap-1 text-center text-xs font-semibold" style={{ gridTemplateColumns: `2rem repeat(${total}, minmax(2.3rem, 1fr))` }}>
          <span />
          {Array.from({ length: total }, (_, t) => <span key={t} className={cn("rounded-md py-1 tabular-nums", t + 1 === tick ? "bg-text text-bg" : "text-muted")}>{t + 1}</span>)}
          {chart.map((row, i) => (
            <div key={i} className="contents">
              <span className="grid place-items-center text-muted">I{i + 1}</span>
              {Array.from({ length: total }, (_, t) => {
                const k = row.indexOf(t + 1);
                const stall = k < 0 && t + 1 > row[0] && t + 1 < row[4];
                const shown = t + 1 <= tick;
                return (
                  <span key={t} className="grid h-9 place-items-center rounded-md bg-panel-2">
                    {shown && k >= 0 && <span className="pop-in grid size-full place-items-center rounded-md" style={{ background: `color-mix(in srgb, ${STAGE_COLOR[k]} ${t + 1 === tick ? 70 : 32}%, transparent)` }}>{STAGES[k]}</span>}
                    {shown && stall && <span className="text-danger">čeká</span>}
                  </span>
                );
              })}
            </div>
          ))}
        </div>
      </div>
      <p className="mt-3 text-sm leading-relaxed">
        {mode === "Bez pipeline" && "Další instrukce začne, až ta předchozí úplně skončí. Pět instrukcí po pěti fázích zabere 25 taktů."}
        {mode === "Pipeline" && "Fáze se překrývají jako na výrobní lince. První instrukce trvá pořád 5 taktů, ale pak se každý takt jedna dokončí. Pět instrukcí je hotových za 9 taktů."}
        {mode === "S hazardem" && "Druhá instrukce potřebuje výsledek první (datový hazard), ten je ale zapsaný až v 5. taktu. Musí čekat dva takty, celkem 11. Procesory to zmírňují předáváním výsledků (forwarding) a změnou pořadí instrukcí."}
      </p>
      <div className="mt-4 flex flex-wrap items-center gap-2">
        <Button onClick={() => { if (!run && tick >= total) setTick(1); setRun(!run); }}>{run ? <Pause size={16} /> : <Play size={16} />} {run ? "Pauza" : "Přehrát"}</Button>
        <Button variant="secondary" disabled={run || tick >= total} onClick={() => setTick(tick + 1)}>Další takt</Button>
        <Button variant="ghost" aria-label="Od začátku" onClick={() => { setRun(false); setTick(1); }}><RotateCcw size={16} /></Button>
      </div>
      <ul className="mt-5 flex flex-wrap gap-2">
        {STAGES.map((s, i) => <li key={s}><Badge color={STAGE_COLOR[i]}><strong>{s}</strong> {STAGE_INFO[i]}</Badge></li>)}
      </ul>
    </Card>
  );
}

// ---------------------------------------------------------------------------
const PRESETS = {
  "Jen P": [4, 0, 0],
  PI: [4, 0.25, 0],
  PID: [6, 0.4, 14],
  "Moc I": [4, 2.5, 0],
} as const;
type Preset = keyof typeof PRESETS;

export function PidLab() {
  const [k, setK] = useState<number[]>([...PRESETS.PID]);
  const sim = simulatePid(k[0], k[1], k[2]);
  const x = (i: number) => 30 + (i / (sim.curve.length - 1)) * 300;
  const y = (t: number) => 170 - ((t - 15) / 85) * 160;
  const line = sim.curve.map((t, i) => `${i ? "L" : "M"}${x(i).toFixed(1)} ${y(t).toFixed(1)}`).join(" ");
  const preset = (Object.keys(PRESETS) as Preset[]).find((p) => PRESETS[p].every((v, i) => v === k[i]));
  const verdict =
    sim.swing > 2 ? "Teplota kmitá a neustálí se. Uber I nebo P, případně přidej D."
    : Math.abs(sim.error) > 1 ? `Zůstala trvalá odchylka ${Math.abs(sim.error).toFixed(1).replace(".", ",")} °C. Odstraní ji složka I.`
    : sim.overshoot > 3 ? `Dorazila na cíl, ale překmitla o ${sim.overshoot.toFixed(1).replace(".", ",")} °C. Pomůže D nebo menší I.`
    : "Pěkně seřízeno: na cíli, bez velkého překmitu.";
  const sliders = [
    { name: "P", max: 12, step: 0.5, text: "reaguje na odchylku teď" },
    { name: "I", max: 3, step: 0.05, text: "sčítá odchylku v čase" },
    { name: "D", max: 30, step: 1, text: "brzdí podle rychlosti změny" },
  ];
  return (
    <div className="grid gap-4 lg:grid-cols-[1.4fr_1fr]">
      <Card>
        <svg viewBox="0 0 340 190" className="w-full" role="img" aria-label={verdict}>
          {[20, 40, 60, 80].map((t) => (
            <g key={t}><path d={`M30 ${y(t)} H330`} stroke="var(--border)" /><text x="25" y={y(t) + 4} textAnchor="end" fontSize="10.5" fill="var(--muted)">{t}</text></g>
          ))}
          <path d={`M30 ${y(sim.target)} H330`} stroke="var(--success)" strokeWidth="2" strokeDasharray="6 5" />
          <path key={k.join()} d={line} fill="none" stroke="var(--primary)" strokeWidth="3" strokeLinejoin="round" pathLength={1} className="draw" />
          <text x="330" y={y(20) - 6} textAnchor="end" fontSize="10.5" fill="var(--text)">- - cíl 60 °C</text>
          <text x="330" y="186" textAnchor="end" fontSize="10.5" fill="var(--muted)">čas</text>
        </svg>
        <p className="mt-2 min-h-12 text-sm font-medium" role="status">{verdict}</p>
      </Card>
      <Card className="space-y-5">
        <Choice label="Předvolby" options={Object.keys(PRESETS) as Preset[]} value={preset ?? ("" as Preset)} onChange={(p) => setK([...PRESETS[p]])} />
        {sliders.map((s, i) => (
          <label key={s.name} className="block text-sm">
            <span className="flex justify-between gap-3"><span><strong>{s.name}</strong> <span className="text-muted">{s.text}</span></span><span className="tabular-nums">{String(k[i]).replace(".", ",")}</span></span>
            <input type="range" min={0} max={s.max} step={s.step} value={k[i]} onChange={(e) => setK(k.map((v, j) => (j === i ? Number(e.target.value) : v)))} className="h-8 w-full accent-[var(--primary)]" />
          </label>
        ))}
        <p className="text-xs text-muted">Zjednodušený model ohřevu z 20 na 60 °C, výkon topení 0 až 100 %.</p>
      </Card>
    </div>
  );
}
