"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { applySkin, type Skin } from "@/lib/skin";
import { cn } from "@/lib/utils";

const SKINS: { id: Skin; name: string; text: string }[] = [
  { id: "classic", name: "Původní", text: "Přehled s kartami, tekuté animace, menu dole nebo vlevo." },
  { id: "karty", name: "Karty", text: "Úkoly jako balíček, který odhazuješ prstem. Velké barvy předmětů a plovoucí dok." },
];

/** Přepínač vzhledu pro tohle zařízení. */
export function SkinPicker({ current }: { current: Skin }) {
  const [skin, setSkin] = useState(current);
  const [pending, start] = useTransition();
  const router = useRouter();
  function pick(next: Skin) {
    setSkin(next);
    applySkin(next);
    start(() => router.refresh());
  }
  return (
    <fieldset aria-busy={pending} className="grid gap-3 min-[480px]:grid-cols-2">
      <legend className="sr-only">Vzhled appky</legend>
      {SKINS.map((s) => (
        <label key={s.id} className={cn("cursor-pointer rounded-2xl border-2 p-3 has-focus-visible:outline-2 has-focus-visible:outline-offset-2", skin === s.id ? "border-primary" : "border-border")}>
          <input type="radio" name="skin" value={s.id} checked={skin === s.id} onChange={() => pick(s.id)} className="sr-only" />
          <SkinPreview id={s.id} />
          <span className="mt-3 block font-semibold">{s.name}{skin === s.id && <span className="font-normal text-muted">, používáš</span>}</span>
          <span className="block text-sm text-muted">{s.text}</span>
        </label>
      ))}
    </fieldset>
  );
}

function SkinPreview({ id }: { id: Skin }) {
  return id === "classic" ? (
    <svg viewBox="0 0 160 90" className="w-full rounded-xl" aria-hidden>
      <rect width="160" height="90" fill="#101218" />
      <g fill="#191d27" stroke="#2a3040"><rect x="10" y="10" width="66" height="30" rx="6" /><rect x="84" y="10" width="66" height="30" rx="6" /><rect x="10" y="47" width="140" height="20" rx="6" /></g>
      <circle cx="26" cy="25" r="8" fill="none" stroke="#8b7cff" strokeWidth="3" /><rect x="118" y="19" width="24" height="12" rx="4" fill="#8b7cff" />
      <rect y="75" width="160" height="15" fill="#191d27" /><rect x="8" y="77" width="22" height="11" rx="3" fill="#8b7cff" opacity=".35" />
    </svg>
  ) : (
    <svg viewBox="0 0 160 90" className="w-full rounded-xl" aria-hidden>
      <rect width="160" height="90" fill="#e8edf5" />
      <rect x="22" y="12" width="58" height="56" rx="9" fill="#ffc933" transform="rotate(7 50 40)" /><rect x="20" y="12" width="58" height="56" rx="9" fill="#ff7d5c" transform="rotate(3 50 40)" /><rect x="18" y="12" width="58" height="56" rx="9" fill="#6c8cff" />
      <g fill="#101b3b"><rect x="26" y="26" width="40" height="7" rx="2" /><rect x="26" y="37" width="28" height="7" rx="2" /><rect x="45" y="74" width="70" height="12" rx="6" /></g>
      <rect x="94" y="16" width="52" height="11" rx="4" fill="#6c8cff" /><rect x="94" y="31" width="34" height="11" rx="4" fill="#ff7d5c" /><rect x="94" y="46" width="44" height="11" rx="4" fill="#23c194" />
    </svg>
  );
}
