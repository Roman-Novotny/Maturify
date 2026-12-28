"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { BarChart3, BookOpen, CalendarCheck, Library, Network, Shapes, Layers, LayoutDashboard, Settings, Sparkles } from "lucide-react";
import { cn } from "@/lib/utils";

export const NAV_ITEMS = [
  { href: "/dashboard", label: "Přehled", icon: LayoutDashboard },
  { href: "/subjects", label: "Předměty", icon: BookOpen },
  { href: "/books", label: "Knížky", icon: Library },
  { href: "/review", label: "Opakování", icon: Layers },
  { href: "/plan", label: "Plán", icon: CalendarCheck, also: ["/calendar", "/focus"] },
  { href: "/stats", label: "Statistiky", icon: BarChart3 },
  { href: "/map", label: "Mapa znalostí", icon: Shapes },
  { href: "/lab", label: "Schémata", icon: Network },
  { href: "/tutor", label: "AI Tutor", icon: Sparkles },
  { href: "/settings", label: "Nastavení", icon: Settings },
] as const;

// Na mobilu se do spodní lišty vejde 6 položek – statistiky a nastavení jsou v hlavičce, mapa a schémata na přehledu.
const MOBILE_ITEMS = NAV_ITEMS.filter((i) => !["/settings", "/stats", "/map", "/lab"].includes(i.href));

function useIsActive() {
  const pathname = usePathname();
  const match = (href: string) => pathname === href || pathname.startsWith(`${href}/`);
  return (href: string, also: readonly string[] = []) => match(href) || also.some(match);
}

/** Tekutý ukazatel, který se přelije pod vybranou položku. */
function Blob({ index, axis }: { index: number; axis: "x" | "y" }) {
  if (index < 0) return null;
  return (
    <span
      aria-hidden
      className={cn("nav-blob pointer-events-none absolute", axis === "x" ? "inset-y-1 left-0" : "inset-x-0 top-0 h-9")}
      style={axis === "x" ? { width: `${100 / MOBILE_ITEMS.length}%`, translate: `${index * 100}% 0` } : { translate: `0 ${index * 40}px` }}
    >
      <span key={index} className={cn("block h-full rounded-xl bg-primary/15", axis === "x" ? "nav-stretch-x mx-1" : "nav-stretch-y")} />
    </span>
  );
}

export function SidebarNav({ dueCount = 0 }: { dueCount?: number }) {
  const isActive = useIsActive();
  return (
    <nav className="relative flex flex-col gap-1">
      <Blob axis="y" index={NAV_ITEMS.findIndex((i) => isActive(i.href, "also" in i ? i.also : []))} />
      {NAV_ITEMS.map(({ href, label, icon: Icon, ...rest }) => (
        <Link
          key={href}
          href={href}
          className={cn(
            "relative flex h-9 items-center gap-3 rounded-xl px-3 text-sm font-medium transition-colors",
            isActive(href, "also" in rest ? rest.also : []) ? "text-primary" : "text-muted hover:bg-panel-2 hover:text-text",
          )}
        >
          <Icon size={18} />
          {label}
          {href === "/review" && dueCount > 0 && (
            <span className="ml-auto rounded-full bg-primary/20 px-2 py-0.5 text-xs text-primary">{dueCount}</span>
          )}
        </Link>
      ))}
    </nav>
  );
}

export function BottomNav() {
  const isActive = useIsActive();
  return (
    <nav className="fixed inset-x-0 bottom-0 z-30 border-t border-border bg-panel/95 pb-[env(safe-area-inset-bottom)] backdrop-blur md:hidden">
      <ul className="relative grid grid-cols-6">
        <li aria-hidden className="contents">
          <Blob axis="x" index={MOBILE_ITEMS.findIndex((i) => isActive(i.href, "also" in i ? i.also : []))} />
        </li>
        {MOBILE_ITEMS.map(({ href, label, icon: Icon, ...rest }) => (
          <li key={href}>
            <Link
              href={href}
              className={cn(
                "relative flex flex-col items-center gap-1 py-2 text-[10px] min-[400px]:text-[11px] font-medium",
                isActive(href, "also" in rest ? rest.also : []) ? "text-primary" : "text-muted",
              )}
            >
              <Icon size={20} />
              {label}
            </Link>
          </li>
        ))}
      </ul>
    </nav>
  );
}
