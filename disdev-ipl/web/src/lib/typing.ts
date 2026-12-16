/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { fetchNui } from './nui';

// Text fields (docs/NUI.md 7.3 `typing`): in cursor mode the panel keeps the game input, so while a field has the
// focus the Lua side takes it back (typing "z" must not walk). Check boxes, switches and buttons are not text fields.
const TEXT_FIELD =
  'textarea, [contenteditable="true"], input:not([type="checkbox"]):not([type="radio"]):not([type="range"]):not([type="button"]):not([type="submit"]):not([type="reset"]):not([type="color"]):not([type="file"])';

/** True when the element takes typed text. */
export function isTextField(el: EventTarget | null | undefined): boolean {
  return el instanceof Element && el.matches(TEXT_FIELD);
}

/** Tells the Lua side when a text field takes or loses the focus. Call once, at start. */
export function watchTyping(): void {
  let typing = false;
  const send = (on: boolean) => {
    typing = on;
    void fetchNui('typing', { on });
  };
  // a field taking the focus always says so (the Lua side resets its state at each opening)
  document.addEventListener('focusin', (e) => {
    if (isTextField(e.target)) send(true);
    else if (typing) send(false);
  });
  document.addEventListener('focusout', (e) => {
    if (typing && !isTextField(e.relatedTarget)) send(false);
  });
  // a focused field removed from the page may never send focusout: a press elsewhere gives the keys back
  document.addEventListener(
    'pointerdown',
    (e) => {
      if (typing && !isTextField(e.target) && !isTextField(document.activeElement)) send(false);
    },
    true,
  );
}
