"use client";

import { useRef, useState, useTransition, type CSSProperties, type PointerEvent } from "react";
import Link from "next/link";
import { Check, Undo2 } from "lucide-react";
import { toggleTask } from "@/app/(app)/actions";
import { motionOff } from "@/components/juice";
import { Button, buttonClass } from "@/components/ui";
import { cn, plural } from "@/lib/utils";

export type DeckTask = { id: string; title: string; minutes: number; subject: string; color: string; href: string };

const THROW = 110;

/** Krátký název přes celou kartu, dlouhý menší; dlouhá slova se nesmí lámat. */
function titleSize(title: string) {
  const word = Math.max(...title.split(/\s+/).map((w) => w.length));
  if (title.length > 90) return "line-clamp-6 text-2xl leading-tight";
  if (title.length > 40 || word > 11) return "line-clamp-5 text-[2.1rem] leading-[1.05] sm:text-4xl";
  return "text-5xl leading-[0.95]";
}

/** Dnešní úkoly jako balíček. Doprava = hotovo, doleva = až potom. Totéž umí tlačítka pod ním. */
export function TaskDeck({ tasks, doneCount }: { tasks: DeckTask[]; doneCount: number }) {
  const [order, setOrder] = useState(tasks);
  const [finished, setFinished] = useState<DeckTask[]>([]);
  const [error, setError] = useState("");
  const [out, setOut] = useState<{ id: string; dir: 1 | -1 } | null>(null);
  const [, start] = useTransition();
  const card = useRef<HTMLDivElement>(null);
  const drag = useRef<{ x: number; y: number; t: number; dx: number; on: boolean } | null>(null);
  const top = order[0];

  function send(task: DeckTask, done: boolean) {
    const form = new FormData();
    form.set("id", task.id);
    form.set("done", String(done));
    start(async () => {
      try {
        await toggleTask(form);
        setError("");
      } catch {
        // Neuložilo se: vrátit kartu tam, kde byla.
        setError("Nepodařilo se to uložit. Zkontroluj připojení a zkus to znovu.");
        if (done) {
          setFinished((f) => f.filter((t) => t.id !== task.id));
          setOrder((o) => [task, ...o.filter((t) => t.id !== task.id)]);
        }
      }
    });
  }

  function leave(dir: 1 | -1) {
    if (!top || out || (dir < 0 && order.length < 2)) return place(0);
    setOut({ id: top.id, dir });
    setTimeout(() => {
      setOut(null);
      setOrder((o) => (dir > 0 ? o.slice(1) : [...o.slice(1), o[0]]));
      if (dir > 0) {
        setFinished((f) => [...f, top]);
        send(top, true);
      }
    }, motionOff() ? 0 : 260);
  }

  function undo() {
    const last = finished.at(-1);
    if (!last) return;
    setFinished((f) => f.slice(0, -1));
    setOrder((o) => [last, ...o]);
    send(last, false);
  }

  function place(dx: number) {
    const el = card.current;
    if (!el) return;
    el.style.setProperty("--dx", `${dx}px`);
    el.style.setProperty("--turn", `${dx / 22}deg`);
    el.dataset.hint = dx > 40 ? "done" : dx < -40 ? "later" : "";
  }
  function down(e: PointerEvent) {
    if (out || e.button !== 0) return;
    drag.current = { x: e.clientX, y: e.clientY, t: e.timeStamp, dx: 0, on: false };
  }
  function move(e: PointerEvent) {
    const d = drag.current;
    if (!d) return;
    d.dx = e.clientX - d.x;
    if (!d.on && Math.abs(d.dx) > 8) {
      d.on = true;
      card.current?.setPointerCapture(e.pointerId);
      card.current?.classList.add("deck-drag");
    }
    if (d.on) place(d.dx);
  }
  function up(e: PointerEvent) {
    const d = drag.current;
    drag.current = null;
    card.current?.classList.remove("deck-drag");
    if (!d?.on) return;
    const speed = Math.abs(d.dx) / Math.max(1, e.timeStamp - d.t);
    if (Math.abs(d.dx) > THROW || (speed > 0.6 && Math.abs(d.dx) > 40)) leave(d.dx > 0 ? 1 : -1);
    else place(0);
  }

  const doneTotal = doneCount + finished.length;
  if (!top)
    return (
      <div className="deck-empty">
        <p className="font-display text-4xl leading-none font-extrabold">{doneTotal ? "Na dnes máš hotovo." : "Na dnešek není nic v plánu."}</p>
        <div className="mt-6 flex flex-wrap gap-2">
          <Link href="/focus" className={buttonClass()}>Učit se dál</Link>
          <Link href="/plan" className={buttonClass({ variant: "secondary" })}>Otevřít plán</Link>
          {finished.length > 0 && <Button variant="ghost" onClick={undo}><Undo2 size={16} /> Vrátit poslední</Button>}
        </div>
      </div>
    );

  return (
    <div>
      <div className="deck">
        {order.slice(0, 3).map((t, i) => (
          <div
            key={t.id}
            ref={i === 0 ? card : undefined}
            aria-hidden={i > 0}
            inert={i > 0}
            className={cn("deck-card", out?.id === t.id && (out.dir > 0 ? "deck-right" : "deck-left"))}
            style={{ "--c": t.color, "--i": out ? Math.max(0, i - 1) : i, zIndex: 3 - i } as CSSProperties}
            onPointerDown={i === 0 ? down : undefined}
            onPointerMove={i === 0 ? move : undefined}
            onPointerUp={i === 0 ? up : undefined}
            onPointerCancel={i === 0 ? () => { drag.current = null; card.current?.classList.remove("deck-drag"); place(0); } : undefined}
          >
            <div className="flex justify-between text-lg font-semibold"><span>{t.subject}</span><span>{t.minutes} min</span></div>
            <p className={cn("font-display font-extrabold tracking-tight wrap-break-word", titleSize(t.title))}>{t.title}</p>
            <Link href={t.href} draggable={false} className="deck-go">Začít</Link>
            <span className="deck-hint deck-hint-done" aria-hidden>Hotovo</span>
            <span className="deck-hint deck-hint-later" aria-hidden>Až potom</span>
          </div>
        ))}
      </div>
      <div className="mt-5 flex items-center gap-2">
        <Button variant="secondary" disabled={order.length < 2} onClick={() => leave(-1)}>Až potom</Button>
        <Button data-splash="" onClick={() => leave(1)}><Check size={16} /> Hotovo</Button>
        <p className="ml-auto text-sm text-muted" aria-live="polite">
          {order.length} {plural(order.length, ["úkol zbývá", "úkoly zbývají", "úkolů zbývá"])}
        </p>
        {finished.length > 0 && <Button variant="ghost" size="sm" aria-label="Vrátit poslední úkol" onClick={undo}><Undo2 size={16} /></Button>}
      </div>
      {error && <p role="alert" className="mt-2 text-sm text-danger">{error}</p>}
    </div>
  );
}
