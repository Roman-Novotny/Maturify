import type { CSSProperties, ReactNode } from "react";
import Link from "next/link";
import { ChevronRight, History, Layers, Network, Shapes, BookOpen } from "lucide-react";
import { pct, plural } from "@/lib/utils";
import { TaskDeck, type DeckTask } from "./task-deck";

const Fact = ({ href, children }: { href: string; children: ReactNode }) => <Link href={href} className="fact">{children}</Link>;

/** Hlavní obrazovka vzhledu Karty: jeden úkol přes celou kartu, pak věta o tom, jak na tom jsi, a předměty. */
export function PopHome(props: {
  name: string;
  /** Mění se jen s novým plánem, ne s odškrtnutím – balíček si drží pořadí i „Vrátit“. */
  deckKey: string;
  tasks: DeckTask[];
  doneCount: number;
  minutes: number;
  goal: number;
  streak: number;
  exam: { label: string; days: number } | null;
  dueCards: number;
  book: { slug: string; title: string; pos: number } | null;
  subjects: { id: string; name: string; color: string; readiness: number; studied: number; total: number }[];
}) {
  const { name, minutes, goal, streak, exam, dueCards, book } = props;
  return (
    <div className="pop-home">
      <section aria-label="Dnešní úkoly">
        <h1 className="mb-5">{name ? `Ahoj, ${name}` : "Ahoj"}</h1>
        <TaskDeck key={props.deckKey} tasks={props.tasks} doneCount={props.doneCount} />
      </section>

      <div className="min-w-0 space-y-10">
        <p className="font-display text-[1.7rem] leading-[1.25] font-bold text-balance">
          {exam ? (
            <>Do zkoušky {plural(exam.days, ["zbývá", "zbývají", "zbývá"])} <Fact href="/settings">{exam.days} {plural(exam.days, ["den", "dny", "dní"])}</Fact>. </>
          ) : (
            <><Fact href="/settings">Přidej termín zkoušky</Fact> a budu ti počítat dny. </>
          )}
          Dnes máš za sebou <Fact href="/focus">{minutes}{goal ? ` z ${goal}` : ""} minut</Fact>
          {streak > 0 && <> a učíš se <Fact href="/stats">{streak} {plural(streak, ["den", "dny", "dní"])} v kuse</Fact></>}.
        </p>

        <section aria-labelledby="pop-subjects">
          <h2 id="pop-subjects" className="mb-3 text-xl font-bold">Jak na tom jsi</h2>
          <ul className="space-y-2">
            {props.subjects.map((s) => (
              <li key={s.id}>
                <Link href={`/subjects/${s.id}`} className="band" style={{ "--c": s.color, "--p": `${Math.max(3, s.readiness * 100)}%` } as CSSProperties}>
                  <span className="font-display text-xl font-bold">{s.name}</span>
                  <span className="text-right leading-tight font-semibold">
                    {pct(s.readiness)}
                    <span className="block text-sm font-normal">{s.studied} z {s.total} témat</span>
                  </span>
                </Link>
              </li>
            ))}
          </ul>
        </section>

        <ul className="pop-links">
          {dueCards > 0 && (
            <li><Link href="/review"><Layers size={22} /><span><b>{dueCards}</b> {plural(dueCards, ["kartička čeká", "kartičky čekají", "kartiček čeká"])}</span><ChevronRight size={20} /></Link></li>
          )}
          {book && (
            <li><Link href={`/books/${book.slug}/read`}><BookOpen size={22} /><span>Číst dál <b>{book.title}</b>, jsi na {pct(book.pos)}</span><ChevronRight size={20} /></Link></li>
          )}
          <li><Link href="/map"><Shapes size={22} /><span>Mapa znalostí</span><ChevronRight size={20} /></Link></li>
          <li><Link href="/lab"><Network size={22} /><span>Schémata k PSS a SPI</span><ChevronRight size={20} /></Link></li>
          <li><Link href="/books/osa"><History size={22} /><span>Časová osa literatury</span><ChevronRight size={20} /></Link></li>
        </ul>
      </div>
    </div>
  );
}
