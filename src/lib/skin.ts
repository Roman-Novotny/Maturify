// Vzhled appky (nezávislý na světlém/tmavém režimu). Drží se v cookie, aby ho znal i server.
export const SKIN_COOKIE = "maturify-skin";
export type Skin = "classic" | "karty";
export const parseSkin = (v: string | undefined): Skin => (v === "karty" ? "karty" : "classic");

/** Přepne vzhled v prohlížeči; server si ho přečte z cookie při dalším načtení. */
export function applySkin(skin: Skin) {
  document.cookie = `${SKIN_COOKIE}=${skin}; path=/; max-age=31536000; samesite=lax`;
  document.documentElement.dataset.skin = skin;
}
