"use client";

import { useEffect, useState } from "react";
import { MOTION_KEY } from "@/components/juice";

/** Vypínač animací pro tohle zařízení. */
export function MotionToggle() {
  const [on, setOn] = useState(true);
  useEffect(() => {
    // eslint-disable-next-line react-hooks/set-state-in-effect -- volba je uložená jen v prohlížeči
    setOn(document.documentElement.dataset.motion !== "calm");
  }, []);
  return (
    <label className="flex items-center gap-3 text-sm">
      <input
        type="checkbox"
        checked={on}
        onChange={(e) => {
          const next = e.target.checked;
          setOn(next);
          document.documentElement.dataset.motion = next ? "full" : "calm";
          try {
            localStorage.setItem(MOTION_KEY, next ? "full" : "calm");
          } catch {
            // Platí jen do zavření stránky.
          }
        }}
        className="size-4 accent-[var(--primary)]"
      />
      Gumová tlačítka a tekuté animace (jen v tomhle zařízení)
    </label>
  );
}
