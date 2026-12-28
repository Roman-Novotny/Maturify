import { describe, expect, it } from "vitest";
import { assignLanes, formatIp, freshness, journey, labFor, parseIp, shortLabel, subnetOf, timelineX } from "@/lib/visuals";

const DAY = 86_400_000;

describe("vizuály", () => {
  it("krátké popisky", () => {
    expect(shortLabel("PSS 3. Standartní služby (ftp, ssh)")).toBe("PSS 3");
    expect(shortLabel("Speaking: The USA")).toBe("USA");
    expect(shortLabel("Speaking: Housing and Home")).toBe("Housing");
    expect(shortLabel("AVT praktická – Matrix LED")).toBe("Matrix");
    expect(shortLabel("Analytická geometrie")).toBe("Analyti.");
    expect(shortLabel("1984")).toBe("1984");
  });
  it("bublina vysychá až po termínu opakování", () => {
    const now = Date.now();
    expect(freshness(null, now)).toBe(1);
    expect(freshness(new Date(now + DAY).toISOString(), now)).toBe(1);
    expect(freshness(new Date(now - 7 * DAY).toISOString(), now)).toBeCloseTo(0.75);
    expect(freshness(new Date(now - 90 * DAY).toISOString(), now)).toBe(0.25);
  });
  it("cesta k maturitě", () => {
    const j = journey({ studied: 10, total: 100, start: 0, exam: 100 * DAY, now: 30 * DAY });
    expect(j).toMatchObject({ me: 0.1, ghost: 0.3, behind: 20 });
    expect(j.perWeek).toBeCloseTo(9);
    expect(journey({ studied: 0, total: 0, start: 5, exam: 5, now: 5 }).me).toBe(0);
  });
  it("osa je spojitá a štítky se nepřekrývají", () => {
    expect(timelineX(1700)).toBe(300);
    expect(timelineX(1820)).toBe(420);
    expect(timelineX(1821)).toBe(434);
    expect(assignLanes([0, 50, 120, 130], 100)).toEqual([0, 1, 0, 1].map((v, i) => (i === 3 ? 2 : v)));
  });
  it("podsítě", () => {
    const s = subnetOf(parseIp("192.168.1.77")!, 26);
    expect([s.network, s.first, s.last, s.broadcast, s.mask].map(formatIp)).toEqual([
      "192.168.1.64", "192.168.1.65", "192.168.1.126", "192.168.1.127", "255.255.255.192",
    ]);
    expect(s.hosts).toBe(62);
    expect(formatIp(subnetOf(parseIp("10.1.2.3")!, 8).network)).toBe("10.0.0.0");
    expect(parseIp("256.1.1.1")).toBeNull();
    expect(parseIp("1.2.3")).toBeNull();
  });
  it("schéma k tématu", () => {
    expect(labFor("PSS 9. DHCPv4 – přidělování adres uzlům, popis činnosti")).toBe("dhcp");
    expect(labFor("PSS 10. SLAAC, DHCPv6 – přidělování adres uzlům, popis činnosti")).toBeNull();
    expect(labFor("Procvičování: IPv4 adresace a podsítě")).toBe("podsite");
    expect(labFor("PSS 11. Router – popis funkce")).toBe("paket");
    expect(labFor("PSS 2. Referenční model ISO/OSI vs. TCP/IP – popis")).toBe("osi");
    expect(labFor("PSS 4. Adresace v sítích – MAC, IP, DNS; techniky")).toBe("dns");
    expect(labFor("PSS 18. Bezpečnost a rychlost dat – RAID, SAN, NAS")).toBe("raid");
    expect(labFor("PSS 21. VLAN – popis, routování mezi VLAN – řešení")).toBe("vlan");
    expect(labFor("PSS 23. Konfigurace zabezpečení switche – zmírnění útoků na VLAN, ARP, DHCP, STP")).toBeNull();
    expect(labFor("SPI 13. Základy počítačů, von Neumanova a Harvardská teorie, číselné soustavy")).toBe("soustavy");
    expect(labFor("SPI 12. Regulace a stabilita")).toBe("regulace");
    expect(labFor("AVT praktická – Regulátor napětí")).toBeNull();
    expect(labFor("Planimetrie")).toBeNull();
  });
});
