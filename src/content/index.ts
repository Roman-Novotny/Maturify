// Seznam hotových balíčků obsahu. Nový balíček = nový soubor v packs/ + řádek sem.

import type { Pack } from "./types";
import { maPacks } from "./packs/ma";
import { enPacks } from "./packs/en";
import { itPacks } from "./packs/it";
import { cjPacks } from "./packs/cj";

export const PACKS: Pack[] = [...maPacks, ...enPacks, ...itPacks, ...cjPacks];

export function getPack(id: string) {
  return PACKS.find((p) => p.id === id);
}
