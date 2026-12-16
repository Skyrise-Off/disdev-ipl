/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useCallback, useEffect, useRef, useState } from 'react';
import { loadPicture } from './pictures';
import type { Shown } from './pictureChoices';
import { asList, asMap, type InteriorDetail } from '../types';

// Gallery of a place (docs/NUI.md 7.7): the pictures of the current choices, the main picture, the pictures of the
// active style (styleGallery), then the other pictures of the place (gallery), each once. A picture the game does not
// have is dropped from the list as soon as it is known: never a dot, an arrow stop or a card for a missing picture.

/** Above this number of pictures the dots become a « 3 / 12 » counter (a row of dots stays readable). */
export const GALLERY_DOTS_MAX = 9;

/** Ordered pictures of the gallery. `dots` = pictures of the current choices (pictureDots), first. */
export function galleryItems(d: InteriorDetail, dots: Shown[]): Shown[] {
  const out: Shown[] = [];
  const seen = new Set<string>();
  const add = (ref: string | null | undefined, label: string) => {
    if (typeof ref === 'string' && ref !== '' && !seen.has(ref)) {
      seen.add(ref);
      out.push({ ref, label });
    }
  };
  for (const s of dots) add(s.ref, s.label);
  add(d.pictures?.main ?? d.picture, '');
  const style = d.styles ? (d.choices.style ?? d.styles.default) : null;
  if (style) for (const ref of asList(asMap(d.pictures?.styleGallery)[style])) add(ref, '');
  for (const ref of asList(d.pictures?.gallery)) add(ref, '');
  return out;
}

/** Index of the next picture from `from` in `dir`, skipping the missing ones (-1 when none is left). */
export function step(items: Shown[], from: number, dir: 1 | -1, missing: ReadonlySet<string>): number {
  const n = items.length;
  for (let k = 1; k <= n; k++) {
    const i = (((from + dir * k) % n) + n) % n;
    if (!missing.has(items[i].ref)) return i;
  }
  return -1;
}

/**
 * Navigation in a gallery. `shownRef` = the picture on screen; `select` shows another one. A picture is shown only
 * once it has loaded (the one on screen stays meanwhile: no blank frame, no jump); a missing one is skipped in the
 * same direction. The next picture is loaded ahead once the current one is on screen (instant arrow, early drop).
 */
export function useGallery(all: Shown[], shownRef: string | null, select: (s: Shown) => void) {
  const [missing, setMissing] = useState<ReadonlySet<string>>(() => new Set());
  const [waiting, setWaiting] = useState(false);
  const live = useRef(0);
  const items = all.filter((s) => !missing.has(s.ref));
  const index = items.findIndex((s) => s.ref === shownRef);
  const key = all.map((s) => s.ref).join('|');

  // another place or other choices: a pending move is forgotten
  useEffect(() => {
    live.current++;
    setWaiting(false);
  }, [key]);
  useEffect(
    () => () => {
      live.current++;
    },
    [],
  );

  const drop = useCallback((ref: string) => setMissing((m) => new Set(m).add(ref)), []);

  const go = useCallback(
    (target: number, dir: 1 | -1) => {
      const gone = new Set(missing);
      const token = ++live.current;
      const tryAt = async (i: number, left: number): Promise<void> => {
        if (i < 0 || left <= 0) return;
        const s = all[i];
        const url = await loadPicture(s.ref);
        if (token !== live.current) return;
        if (url) {
          setWaiting(false);
          select(s);
          return;
        }
        gone.add(s.ref);
        drop(s.ref);
        await tryAt(step(all, i, dir, gone), left - 1);
      };
      const spin = window.setTimeout(() => token === live.current && setWaiting(true), 150);
      void tryAt(target, all.length).finally(() => {
        window.clearTimeout(spin);
        if (token === live.current) setWaiting(false);
      });
    },
    [all, missing, select, drop],
  );

  const from = all.findIndex((s) => s.ref === shownRef);
  const move = useCallback(
    (dir: 1 | -1) => {
      if (items.length < 2) return;
      go(step(all, from < 0 ? 0 : from, dir, missing), dir);
    },
    [items.length, go, all, from, missing],
  );
  const pick = useCallback(
    (ref: string) => {
      const i = all.findIndex((s) => s.ref === ref);
      if (i >= 0 && ref !== shownRef) go(i, 1);
    },
    [all, shownRef, go],
  );

  // the next picture is asked ahead (one at a time, only once the current one is on screen)
  useEffect(() => {
    if (from < 0 || items.length < 2) return;
    const next = step(all, from, 1, missing);
    if (next < 0) return;
    const ref = all[next].ref;
    let on = true;
    void loadPicture(ref).then((url) => {
      if (on && !url) drop(ref);
    });
    return () => {
      on = false;
    };
  }, [all, from, items.length, missing, drop]);

  return { items, index, waiting, move, pick, drop };
}
