/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */

// Panel key (docs/NUI.md 7.4): in cursor mode the page has the keyboard, so it listens to the key itself, but only
// when its label is a plain key it can recognise (F1-F12, a letter, a digit). Any other label: the button only.
const PLAIN = /^(F(?:[1-9]|1[0-2])|[A-Z0-9])$/;

/** The label as a key the page can match, or null (empty label = no key bound). */
export function plainKey(label: string | null | undefined): string | null {
  const k = (label ?? '').trim().toUpperCase();
  return PLAIN.test(k) ? k : null;
}

/** True when the key event is the panel key. A letter or a digit typed in a text field never counts. */
export function isPanelKey(e: { key: string; repeat?: boolean; target?: EventTarget | null }, label: string | null | undefined): boolean {
  const key = plainKey(label);
  if (!key || e.repeat) return false;
  if (key.length === 1) {
    const el = e.target as Element | null;
    if (el && typeof el.closest === 'function' && el.closest('input, textarea, [contenteditable="true"]')) return false;
  }
  return e.key.toUpperCase() === key;
}
