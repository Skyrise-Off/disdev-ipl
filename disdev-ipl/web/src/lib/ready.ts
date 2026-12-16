/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useEffect } from 'react';

// <body data-ready="1"> once the menu is drawn with its data and its fonts: the capture tools wait for it, so a
// blank page is never captured. Harmless in game (one attribute, removed when the menu closes).
export function useReadyMarker(ready: boolean): void {
  useEffect(() => {
    if (!ready) return;
    let live = true;
    let frame = 0;
    void document.fonts.ready.then(() => {
      frame = requestAnimationFrame(() => {
        frame = requestAnimationFrame(() => {
          if (live) document.body.dataset.ready = '1';
        });
      });
    });
    return () => {
      live = false;
      cancelAnimationFrame(frame);
      delete document.body.dataset.ready;
    };
  }, [ready]);
}
