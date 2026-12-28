"use client";

import { Card } from "@/components/ui";
import { cn } from "@/lib/utils";
import { Controls, StepText, useSteps } from "./steps";

// ---------------------------------------------------------------------------
// OSI
const LAYERS = [
  { n: 7, name: "Aplikační", ex: "HTTP, DNS, SMTP", tcp: "Aplikační" },
  { n: 6, name: "Prezentační", ex: "kódování, šifrování", tcp: "Aplikační" },
  { n: 5, name: "Relační", ex: "řízení relací", tcp: "Aplikační" },
  { n: 4, name: "Transportní", ex: "TCP, UDP, porty", tcp: "Transportní" },
  { n: 3, name: "Síťová", ex: "IP, ICMP, router", tcp: "Internet" },
  { n: 2, name: "Linková", ex: "Ethernet, MAC, switch", tcp: "Síťové rozhraní" },
  { n: 1, name: "Fyzická", ex: "kabel, signál, hub", tcp: "Síťové rozhraní" },
];
const OSI: { on: number[]; wraps: number; bits?: boolean; title: string; text: string }[] = [
  { on: [7, 6, 5], wraps: 0, title: "Data", text: "Aplikace vytvoří data, třeba požadavek HTTP. Model TCP/IP má místo vrstev 5 až 7 jen jednu aplikační." },
  { on: [4], wraps: 1, title: "Segment", text: "Transportní vrstva data rozdělí a přidá hlavičku se zdrojovým a cílovým portem. U TCP je to segment, u UDP datagram." },
  { on: [3], wraps: 2, title: "Paket", text: "Síťová vrstva přidá zdrojovou a cílovou IP adresu a TTL. Podle cílové IP pak směrují routery." },
  { on: [2], wraps: 3, title: "Rámec", text: "Linková vrstva přidá na začátek MAC adresy a na konec kontrolní součet FCS, podle kterého příjemce pozná poškozený rámec." },
  { on: [1], wraps: 3, bits: true, title: "Bity", text: "Fyzická vrstva pošle jedničky a nuly jako elektrický signál, světlo nebo rádiové vlny." },
  { on: [2], wraps: 3, title: "Příjemce rozbaluje", text: "Na druhé straně to jde odspodu nahoru. Linková vrstva zkontroluje FCS a svou MAC adresu a hlavičku odstraní." },
  { on: [3], wraps: 2, title: "Kontrola IP", text: "Síťová vrstva zkontroluje cílovou IP, případně složí fragmenty, a předá obsah výš." },
  { on: [4], wraps: 1, title: "Kontrola portu", text: "Transportní vrstva seřadí segmenty a podle cílového portu pozná, které aplikaci data patří." },
  { on: [7, 6, 5], wraps: 0, title: "Doručeno", text: "Aplikace dostane přesně ta data, která odesílatel poslal. Každá vrstva si povídala jen se svým protějškem." },
];
const HEADERS = [
  { label: "TCP", color: "var(--secondary)" },
  { label: "IP", color: "var(--success)" },
  { label: "ETH", color: "var(--warning)" },
];

