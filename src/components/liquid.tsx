"use client";

import { useId } from "react";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

/** Kruh naplněný vlnící se tekutinou. `value` 0–1. */
export function LiquidCircle({ value, size = 220, color = "var(--primary)", className }: { value: number; size?: number; color?: string; className?: string }) {
  const id = useId();
  const v = Math.max(0, Math.min(1, value));
  // Dvě stejné periody vedle sebe → posun o 100 jednotek navazuje beze švu.
  const wave = "M0 6 Q25 0 50 6 T100 6 T150 6 T200 6 V120 H0 Z";
  return (
    <svg viewBox="0 0 100 100" width={size} height={size} className={cn("max-w-full", className)} aria-hidden>
      <clipPath id={id}>
        <circle cx="50" cy="50" r="46" />
      </clipPath>
      <circle cx="50" cy="50" r="46" fill="var(--panel-2)" />
      <g clipPath={`url(#${id})`}>
        <g className="liquid-level" style={{ transform: `translateY(${97 - v * 100}px)` }}>
          <path d={wave} className="liquid-wave liquid-wave-back" fill={color} opacity="0.4" />
          <path d={wave} className="liquid-wave" fill={color} opacity="0.85" />
        </g>
      </g>
      <circle cx="50" cy="50" r="48" fill="none" stroke={color} strokeWidth="1.5" />
    </svg>
  );
}

type Loader = "drops" | "wave" | "book" | "chain";
const LOADERS: Record<string, Loader> = {
  dashboard: "wave", focus: "wave", books: "book", subjects: "drops", review: "chain", plan: "wave", calendar: "chain", stats: "chain", tutor: "drops", map: "drops", lab: "chain",
};

/** Načítání: každá část appky má svoji animaci (podle adresy, takže server i prohlížeč vykreslí totéž). */
export function LiquidLoader() {
  const kind = LOADERS[usePathname().split("/")[1]] ?? "drops";
  return (
    <div className="grid min-h-[55dvh] place-items-center" role="status" aria-label="Načítám">
      <div className="loader-cards" aria-hidden>
        <i /><i /><i />
      </div>
      <div className="loader-in grid place-items-center gap-5">
        {kind === "wave" && <LiquidCircle value={0.55} size={96} />}
        {kind === "drops" && (
          <div className="goo loader-drops">
            <i /><i /><i /><i />
          </div>
        )}
        {kind === "chain" && (
          <div className="goo loader-chain">
            <i /><i /><i /><i /><i />
          </div>
        )}
        {kind === "book" && (
          <div className="loader-book">
            <i /><i /><i />
          </div>
        )}
        <p className="text-sm text-muted">Načítám…</p>
      </div>
    </div>
  );
}
