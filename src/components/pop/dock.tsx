"use client";

import { useEffect, useRef, type ReactNode } from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { MoreHorizontal, X } from "lucide-react";
import { NAV_ITEMS } from "@/components/nav";
import { cn } from "@/lib/utils";

const MAIN = ["/dashboard", "/subjects", "/review", "/books"];

/** Plovoucí dok. Vybraná položka se roztáhne a ukáže název, zbytek je pod „Víc“. */
export function Dock({ dueCount, extra }: { dueCount: number; extra: ReactNode }) {
  const path = usePathname();
  const sheet = useRef<HTMLDialogElement>(null);
  const on = (href: string, also: readonly string[] = []) => [href, ...also].some((h) => path === h || path.startsWith(`${h}/`));
  const main = NAV_ITEMS.filter((i) => MAIN.includes(i.href));
  const rest = NAV_ITEMS.filter((i) => !MAIN.includes(i.href));
  const inRest = rest.find((i) => on(i.href, "also" in i ? i.also : []));

  // Po přechodu na jinou stránku se panel zavře.
  useEffect(() => sheet.current?.close(), [path]);

  return (
    <>
      <nav className="dock" aria-label="Hlavní">
        {main.map(({ href, label, icon: Icon }) => (
          <Link key={href} href={href} aria-label={label} aria-current={on(href) ? "page" : undefined} className={cn("dock-item", on(href) && "dock-on")}>
            <Icon size={22} />
            <span className="dock-label"><span>{label}</span></span>
            {href === "/review" && dueCount > 0 && !on(href) && <i className="dock-dot" aria-hidden />}
          </Link>
        ))}
        <button type="button" aria-label="Víc" aria-haspopup="dialog" className={cn("dock-item", inRest && "dock-on")} onClick={() => sheet.current?.showModal()}>
          {inRest ? <inRest.icon size={22} /> : <MoreHorizontal size={22} />}
          <span className="dock-label"><span>{inRest?.label.split(" ")[0].replace(/^AI$/, "Tutor") ?? "Víc"}</span></span>
        </button>
      </nav>
      <dialog ref={sheet} aria-label="Další části" className="sheet" onClick={(e) => e.target === e.currentTarget && sheet.current?.close()}>
        <div className="p-5">
          <div className="mb-3 flex items-center justify-between">
            <h2 className="text-2xl font-bold">Kam dál?</h2>
            <button type="button" aria-label="Zavřít" className="grid size-10 place-items-center rounded-full bg-panel-2" onClick={() => sheet.current?.close()}><X size={18} /></button>
          </div>
          <ul className="grid grid-cols-2 gap-2">
            {rest.map(({ href, label, icon: Icon }) => (
              <li key={href}>
                <Link href={href} className="flex items-center gap-3 rounded-2xl bg-panel-2 px-4 py-4 font-semibold"><Icon size={20} className="shrink-0" /> {label}</Link>
              </li>
            ))}
          </ul>
          <div className="mt-4 flex items-center justify-between">{extra}</div>
        </div>
      </dialog>
    </>
  );
}
