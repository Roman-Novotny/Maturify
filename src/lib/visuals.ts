// Čistá logika pro vizuály: mapa znalostí, cesta k maturitě, časová osa a síťová schémata.

const DAY = 86_400_000;

/** Krátký popisek do bubliny: „PSS 3“, „Planim.“, „Housing“. */
export function shortLabel(title: string, max = 8) {
  const code = title.match(/^([A-ZÁ-Ž]{2,4}) (\d+)\./);
  if (code) return `${code[1]} ${code[2]}`;
  const rest = title.replace(/^(Speaking|Grammar|Procvičování|[\wá-ž/ ]+ praktická)\s*[:–-]\s*/i, "");
  const words = rest.split(/[\s,–-]+/).filter(Boolean);
  const word = words.find((w) => (w.length > 3 && !/^with$/i.test(w)) || /^\d+$/.test(w) || /^[A-ZÁ-Ž]{2,}$/.test(w)) ?? words[0] ?? title;
  return word.length > max ? `${word.slice(0, max - 1)}.` : word;
}

/** Vysychání: 1 = čerstvé, klesá až po termínu opakování (za 3 týdny po termínu na 0,25). */
export function freshness(nextReviewAt: string | null, now = Date.now()) {
  if (!nextReviewAt) return 1;
  const late = (now - new Date(nextReviewAt).getTime()) / DAY;
  return late <= 0 ? 1 : Math.max(0.25, 1 - (late / 21) * 0.75);
}

/** Cesta k maturitě: ty podle procvičených témat, „duch“ podle uplynulého času (rovnoměrné tempo). */
export function journey({ studied, total, start, exam, now }: { studied: number; total: number; start: number; exam: number; now: number }) {
  const me = total ? studied / total : 0;
  const ghost = exam > start ? Math.max(0, Math.min(1, (now - start) / (exam - start))) : 1;
  const weeks = Math.max((exam - now) / DAY, 1) / 7;
  return { me, ghost, behind: Math.round(ghost * total) - studied, perWeek: (total - studied) / Math.max(weeks, 1) };
}

// ---------------------------------------------------------------------------
// Časová osa: 1700–1820 je zkrácené, žádné dílo ze seznamu tam není.
export function timelineX(year: number) {
  if (year <= 1700) return (year - 1650) * 6;
  if (year <= 1820) return 300 + (year - 1700);
  return 420 + (year - 1820) * 14;
}

/** Rozmístí štítky do řad, aby se nepřekrývaly. */
export function assignLanes(xs: number[], width: number) {
  const ends: number[] = [];
  return xs.map((x) => {
    let lane = ends.findIndex((e) => e <= x);
    if (lane < 0) lane = ends.length;
    ends[lane] = x + width;
    return lane;
  });
}

// ---------------------------------------------------------------------------
// IPv4
export function parseIp(ip: string) {
  const parts = ip.trim().split(".");
  if (parts.length !== 4 || parts.some((p) => !/^\d{1,3}$/.test(p) || Number(p) > 255)) return null;
  return parts.reduce((a, p) => a * 256 + Number(p), 0);
}
export const formatIp = (n: number) => [24, 16, 8, 0].map((s) => Math.floor(n / 2 ** s) % 256).join(".");

export function subnetOf(ip: number, prefix: number) {
  const size = 2 ** (32 - prefix);
  const network = Math.floor(ip / size) * size;
  const broadcast = network + size - 1;
  return { size, network, broadcast, first: network + 1, last: broadcast - 1, hosts: size - 2, mask: 2 ** 32 - size };
}

// ---------------------------------------------------------------------------
export type LabId =
  | "osi" | "paket" | "tcp" | "dns" | "dhcp" | "podsite" | "vlan" | "stp"
  | "raid" | "pipeline" | "soustavy" | "hradla" | "regulace";

// Od nejkonkrétnějšího; první shoda vyhrává.
const LAB_TOPICS: [RegExp, LabId][] = [
  [/podsít/i, "podsite"],
  [/DHCP(v4| -)/, "dhcp"],
  [/Referenční model|Model OSI/i, "osi"],
  [/Spanning Tree/i, "stp"],
  [/VLAN –|VLAN a STP|VLANy/, "vlan"],
  [/\bDNS\b/, "dns"],
  [/\bRAID\b/, "raid"],
  [/Porty a síťové služby/i, "tcp"],
  [/číselné soustavy/i, "soustavy"],
  [/pipelining|činnost procesoru/i, "pipeline"],
  [/Číslicová technika|Logické obvody|Minimalizace funkcí/i, "hradla"],
  [/\bRegulace\b/i, "regulace"],
  [/^PSS \d+\. (Router|Switch|Aktivní prvky)|Směrování/i, "paket"],
];

/** Které schéma patří k tématu (podle názvu). */
export function labFor(title: string): LabId | null {
  return LAB_TOPICS.find(([re]) => re.test(title))?.[1] ?? null;
}