export function OsiLab() {
  const s = useSteps(OSI.length);
  const o = OSI[s.step];
  return (
    <div className="grid gap-4 lg:grid-cols-2">
      <Card>
        <ol className="space-y-1.5">
          {LAYERS.map((l) => {
            const on = o.on.includes(l.n);
            return (
              <li key={l.n} className={cn("layer flex items-center gap-3 rounded-xl border px-3 py-2 text-sm", on ? "border-primary bg-primary/20" : "border-border text-muted")}>
                <span className="font-semibold tabular-nums">{l.n}</span>
                <span className="min-w-0 flex-1"><span className="font-medium">{l.name}</span><span className="block text-xs text-muted">{l.ex}</span></span>
                <span className="text-right text-xs text-muted">{l.tcp}</span>
              </li>
            );
          })}
        </ol>
        <p className="mt-3 text-xs text-muted">Vpravo je odpovídající vrstva modelu TCP/IP.</p>
      </Card>
      <Card className="max-lg:order-first">
        <div className="flex h-20 items-center justify-center gap-0.5 overflow-hidden text-xs font-semibold" aria-hidden>
          {o.bits ? (
            <p className="bits font-mono text-base text-primary">1011001110100101100111010010</p>
          ) : (
            <>
              {HEADERS.slice(0, o.wraps).reverse().map((h) => (
                <span key={h.label} className="pop-in grid h-14 w-12 place-items-center rounded-lg" style={{ background: `color-mix(in srgb, ${h.color} 40%, transparent)` }}>{h.label}</span>
              ))}
              <span className="grid h-14 w-24 place-items-center rounded-lg bg-primary/40">DATA</span>
              {o.wraps === 3 && <span className="pop-in grid h-14 w-12 place-items-center rounded-lg" style={{ background: "color-mix(in srgb, var(--warning) 40%, transparent)" }}>FCS</span>}
            </>
          )}
        </div>
        <StepText step={s.step} title={o.title} text={o.text} />
        <p className="text-sm text-muted">Názvy jednotek odspodu: bity, rámec, paket, segment, data.</p>
        <Controls s={s} />
      </Card>
    </div>
  );
}

// ---------------------------------------------------------------------------
// STP
const STP: { title: string; text: string; storm?: boolean; bpdu?: boolean; root?: boolean; ports?: 1 | 2; cut?: boolean }[] = [
  { storm: true, title: "Smyčka", text: "Tři switche do trojúhelníku kvůli záloze. Broadcast ale switch pošle všemi ostatními porty, takže rámce krouží dokola a množí se. Rámec nemá TTL, takže sám nezmizí. Vznikne broadcastová bouře." },
  { bpdu: true, title: "Výměna BPDU", text: "Switche si posílají zprávy BPDU se svým Bridge ID. To je priorita (výchozí 32768) a za ní MAC adresa." },
  { root: true, title: "Volba root bridge", text: "Vyhrává nejnižší Bridge ID. S1 má prioritu 24576, proto je kořen. Při stejné prioritě by rozhodla nižší MAC adresa." },
  { root: true, ports: 1, title: "Root porty", text: "Každý další switch si vybere jeden root port (RP): ten s nejlevnější cestou ke kořeni. U gigabitové linky je cena 4. Porty kořene jsou designated (DP)." },
  { root: true, ports: 2, title: "Zablokovaný port", text: "Na lince S2–S3 mají oba stejnou cenu ke kořeni. Rozhodne nižší Bridge ID, tedy S2, a ten dostane designated port. Port na S3 se zablokuje a smyčka zmizí." },
  { root: true, ports: 2, cut: true, title: "Výpadek linky", text: "Přeruší se linka S1–S3. S3 zablokovaný port otevře a provoz jde přes S2. Původnímu STP to trvá 30 až 50 sekund, RSTP to zvládne řádově do pár sekund i rychleji." },
];
const SW = { S1: [170, 38], S2: [70, 158], S3: [270, 158] } as const;

