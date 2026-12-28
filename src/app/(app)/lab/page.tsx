import type { Metadata } from "next";
import type { ComponentType } from "react";
import Link from "next/link";
import { ArrowLeftRight, Binary, ChevronLeft, CircuitBoard, Cpu, GitFork, Globe, Grid2x2, HardDrive, Handshake, Layers, Network, Route, Thermometer, type LucideIcon } from "lucide-react";
import { PageHeader } from "@/components/ui";
import type { LabId } from "@/lib/visuals";
import { GatesLab, NumbersLab, PidLab, PipelineLab, RaidLab } from "./hw-labs";
import { DhcpLab, DnsLab, TcpLab } from "./ladders";
import { OsiLab, StpLab, VlanLab } from "./net-labs";
import { PacketLab } from "./packet-lab";
import { SubnetLab } from "./subnet-lab";

type Lab = { title: string; text: string; icon: LucideIcon; view: ComponentType };
const LABS: Record<LabId, Lab> = {
  osi: { title: "Model OSI", text: "Jak se data balí a rozbalují ve vrstvách", icon: Layers, view: OsiLab },
  paket: { title: "Cesta paketu", text: "Z PC přes switch a router až na server", icon: Route, view: PacketLab },
  tcp: { title: "TCP spojení", text: "Navázání, potvrzování a ukončení", icon: Handshake, view: TcpLab },
  dns: { title: "DNS", text: "Jak se z názvu webu stane IP adresa", icon: Globe, view: DnsLab },
  dhcp: { title: "DHCP", text: "Jak počítač dostane adresu", icon: ArrowLeftRight, view: DhcpLab },
  podsite: { title: "Podsítě", text: "Rozděl síť a najdi rozsah hostů", icon: Grid2x2, view: SubnetLab },
  vlan: { title: "VLAN a trunk", text: "Značky 802.1Q a směrování mezi VLAN", icon: Network, view: VlanLab },
  stp: { title: "Spanning Tree", text: "Volba kořene a zablokování smyčky", icon: GitFork, view: StpLab },
  raid: { title: "RAID", text: "Vyřaď disk a zjisti, jestli data přežijí", icon: HardDrive, view: RaidLab },
  pipeline: { title: "Pipelining", text: "Proč procesor stihne víc instrukcí", icon: Cpu, view: PipelineLab },
  soustavy: { title: "Číselné soustavy", text: "Přepínej bity mezi dvojkovou, desítkovou a šestnáctkovou", icon: Binary, view: NumbersLab },
  hradla: { title: "Logická hradla", text: "Vstupy, výstup a pravdivostní tabulka", icon: CircuitBoard, view: GatesLab },
  regulace: { title: "PID regulace", text: "Vylaď P, I a D, ať teplota nekmitá", icon: Thermometer, view: PidLab },
};
const GROUPS: { name: string; ids: LabId[] }[] = [
  { name: "Sítě", ids: ["osi", "paket", "tcp", "dns", "dhcp", "podsite", "vlan", "stp"] },
  { name: "Počítače", ids: ["raid", "pipeline", "soustavy"] },
  { name: "Elektronika a automatizace", ids: ["hradla", "regulace"] },
];
const pick = (s: unknown) => (typeof s === "string" && Object.hasOwn(LABS, s) ? LABS[s as LabId] : null);

export async function generateMetadata({ searchParams }: PageProps<"/lab">): Promise<Metadata> {
  return { title: pick((await searchParams).s)?.title ?? "Schémata" };
}

export default async function LabPage({ searchParams }: PageProps<"/lab">) {
  const lab = pick((await searchParams).s);
  if (lab)
    return (
      <div key={lab.title} className="animate-in">
        <Link href="/lab" className="mb-4 inline-flex items-center gap-1 text-sm text-muted hover:text-text"><ChevronLeft size={16} /> Schémata</Link>
        <PageHeader title={lab.title} subtitle={lab.text} />
        <lab.view />
      </div>
    );
  return (
    <div className="animate-in space-y-6">
      <PageHeader title="Schémata" subtitle="Interaktivní schémata k ústní z PSS a SPI. Krokuj je, nebo si s nimi hraj." />
      {GROUPS.map((g) => (
        <section key={g.name}>
          <h2 className="mb-3 font-semibold">{g.name}</h2>
          <div className="grid gap-3 min-[560px]:grid-cols-2 xl:grid-cols-3">
            {g.ids.map((id) => {
              const { title, text, icon: Icon } = LABS[id];
              return (
                <Link key={id} href={`/lab?s=${id}`} className="flex items-center gap-4 rounded-2xl border border-border bg-panel p-4 hover:border-primary/50">
                  <span className="grid size-11 shrink-0 place-items-center rounded-xl bg-primary/15 text-primary"><Icon size={22} /></span>
                  <span className="min-w-0"><span className="block font-medium">{title}</span><span className="block text-sm text-muted">{text}</span></span>
                </Link>
              );
            })}
          </div>
        </section>
      ))}
    </div>
  );
}
