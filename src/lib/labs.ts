// Výpočty za interaktivními schématy (čisté funkce, s testy).

export type RaidLevel = 0 | 1 | 5 | 6 | 10;
export const RAID_DISKS: Record<RaidLevel, number> = { 0: 4, 1: 2, 5: 4, 6: 4, 10: 4 };

/** Rozložení bloků: řádek = pruh, sloupec = disk. P a Q jsou parity. */
export function raidLayout(level: RaidLevel, rows = 4): string[][] {
  const n = RAID_DISKS[level];
  let block = 1;
  return Array.from({ length: rows }, (_, r) => {
    const row = Array<string>(n).fill("");
    if (level === 1) return row.fill(`A${block++}`);
    if (level === 10) {
      const [a, b] = [`A${block++}`, `A${block++}`];
      return [a, a, b, b];
    }
    if (level === 5 || level === 6) {
      const p = (n - 1 - (r % n) + n) % n;
      row[p] = "P";
      if (level === 6) row[(p + 1) % n] = "Q";
    }
    return row.map((c) => c || `A${block++}`);
  });
}

/** Přežijí data výpadek těchto disků? */
export function raidSurvives(level: RaidLevel, failed: number[]) {
  const f = new Set(failed);
  if (level === 0) return f.size === 0;
  if (level === 1) return f.size < 2;
  if (level === 5) return f.size <= 1;
  if (level === 6) return f.size <= 2;
  return !(f.has(0) && f.has(1)) && !(f.has(2) && f.has(3));
}

/** Podíl kapacity, který zbude na data. */
export const raidUsable = (level: RaidLevel) => ({ 0: 1, 1: 1 / 2, 5: 3 / 4, 6: 2 / 4, 10: 1 / 2 })[level];

export const GATES = {
  AND: { rule: "1 jen když jsou oba vstupy 1", expr: "A · B", fn: (a: number, b: number) => a & b },
  OR: { rule: "1 když je aspoň jeden vstup 1", expr: "A + B", fn: (a: number, b: number) => a | b },
  NOT: { rule: "obrátí vstup", expr: "Ā", fn: (a: number) => 1 - a },
  NAND: { rule: "negovaný AND, 0 jen když jsou oba vstupy 1", expr: "¬(A · B)", fn: (a: number, b: number) => 1 - (a & b) },
  NOR: { rule: "negovaný OR, 1 jen když jsou oba vstupy 0", expr: "¬(A + B)", fn: (a: number, b: number) => 1 - (a | b) },
  XOR: { rule: "1 když se vstupy liší", expr: "A ⊕ B", fn: (a: number, b: number) => a ^ b },
  XNOR: { rule: "1 když jsou vstupy stejné", expr: "¬(A ⊕ B)", fn: (a: number, b: number) => 1 - (a ^ b) },
} satisfies Record<string, { rule: string; expr: string; fn: (a: number, b: number) => number }>;
export type Gate = keyof typeof GATES;

export const STAGES = ["IF", "ID", "EX", "MEM", "WB"] as const;

/** V kterém taktu (od 1) je instrukce v dané fázi. Hazard: 2. instrukce čeká na výsledek první. */
export function pipelineChart(count: number, { pipelined, hazard }: { pipelined: boolean; hazard: boolean }) {
  return Array.from({ length: count }, (_, i) => {
    if (!pipelined) return STAGES.map((_s, k) => i * 5 + k + 1);
    const wait = hazard ? 2 : 0;
    if (i === 0) return [1, 2, 3, 4, 5];
    if (i === 1) return [2, 3 + wait, 4 + wait, 5 + wait, 6 + wait];
    return STAGES.map((_s, k) => i + wait + k + 1);
  });
}

/** Ohřev na 60 °C z 20 °C: dva setrvačné členy za sebou, výkon 0–100 %, integrátor se zastaví na mezích. */
export function simulatePid(kp: number, ki: number, kd: number, steps = 240) {
  const target = 60;
  const ambient = 20;
  const dt = 0.5;
  let heater = ambient;
  let temp = ambient;
  let integral = 0;
  let last = temp;
  const out = [temp];
  for (let i = 1; i < steps; i++) {
    const e = target - temp;
    const raw = kp * e + ki * (integral + e * dt) - (kd * (temp - last)) / dt;
    const u = Math.max(0, Math.min(100, raw));
    if (raw === u) integral += e * dt;
    last = temp;
    heater += ((ambient + u * 0.8 - heater) / 8) * dt;
    temp += ((heater - temp) / 6) * dt;
    out.push(temp);
  }
  const tail = out.slice(-20);
  return {
    curve: out,
    target,
    overshoot: Math.max(0, Math.max(...out) - target),
    error: target - tail.reduce((a, b) => a + b, 0) / tail.length,
    swing: Math.max(...tail) - Math.min(...tail),
  };
}
