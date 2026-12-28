"use client";

import { Card } from "@/components/ui";
import { cn } from "@/lib/utils";
import { Controls, StepText, useSteps } from "./steps";

// ---------------------------------------------------------------------------
const NODES = [
  { x: 36, name: "PC", ip: "192.168.1.10" },
  { x: 130, name: "Switch", ip: "" },
  { x: 224, name: "Router", ip: "192.168.1.1" },
  { x: 318, name: "Server", ip: "203.0.113.5" },
];
type Header = { macFrom: string; macTo: string; ipFrom: string; ipTo: string; ttl: string };
const OUT: Header = { macFrom: "PC", macTo: "Router (LAN)", ipFrom: "192.168.1.10", ipTo: "203.0.113.5", ttl: "64" };
const WAN: Header = { macFrom: "Router (WAN)", macTo: "další router", ipFrom: "198.51.100.7", ipTo: "203.0.113.5", ttl: "63" };
const BACK: Header = { macFrom: "předchozí router", macTo: "Router (WAN)", ipFrom: "203.0.113.5", ipTo: "198.51.100.7", ttl: "62" };
const HOME: Header = { macFrom: "Router (LAN)", macTo: "PC", ipFrom: "203.0.113.5", ipTo: "192.168.1.10", ttl: "61" };

const PACKET: { at: number; title: string; text: string; head: Header | null; flood?: boolean }[] = [
  { at: 0, title: "Je cíl v mojí síti?", text: "PC porovná cílovou IP se svou maskou /24. Server 203.0.113.5 je v jiné síti, takže paket musí jít přes výchozí bránu, tedy router 192.168.1.1.", head: null },
  { at: 1, title: "ARP: kdo má 192.168.1.1?", text: "PC zná IP brány, ale ne její MAC adresu. Pošle ARP dotaz jako broadcast (FF:FF:FF:FF:FF:FF) a switch ho rozešle všemi porty kromě toho, odkud přišel. Router odpoví svou MAC.", head: null, flood: true },
  { at: 0, title: "Zapouzdření", text: "Data se zabalí do segmentu (porty), paketu (IP adresy) a rámce (MAC adresy). Cílová IP je server, ale cílová MAC je router. Tohle se u maturity plete nejčastěji.", head: OUT },
  { at: 1, title: "Switch přepíná podle MAC", text: "Switch pracuje na 2. vrstvě. Najde cílovou MAC ve své tabulce a pošle rámec jen do portu, kde je router. V rámci ani paketu nic nemění.", head: OUT },
  { at: 2, title: "Router směruje podle IP", text: "Router rámec rozbalí, sníží TTL o 1 a ve směrovací tabulce najde nejdelší shodu. Cílová síť v ní konkrétně není, použije se výchozí cesta 0.0.0.0/0. NAT přepíše soukromou adresu na veřejnou.", head: { ...WAN, macTo: "–", macFrom: "–" } },
  { at: 3, title: "Nový rámec na každém úseku", text: "Paket se zabalí do nového rámce pro další úsek. IP adresy zůstávají až do cíle, MAC adresy se mění na každém routeru. Schéma ukazuje jen jeden, na internetu jich bývá víc a každý ubere z TTL.", head: WAN },
  { at: 2, title: "Odpověď na veřejnou adresu", text: "Server odpoví na 198.51.100.7, o soukromé adrese PC neví. Router najde záznam v NAT tabulce podle portu a přepíše cíl zpět na 192.168.1.10. TTL odpovědi je tu zjednodušené.", head: BACK },
  { at: 0, title: "Doručeno", text: "Router zabalí paket do rámce s MAC adresou PC a switch ho pošle do správného portu. PC vrstvy zase rozbalí a data předá aplikaci.", head: HOME },
];

export function PacketLab() {
  const s = useSteps(PACKET.length);
  const p = PACKET[s.step];
  const prev = PACKET[s.step - 1]?.head;
  const rows: [string, keyof Header][] = [["MAC zdroj", "macFrom"], ["MAC cíl", "macTo"], ["IP zdroj", "ipFrom"], ["IP cíl", "ipTo"], ["TTL", "ttl"]];
  return (
    <div className="grid gap-4 lg:grid-cols-[1.4fr_1fr]">
      <Card>
        <svg viewBox="0 0 354 130" className="w-full" role="img" aria-label={`Paket je u: ${NODES[p.at].name}`}>
          <path d="M36 60 H318" stroke="var(--border)" strokeWidth="3" />
          <text x="271" y="50" textAnchor="middle" fontSize="10.5" fill="var(--muted)">internet</text>
          {p.flood && [0, 1, 2].map((i) => <circle key={i} cx="130" cy="60" r="20" fill="none" stroke="var(--warning)" strokeWidth="2" className="ping" style={{ animationDelay: `${i * 0.5}s` }} />)}
          {NODES.map((n, i) => (
            <g key={n.name}>
              <rect x={n.x - 24} y="42" width="48" height="36" rx="9" fill="var(--panel-2)" stroke={i === p.at ? "var(--primary)" : "var(--border)"} strokeWidth="2" />
              <text x={n.x} y="64" textAnchor="middle" fontSize="11" fontWeight="600" fill="var(--text)">{n.name}</text>
              <text x={n.x} y="95" textAnchor="middle" fontSize="10.5" fill="var(--muted)">{n.ip}</text>
            </g>
          ))}
          <g className="lab-packet" style={{ transform: `translate(${NODES[p.at].x}px, 28px)` }}>
            <rect x="-13" y="-9" width="26" height="18" rx="4" fill={p.flood ? "var(--warning)" : "var(--primary)"} />
            <path d="M-13 -7 L0 3 L13 -7" fill="none" stroke="var(--bg)" strokeWidth="1.6" />
          </g>
        </svg>
        <StepText step={s.step} title={p.title} text={p.text} />
        <Controls s={s} />
      </Card>
      <Card>
        <h2 className="mb-3 font-semibold">Co je v hlavičkách</h2>
        <dl className="space-y-1.5 text-sm">
          {rows.map(([label, k]) => {
            const changed = Boolean(p.head && prev && p.head[k] !== "–" && p.head[k] !== prev[k]);
            return (
              <div key={label} className={cn("flex justify-between gap-3 rounded-lg px-2 py-1.5", changed && "bg-warning/20")}>
                <dt className="text-muted">{label}</dt>
                <dd className="text-right font-medium tabular-nums">{p.head?.[k] ?? "–"}</dd>
              </div>
            );
          })}
        </dl>
        <p className="mt-3 text-xs text-muted">Zvýrazněné se změnilo proti předchozímu kroku.</p>
      </Card>
    </div>
  );
}

