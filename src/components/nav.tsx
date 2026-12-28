"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { BarChart3, BookOpen, CalendarCheck, Library, Layers, LayoutDashboard, Settings, Sparkles } from "lucide-react";
import { cn } from "@/lib/utils";

export const NAV_ITEMS = [
  { href: "/dashboard", label: "Přehled", icon: LayoutDashboard },
  { href: "/subjects", label: "Předměty", icon: BookOpen },
  { href: "/books", label: "Knížky", icon: Library },
  { href: "/review", label: "Opakování", icon: Layers },
  { href: "/plan", label: "Plán", icon: CalendarCheck, also: ["/calendar"] },
  { href: "/stats", label: "Statistiky", icon: BarChart3 },
  { href: "/tutor", label: "AI Tutor", icon: Sparkles },
  { href: "/settings", label: "Nastavení", icon: Settings },
] as const;

// Na mobilu se do spodní lišty vejde 6 položek – statistiky a nastavení jsou v hlavičce.
const MOBILE_ITEMS = NAV_ITEMS.filter((i) => i.href !== "/settings" && i.href !== "/stats");

function useIsActive() {
  const pathname = usePathname();
  const match = (href: string) => pathname === href || pathname.startsWith(`${href}/`);
  return (href: string, also: readonly string[] = []) => match(href) || also.some(match);
}

export function SidebarNav({ dueCount = 0 }: { dueCount?: number }) {
  const isActive = useIsActive();
  return (
    <nav className="flex flex-col gap-1">
      {NAV_ITEMS.map(({ href, label, icon: Icon, ...rest }) => (
        <Link
          key={href}
          href={href}
          className={cn(
            "flex items-center gap-3 rounded-xl px-3 py-2 text-sm font-medium transition-colors",
            isActive(href, "also" in rest ? rest.also : []) ? "bg-primary/15 text-primary" : "text-muted hover:bg-panel-2 hover:text-text",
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
      <ul className="grid grid-cols-6">
        {MOBILE_ITEMS.map(({ href, label, icon: Icon, ...rest }) => (
          <li key={href}>
            <Link
              href={href}
              className={cn(
                "flex flex-col items-center gap-1 py-2 text-[10px] min-[400px]:text-[11px] font-medium",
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
