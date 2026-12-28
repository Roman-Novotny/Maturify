import Link from "next/link";
import { Flame } from "lucide-react";
import { LiquidCircle } from "@/components/liquid";
import { buttonClass, Card } from "@/components/ui";
import { journey } from "@/lib/visuals";
import { cn, plural } from "@/lib/utils";

/** Plamínek roste s řadou dní; když ses dnes ještě neučil, poblikává. */
export function StreakFlame({ streak, today }: { streak: number; today: boolean }) {
  if (!streak) return null;
  return (
    <Link href="/stats" className={cn(buttonClass({ variant: "secondary" }), "h-auto min-h-10 py-1")}>
      <Flame size={20 + Math.min(streak, 12)} className={cn("text-warning", today ? "flame" : "flame-low")} />
      <span className="text-left leading-tight">
        {streak} {plural(streak, ["den", "dny", "dní"])} v řadě
        {!today && <span className="block text-xs font-normal text-muted">dnes ještě nic</span>}
      </span>
    </Link>
  );
}

/** Denní nádoba: plní se odučenými minutami, po splnění cíle přetéká. */
export function DailyVessel({ minutes, goal }: { minutes: number; goal: number }) {
  const full = goal > 0 && minutes >= goal;
  return (
    <Card className="flex items-center gap-5">
      <div className="relative shrink-0">
        <LiquidCircle value={goal ? Math.min(1, minutes / goal) : minutes ? 1 : 0} size={96} color={full ? "var(--success)" : "var(--secondary)"} />
        {full && (
          <span className="overflow-drops" aria-hidden>
            <i /><i /><i />
          </span>
        )}
      </div>
      <div className="min-w-0">
        <p className="text-sm text-muted">Dnešní nádoba</p>
        <p className="mt-1 text-xl font-semibold">
          {minutes} <span className="text-sm font-normal text-muted">{goal ? `z ${goal} min` : "min, dnes máš volno"}</span>
        </p>
        <p className="mt-1 text-sm text-muted">
          {full ? "Přetéká, cíl splněný." : goal ? `Do plné chybí ${goal - minutes} min.` : ""}
        </p>
      </div>
    </Card>
  );
}

const ROAD = "M12 74 C 60 74 62 30 112 30 S 168 74 214 74 S 270 24 308 24";

/** Cesta k ústní: ty podle procvičených témat, duch podle uplynulého času. */
export function ExamRoad({ studied, total, start, exam, now }: { studied: number; total: number; start: number; exam: { exam_at: string; label: string } | null; now: number }) {
  if (!total) return null;
  const j = exam ? journey({ studied, total, start, exam: new Date(exam.exam_at).getTime(), now }) : null;
  const me = studied / total;
  const topics = (n: number) => `${n} ${plural(n, ["téma", "témata", "témat"])}`;
  return (
    <Card>
      <p className="text-sm text-muted">Cesta k maturitě</p>
      <svg viewBox="0 0 320 96" className="my-2 w-full" role="img" aria-label={`Hotovo ${studied} z ${total} témat`}>
        <path d={ROAD} fill="none" stroke="var(--panel-2)" strokeWidth="12" strokeLinecap="round" />
        <path d={ROAD} fill="none" stroke="var(--primary)" strokeWidth="12" strokeLinecap="round" pathLength={1} strokeDasharray={`${me} 2`} className="road-done" />
        <path d={ROAD} fill="none" stroke="var(--border)" strokeWidth="1.5" strokeDasharray="5 6" />
        <g transform="translate(308 24)">
          <path d="M0 0 V-19" stroke="var(--text)" strokeWidth="2" strokeLinecap="round" />
          <path d="M0 -19 L-14 -14.5 L0 -10 Z" fill="var(--success)" className="road-flag" />
        </g>
        {j && (
          <g className="road-walker" style={{ offsetPath: `path("${ROAD}")`, offsetDistance: `${j.ghost * 100}%`, offsetRotate: "0deg" }}>
            <g className="road-hop road-hop-late">
              <path d="M-7 0 V-11 A7 7 0 0 1 7 -11 V0 L3.5 -3 L0 0 L-3.5 -3 Z" fill="var(--muted)" opacity="0.6" />
              <circle cx="-2.4" cy="-11" r="1.2" fill="var(--bg)" /><circle cx="2.4" cy="-11" r="1.2" fill="var(--bg)" />
            </g>
          </g>
        )}
        <g className="road-walker" style={{ offsetPath: `path("${ROAD}")`, offsetDistance: `${me * 100}%`, offsetRotate: "0deg" }}>
          <g className="road-hop">
            <rect x="-7.5" y="-16" width="15" height="16" rx="7" fill="var(--text)" />
            <circle cx="-2.4" cy="-9.5" r="1.4" fill="var(--bg)" /><circle cx="2.4" cy="-9.5" r="1.4" fill="var(--bg)" />
          </g>
        </g>
      </svg>
      {j && exam ? (
        <p className="text-sm">
          {j.behind > 0 ? (
            <>Duch je napřed o <strong>{topics(j.behind)}</strong>. </>
          ) : j.behind < 0 ? (
            <>Jsi před duchem o <strong>{topics(-j.behind)}</strong>. </>
          ) : (
            <>Jdeš přesně s duchem. </>
          )}
          <span className="text-muted">Tempo do „{exam.label}“: {j.perWeek.toFixed(1).replace(".", ",")} témat týdně.</span>
        </p>
      ) : (
        <p className="text-sm">
          {studied} z {topics(total)}.{" "}
          <Link href="/settings" className="text-primary hover:underline">Přidej termín zkoušky</Link>
          <span className="text-muted"> a objeví se duch, který ukáže, kde bys měl být.</span>
        </p>
      )}
    </Card>
  );
}
