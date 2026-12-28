import type { Metadata } from "next";
import { PageHeader } from "@/components/ui";
import { getSubjects } from "@/lib/dal";
import { FocusTimer } from "./focus-timer";

export const metadata: Metadata = { title: "Soustředění" };

export default async function FocusPage() {
  const subjects = await getSubjects();
  return (
    <div className="animate-in">
      <PageHeader title="Soustředění" subtitle="Vyber si čas a předmět. Nádoba se plní, jak se učíš, a minuty se zapíšou do statistik." />
      <FocusTimer subjects={subjects.map(({ id, name, color }) => ({ id, name, color }))} />
    </div>
  );
}
