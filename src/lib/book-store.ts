"use client";

// Stav knížek v prohlížeči: hned se uloží do zařízení, se zpožděním do Supabase.
// Když není signál, změna počká v zařízení a pošle se při dalším otevření.

import { useCallback, useEffect, useRef, useState } from "react";
import type { BookState } from "@/lib/database.types";
import { createClient } from "@/lib/supabase/client";

export type BookFields = Pick<BookState, "status" | "pos" | "section" | "bookmarks" | "marks" | "own_file" | "read_at">;
export const EMPTY_BOOK: BookFields = { status: 0, pos: 0, section: "", bookmarks: [], marks: [], own_file: null, read_at: null };

export type BookText = {
  source: string;
  drama?: boolean;
  sections: { title: string; paras: string[] }[];
};

const pendingKey = (userId: string, slug: string) => `maturify-book-${userId}-${slug}`;

function readPending(userId: string, slug: string): Partial<BookFields> | null {
  try {
    return JSON.parse(localStorage.getItem(pendingKey(userId, slug)) ?? "null");
  } catch {
    return null;
  }
}

function writePending(userId: string, slug: string, value: Partial<BookFields> | null) {
  try {
    if (value) localStorage.setItem(pendingKey(userId, slug), JSON.stringify(value));
    else localStorage.removeItem(pendingKey(userId, slug));
  } catch {
    // Zablokované úložiště – ukládá se jen na server.
  }
}

export async function pushBook(slug: string, patch: Partial<BookFields>) {
  const { error } = await createClient()
    .from("book_states")
    .upsert({ slug, ...patch, updated_at: new Date().toISOString() }, { onConflict: "user_id,slug" });
  return !error;
}

export function useBookState(userId: string, slug: string, initial: BookFields) {
  const [state, setState] = useState(initial);
  const [offline, setOffline] = useState(false);
  const pending = useRef<Partial<BookFields> | null>(null);
  const timer = useRef<ReturnType<typeof setTimeout>>(undefined);

  const flush = useCallback(async () => {
    clearTimeout(timer.current);
    const patch = pending.current;
    if (!patch) return;
    pending.current = null;
    let ok = false;
    try {
      ok = await pushBook(slug, patch);
    } catch {
      // Bez signálu – zůstane v zařízení.
    }
    if (ok) {
      if (!pending.current) writePending(userId, slug, null);
    } else {
      pending.current = { ...patch, ...(pending.current ?? {}) };
    }
    setOffline(!ok);
  }, [slug, userId]);

  const update = useCallback(
    (patch: Partial<BookFields>) => {
      setState((s) => ({ ...s, ...patch }));
      pending.current = { ...pending.current, ...patch };
      writePending(userId, slug, pending.current);
      clearTimeout(timer.current);
      timer.current = setTimeout(() => void flush(), 900);
    },
    [flush, slug, userId],
  );

  useEffect(() => {
    // Neodeslané změny z minula mají přednost před tím, co přišlo ze serveru.
    const left = readPending(userId, slug);
    const t = left ? setTimeout(() => update(left), 0) : undefined;
    const onHide = () => {
      if (document.visibilityState === "hidden") void flush();
    };
    const onOnline = () => void flush();
    document.addEventListener("visibilitychange", onHide);
    window.addEventListener("online", onOnline);
    return () => {
      clearTimeout(t);
      document.removeEventListener("visibilitychange", onHide);
      window.removeEventListener("online", onOnline);
      void flush();
    };
  }, [flush, slug, update, userId]);

  return { state, update, flush, offline };
}

/** Přečtené minuty do odučeného času (čeština). */
export async function logReading(title: string, minutes: number) {
  const { error } = await createClient()
    .from("study_sessions")
    .insert({ subject_id: "cj", minutes, source: "timer", note: `Čtení: ${title}` });
  return !error;
}

// ---------------------------------------------------------------------------
// Vlastní PDF: převedený text v soukromé složce uživatele (bucket materials).
const ownPath = (userId: string, slug: string) => `${userId}/books/${slug}.txt`;

export async function loadOwnText(userId: string, slug: string): Promise<BookText> {
  const { data, error } = await createClient().storage.from("materials").download(ownPath(userId, slug));
  if (error || !data) throw new Error("Tvoji knížku se nepodařilo načíst. Zkontroluj připojení a zkus to znovu.");
  return JSON.parse(await data.text()) as BookText;
}

export async function saveOwnText(userId: string, slug: string, text: BookText) {
  const bucket = createClient().storage.from("materials");
  await bucket.remove([ownPath(userId, slug)]);
  const { error } = await bucket.upload(ownPath(userId, slug), new Blob([JSON.stringify(text)], { type: "text/plain" }), {
    contentType: "text/plain",
  });
  if (error) throw new Error("Knížku se nepodařilo uložit. Zkus to znovu.");
}

export async function deleteOwnText(userId: string, slug: string) {
  const { error } = await createClient().storage.from("materials").remove([ownPath(userId, slug)]);
  if (error) throw new Error("Knížku se nepodařilo smazat.");
}
