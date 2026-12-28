import { describe, expect, it } from "vitest";
import { GATES, pipelineChart, raidLayout, raidSurvives, simulatePid, type RaidLevel } from "@/lib/labs";

describe("schémata", () => {
  it("RAID 5 má v každém pruhu jednu paritu a střídá disky", () => {
    const l = raidLayout(5);
    expect(l.every((r) => r.filter((c) => c === "P").length === 1)).toBe(true);
    expect(new Set(l.map((r) => r.indexOf("P"))).size).toBe(4);
    expect(l.flat().filter((c) => c.startsWith("A")).length).toBe(12);
  });
  it("RAID 6 má P i Q, RAID 10 zrcadlí dvojice", () => {
    expect(raidLayout(6).every((r) => r.includes("P") && r.includes("Q"))).toBe(true);
    expect(raidLayout(10)[0]).toEqual(["A1", "A1", "A2", "A2"]);
  });
  it("výpadky disků", () => {
    const t = (l: RaidLevel, f: number[]) => raidSurvives(l, f);
    expect([t(0, [1]), t(1, [0]), t(1, [0, 1]), t(5, [2]), t(5, [1, 2]), t(6, [0, 3]), t(6, [0, 1, 3])]).toEqual([false, true, false, true, false, true, false]);
    expect([t(10, [0, 2]), t(10, [0, 1])]).toEqual([true, false]);
  });
  it("hradla", () => {
    const row = (g: keyof typeof GATES) => [[0, 0], [0, 1], [1, 0], [1, 1]].map(([a, b]) => GATES[g].fn(a, b)).join("");
    expect([row("AND"), row("OR"), row("NAND"), row("NOR"), row("XOR"), row("XNOR"), row("NOT")]).toEqual(["0001", "0111", "1110", "1000", "0110", "1001", "1100"]);
  });
  it("pipeline: 25, 9 a 11 taktů, v jedné fázi je vždy jen jedna instrukce", () => {
    const end = (p: boolean, h: boolean) => Math.max(...pipelineChart(5, { pipelined: p, hazard: h }).flat());
    expect([end(false, false), end(true, false), end(true, true)]).toEqual([25, 9, 11]);
    for (const h of [false, true]) {
      const c = pipelineChart(5, { pipelined: true, hazard: h });
      for (let k = 0; k < 5; k++) expect(new Set(c.map((r) => r[k])).size).toBe(5);
    }
  });
  it("regulace: P nechá odchylku, I ji odstraní, přehnané I rozkmitá", () => {
    expect(simulatePid(4, 0, 0).error).toBeGreaterThan(5);
    expect(Math.abs(simulatePid(4, 0.25, 0).error)).toBeLessThan(1);
    expect(simulatePid(4, 0.25, 12).overshoot).toBeLessThan(simulatePid(4, 0.25, 0).overshoot + 0.01);
    expect(simulatePid(4, 2.5, 0).overshoot).toBeGreaterThan(simulatePid(4, 0.25, 0).overshoot);
  });
});
