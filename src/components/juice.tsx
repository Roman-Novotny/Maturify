"use client";

// Gumové tlačítka a tekuté kapky pro celou appku na jednom místě. Animuje se vlastnost `scale`
// (ne transform), takže se nic netluče s umístěním prvků. Vypíná se v Nastavení nebo v systému.

import { useEffect, useRef } from "react";

export const MOTION_KEY = "maturify-motion";

export const motionOff = () =>
  document.documentElement.dataset.motion === "calm" || matchMedia("(prefers-reduced-motion: reduce)").matches;

const TARGET = "button, a, summary, select, label:has(input[type=file]), [role=button]";
const COLORS = ["var(--primary)", "var(--secondary)", "var(--success)", "var(--warning)"];

function wobble(el: Element) {
  const { width, height } = el.getBoundingClientRect();
  // Velké plochy (karty) se hnou jen trochu, malá tlačítka pořádně.
  const k = Math.max(0.12, Math.min(1, 70 / Math.max(width, height * 1.6)));
  const s = (x: number, y: number) => `${1 + x * k} ${1 + y * k}`;
  el.animate(
    { scale: [s(-0.12, -0.16), s(0.16, -0.12), s(-0.08, 0.12), s(0.05, -0.05), s(-0.02, 0.03), "1 1"] },
    { duration: 620, easing: "ease-out" },
  );
}

/** Kapky, které se u místa kliknutí slijí a rozprsknou. */
function splash(layer: HTMLElement, x: number, y: number, big: boolean) {
  while (layer.childElementCount > 5) layer.firstElementChild!.remove();
  const box = document.createElement("div");
  box.className = "goo splash";
  box.style.left = `${x}px`;
  box.style.top = `${y}px`;
  const n = big ? 16 : 7;
  const turn = Math.random() * Math.PI;
  const color = COLORS[Math.floor(Math.random() * COLORS.length)];
  for (let i = 0; i < n; i++) {
    const d = document.createElement("i");
    const size = (big ? 14 : 8) + Math.random() * (big ? 14 : 7);
    d.style.width = d.style.height = `${size}px`;
    d.style.background = big ? COLORS[i % COLORS.length] : color;
    box.append(d);
    const a = turn + (i / n) * Math.PI * 2;
    const r = (big ? 70 : 24) + Math.random() * (big ? 60 : 16);
    const anim = d.animate(
      [
        { transform: "translate(-50%,-50%) scale(.4)", opacity: 0.9 },
        { transform: `translate(calc(-50% + ${Math.cos(a) * r}px), calc(-50% + ${Math.sin(a) * r}px)) scale(1)`, opacity: 0.9, offset: 0.55 },
        { transform: `translate(calc(-50% + ${Math.cos(a) * r * 1.1}px), calc(-50% + ${Math.sin(a) * r * 1.1 + (big ? 40 : 10)}px)) scale(.12)`, opacity: 0 },
      ],
      { duration: (big ? 900 : 520) + Math.random() * 160, easing: "cubic-bezier(.15,.7,.3,1)", fill: "both" },
    );
    // Prázdný obal s filtrem by se vykreslil jako černý čtverec, proto mizí s poslední kapkou.
    anim.onfinish = () => {
      d.remove();
      if (!box.childElementCount) box.remove();
    };
  }
  layer.append(box);
}

export function Juice() {
  const layer = useRef<HTMLDivElement>(null);
  useEffect(() => {
    const onClick = (e: MouseEvent) => {
      const el = (e.target as Element | null)?.closest?.(TARGET);
      if (!el || !layer.current || motionOff()) return;
      // Odkaz uprostřed věty nech být, gumové je jen to, co vypadá jako tlačítko.
      if (getComputedStyle(el).display === "inline") return;
      wobble(el);
      // Klávesnice nemá souřadnice – kapky vyletí ze středu.
      // Vzhled Karty má jen gumový stisk, bez kapek.
      if (document.documentElement.dataset.skin === "karty") return;
      const r = el.getBoundingClientRect();
      const keyboard = e.detail === 0;
      splash(
        layer.current,
        keyboard ? r.left + r.width / 2 : e.clientX,
        keyboard ? r.top + r.height / 2 : e.clientY,
        el.closest("[data-splash]") !== null,
      );
    };
    // Capture: funguje i tam, kde si tlačítko událost zastaví.
    document.addEventListener("click", onClick, true);
    return () => document.removeEventListener("click", onClick, true);
  }, []);

  return (
    <>
      <svg width="0" height="0" className="absolute" aria-hidden>
        <filter id="goo" x="-50%" y="-50%" width="200%" height="200%">
          <feGaussianBlur in="SourceGraphic" stdDeviation="6" result="b" />
          <feColorMatrix in="b" values="1 0 0 0 0  0 1 0 0 0  0 0 1 0 0  0 0 0 20 -9" />
        </filter>
      </svg>
      <div ref={layer} className="pointer-events-none fixed inset-0 z-[70] overflow-hidden" aria-hidden />
    </>
  );
}
