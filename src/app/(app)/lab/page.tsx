import type { Metadata } from "next";
import Link from "next/link";
import { PageHeader } from "@/components/ui";
import type { LabId } from "@/lib/visuals";
import { cn } from "@/lib/utils";
import { DhcpLab, PacketLab } from "./step-labs";
import { SubnetLab } from "./subnet-lab";

export const metadata: Metadata = { title: "Schémata" };

const LABS: { id: LabId; label: string }[] = [
  { id: "paket", label: "Cesta paketu" },
  { id: "dhcp", label: "DHCP" },
  { id: "podsite", label: "Podsítě" },
];

export default async function LabPage({ searchParams }: PageProps<"/lab">) {
  const { s } = await searchParams;
  const lab = LABS.find((l) => l.id === s)?.id ?? "paket";
  return (
    <div className="animate-in">
      <PageHeader title="Schémata" subtitle="Sítě krok po kroku. Hodí se k PSS u ústní." />
      <nav className="mb-5 flex gap-1 overflow-x-auto border-b border-border" aria-label="Schéma">
        {LABS.map((l) => (
          <Link key={l.id} href={`/lab?s=${l.id}`} scroll={false} aria-current={lab === l.id ? "page" : undefined}
            className={cn("-mb-px border-b-2 px-3 py-2 text-sm font-medium whitespace-nowrap", lab === l.id ? "border-primary" : "border-transparent text-muted hover:text-text")}>
            {l.label}
          </Link>
        ))}
      </nav>
      {lab === "paket" && <PacketLab />}
      {lab === "dhcp" && <DhcpLab />}
      {lab === "podsite" && <SubnetLab />}
    </div>
  );
}