export function StpLab() {
  const s = useSteps(STP.length);
  const p = STP[s.step];
  const blocked = p.ports === 2 && !p.cut;
  const links: [keyof typeof SW, keyof typeof SW, boolean][] = [["S1", "S2", false], ["S1", "S3", Boolean(p.cut)], ["S2", "S3", false]];
  const tag = (x: number, y: number, t: string, color: string) => (
    <g key={t + x + y} className="tag-in">
      <rect x={x - 14} y={y - 9} width="28" height="18" rx="6" fill="var(--panel)" stroke={color} strokeWidth="1.5" />
      <text x={x} y={y + 4} textAnchor="middle" fontSize="10.5" fontWeight="700" fill="var(--text)">{t}</text>
    </g>
  );
  return (
    <Card className="mx-auto max-w-2xl">
      <svg viewBox="0 0 340 200" className="mx-auto w-full max-w-lg" role="img" aria-label={p.title}>
        {links.map(([a, b, cut]) => (
          <path key={a + b} d={`M${SW[a].join(" ")} L${SW[b].join(" ")}`} strokeWidth="4" stroke={cut ? "var(--danger)" : a === "S2" && blocked ? "var(--muted)" : p.ports ? "var(--success)" : "var(--border)"} strokeDasharray={cut || (a === "S2" && blocked) ? "4 8" : undefined} />
        ))}
        {p.storm && [0, 1, 2, 3, 4, 5].map((i) => (
          <circle key={i} r="6" fill="var(--danger)" className={i % 2 ? "loop-dot loop-rev" : "loop-dot"} style={{ offsetPath: 'path("M170 38 L70 158 L270 158 Z")', animationDelay: `${-i * 0.45}s` }} />
        ))}
        {p.bpdu && links.map(([a, b], i) => (
          <rect key={a + b} x="-9" y="-6" width="18" height="12" rx="3" fill="var(--secondary)" className="shuttle" style={{ offsetPath: `path("M${SW[a].join(" ")} L${SW[b].join(" ")}")`, animationDelay: `${i * -0.5}s` }} />
        ))}
        {(Object.keys(SW) as (keyof typeof SW)[]).map((k) => {
          const root = p.root && k === "S1";
          return (
            <g key={k}>
              <rect x={SW[k][0] - 34} y={SW[k][1] - 17} width="68" height="34" rx="10" fill={root ? "var(--primary)" : "var(--panel-2)"} stroke={root ? "var(--primary)" : "var(--muted)"} strokeWidth="2" />
              <text x={SW[k][0]} y={SW[k][1] - 1} textAnchor="middle" fontSize="12" fontWeight="700" fill={root ? "var(--primary-fg)" : "var(--text)"}>{root ? "S1 root" : k}</text>
              <text x={SW[k][0]} y={SW[k][1] + 11} textAnchor="middle" fontSize="10" fill={root ? "var(--primary-fg)" : "var(--muted)"}>{k === "S1" ? "24576" : "32768"}</text>
            </g>
          );
        })}
        {p.ports && [tag(134, 82, "DP", "var(--success)"), tag(96, 126, "RP", "var(--success)"), ...(p.cut ? [] : [tag(206, 82, "DP", "var(--success)"), tag(244, 126, "RP", "var(--success)")])]}
        {p.ports === 2 && [tag(122, 158, "DP", "var(--success)"), p.cut ? tag(218, 158, "RP", "var(--success)") : tag(218, 158, "✕", "var(--danger)")]}
        {p.cut && <text x="236" y="98" textAnchor="middle" fontSize="20" fontWeight="700" fill="var(--danger)">✕</text>}
      </svg>
      <StepText step={s.step} title={p.title} text={p.text} />
      <Controls s={s} />
    </Card>
  );
}

