// Typy hotových balíčků obsahu (témata + výklad + otázky + kartičky), které jde jedním klikem
// naimportovat na stránce /packs. Balíčky jsou jen data – žádná logika.

import type { SubjectId } from "@/lib/database.types";

export type PackQuestion =
  /** Výběr z možností – `correct` je index správné možnosti (od 0). */
  | { kind: "choice"; prompt: string; options: string[]; correct: number; explain?: string; difficulty?: number }
  /** Číselná odpověď – `tolerance` je povolená odchylka (výchozí 0). */
  | { kind: "numeric"; prompt: string; answer: number; tolerance?: number; explain?: string; difficulty?: number }
  /** Otevřená / ústní otázka se vzorovou odpovědí. */
  | { kind: "open" | "oral"; prompt: string; answer?: string; difficulty?: number };

export type PackTopic = {
  title: string;
  description?: string;
  difficulty?: number;
  /** Výklad v Markdownu (uloží se jako materiál „poznámka“ a projde do vyhledávání AI tutora). */
  note?: string;
  questions?: PackQuestion[];
  /** Kartičky: [přední strana, zadní strana]. */
  cards?: [string, string][];
};

export type Pack = {
  id: string;
  subject: SubjectId;
  title: string;
  description: string;
  topics: PackTopic[];
};
