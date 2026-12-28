"use client";

import { Moon, Sun } from "lucide-react";
import { useEffect, useState } from "react";
import { motionOff } from "@/components/juice";
import { Button } from "@/components/ui";

type Theme = "dark" | "light";

export function applyTheme(theme: Theme | "system") {
  const resolved = theme === "system" ? (matchMedia("(prefers-color-scheme: light)").matches ? "light" : "dark") : theme;
  document.documentElement.dataset.theme = resolved;
  try {
    localStorage.setItem("maturify-theme", theme);
  } catch {}
}

export function ThemeToggle() {
  const [theme, setTheme] = useState<Theme | null>(null);

  useEffect(() => {
    // eslint-disable-next-line react-hooks/set-state-in-effect -- téma je známé až v prohlížeči
    setTheme(document.documentElement.dataset.theme === "light" ? "light" : "dark");
  }, []);

  const next = theme === "light" ? "dark" : "light";
  return (
    <Button
      variant="ghost"
      size="sm"
      aria-label={`Přepnout na ${next === "light" ? "světlý" : "tmavý"} režim`}
      onClick={(e) => {
        const r = e.currentTarget.getBoundingClientRect();
        const swap = () => {
          applyTheme(next);
          setTheme(next);
        };
        if (!document.startViewTransition || motionOff()) return swap();
        // Nový vzhled se rozlije z tlačítka přes celou obrazovku.
        const [x, y] = [r.left + r.width / 2, r.top + r.height / 2];
        document.documentElement.dataset.spill = "";
        const vt = document.startViewTransition(swap);
        vt.ready
          .then(() =>
            document.documentElement.animate(
              { clipPath: [`circle(0 at ${x}px ${y}px)`, `circle(${Math.hypot(innerWidth, innerHeight)}px at ${x}px ${y}px)`] },
              { duration: 650, easing: "cubic-bezier(.5,0,.2,1)", pseudoElement: "::view-transition-new(root)" },
            ),
          )
          .catch(() => {});
        void vt.finished.finally(() => delete document.documentElement.dataset.spill);
      }}
    >
      {theme === "light" ? <Moon size={16} /> : <Sun size={16} />}
    </Button>
  );
}