// ---------------------------------------------------------------------------
// VLAN
const V = {
  R: { x: 95, y: 26, name: "Router", vlan: 0 },
  S1: { x: 95, y: 96, name: "Switch 1", vlan: 0 },
  S2: { x: 255, y: 96, name: "Switch 2", vlan: 0 },
  A: { x: 45, y: 170, name: "PC A", vlan: 10 },
  B: { x: 135, y: 170, name: "PC B", vlan: 20 },
  C: { x: 215, y: 170, name: "PC C", vlan: 10 },
  D: { x: 300, y: 170, name: "PC D", vlan: 20 },
};
type VNode = keyof typeof V;
const VLINKS: [VNode, VNode][] = [["R", "S1"], ["S1", "S2"], ["S1", "A"], ["S1", "B"], ["S2", "C"], ["S2", "D"]];
const VLAN: { at: VNode; tag: 0 | 10 | 20; title: string; text: string; flood?: boolean }[] = [
  { at: "A", tag: 0, title: "PC o VLAN neví", text: "PC A pošle obyčejný rámec bez značky. Je zapojený do access portu, který patří do VLAN 10." },
  { at: "S1", tag: 10, title: "Zařazení do VLAN", text: "Switch si podle portu poznamená, že rámec patří do VLAN 10. Pustí ho jen na porty stejné VLAN a na trunk. PC B ve VLAN 20 ho nikdy neuvidí." },
  { at: "S2", tag: 10, title: "Trunk a značka 802.1Q", text: "Po trunku jdou rámce víc VLAN jednou linkou. Aby je druhý switch rozlišil, přidá se do rámce 4bajtová značka 802.1Q s číslem VLAN. Bez značky jde jen nativní VLAN." },
  { at: "C", tag: 0, title: "Doručení", text: "Switch 2 značku odstraní a pošle rámec do access portu ve VLAN 10. PC A a PC C jsou v jedné síti, i když visí na jiném switchi." },
  { at: "S1", tag: 10, flood: true, title: "Broadcast zůstane doma", text: "Každá VLAN je samostatná broadcastová doména. Broadcast z PC A dostane jen PC C. Proto VLAN šetří provoz a zvyšují bezpečnost." },
  { at: "R", tag: 10, title: "Do jiné VLAN jen přes router", text: "PC A chce mluvit s PC B ve VLAN 20. To je jiná síť, takže rámec jde na bránu. Router má na jedné lince podrozhraní pro každou VLAN, říká se tomu router-on-a-stick." },
  { at: "S1", tag: 20, title: "Zpátky s jinou značkou", text: "Router paket směruje do sítě VLAN 20 a pošle ho po stejné lince zpět, tentokrát se značkou 20. Rychlejší řešení je L3 switch, který směruje sám." },
  { at: "B", tag: 0, title: "Hotovo", text: "Switch značku odstraní a rámec dostane PC B. Mezi VLAN se dá na routeru nebo L3 switchi filtrovat pomocí ACL." },
];
const vcolor = (n: number) => (n === 10 ? "var(--secondary)" : n === 20 ? "var(--warning)" : "var(--muted)");

export function VlanLab() {
  const s = useSteps(VLAN.length);
  const p = VLAN[s.step];
  return (
    <Card className="mx-auto max-w-2xl">
      <svg viewBox="0 0 345 204" className="mx-auto w-full max-w-lg" role="img" aria-label={`Rámec je u: ${V[p.at].name}`}>
        {VLINKS.map(([a, b]) => (
          <path key={a + b} d={`M${V[a].x} ${V[a].y} L${V[b].x} ${V[b].y}`} strokeWidth={V[b].vlan ? 3 : 6} stroke={V[b].vlan ? vcolor(V[b].vlan) : "var(--border)"} className={p.flood && ((a === "S1" && b === "S2") || b === "C") ? "flow" : undefined} strokeDasharray={p.flood && ((a === "S1" && b === "S2") || b === "C") ? "8 7" : undefined} />
        ))}
        <text x="175" y="88" textAnchor="middle" fontSize="10.5" fill="var(--muted)">trunk</text>
        <text x="103" y="66" fontSize="10.5" fill="var(--muted)">trunk</text>
        {(Object.keys(V) as VNode[]).map((k) => (
          <g key={k}>
            <rect x={V[k].x - 33} y={V[k].y - 15} width="66" height="30" rx="9" fill="var(--panel-2)" stroke={V[k].vlan ? vcolor(V[k].vlan) : "var(--muted)"} strokeWidth="2" />
            <text x={V[k].x} y={V[k].y + 4} textAnchor="middle" fontSize="11.5" fontWeight="600" fill="var(--text)">{V[k].name}</text>
            {V[k].vlan > 0 && <text x={V[k].x} y={V[k].y + 28} textAnchor="middle" fontSize="10.5" fill="var(--muted)">VLAN {V[k].vlan}</text>}
          </g>
        ))}
        <g className="lab-packet" style={{ transform: `translate(${V[p.at].x + 26}px, ${V[p.at].y - 17}px)` }}>
          <rect x="-11" y="-8" width="22" height="16" rx="4" fill="var(--primary)" />
          {p.tag > 0 && (
            <g key={p.tag} className="tag-in">
              <rect x="9" y="-10" width="24" height="20" rx="5" fill={vcolor(p.tag)} />
              <text x="21" y="4" textAnchor="middle" fontSize="11" fontWeight="700" fill="#101218">{p.tag}</text>
            </g>
          )}
        </g>
      </svg>
      <StepText step={s.step} title={p.title} text={p.text} />
      <Controls s={s} />
    </Card>
  );
}
