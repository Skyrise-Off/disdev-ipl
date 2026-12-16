/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useCallback, useEffect, useLayoutEffect, useRef, useState, type MouseEvent as ReactMouseEvent, type PointerEvent as ReactPointerEvent } from 'react';

// Movable menus (docs/NUI.md 7.4): dragged by their title bar, never off screen, position kept in localStorage as
// fractions (0 to 1) of the free space so it survives a change of resolution. No position = factory place (CSS).

/** Gap kept between a moved block and the edges of the screen (px). */
export const SCREEN_MARGIN = 8;
/** Elements of a title bar that never start a drag (their own click or typing wins). */
const NO_DRAG = 'button, input, textarea, select, a, label, [data-no-drag]';

export interface Frac {
  x: number;
  y: number;
}
interface Size {
  w: number;
  h: number;
}

const unit = (v: unknown): v is number => typeof v === 'number' && Number.isFinite(v) && v >= 0 && v <= 1;

/** Stored position, or null when absent or unreadable (factory place). */
export function parseFrac(raw: string | null): Frac | null {
  if (!raw) return null;
  try {
    const v = JSON.parse(raw) as Partial<Frac> | null;
    return v && unit(v.x) && unit(v.y) ? { x: v.x, y: v.y } : null;
  } catch {
    return null;
  }
}

/** Left / top (px) of a block of `size` placed at `frac` of the free space of `view`, margin kept on every side. */
export function fromFrac(frac: Frac, size: Size, view: Size, margin = SCREEN_MARGIN): { left: number; top: number } {
  const axis = (f: number, len: number, room: number) => {
    const free = room - len - 2 * margin;
    // a block larger than the screen: centred (its edges are out of reach anyway)
    return free > 0 ? margin + f * free : (room - len) / 2;
  };
  return { left: axis(frac.x, size.w, view.w), top: axis(frac.y, size.h, view.h) };
}

/** Fractions of the free space for a block whose corner is at left / top (clamped to 0..1). */
export function toFrac(left: number, top: number, size: Size, view: Size, margin = SCREEN_MARGIN): Frac {
  const axis = (pos: number, len: number, room: number) => {
    const free = room - len - 2 * margin;
    return free > 0 ? Math.min(1, Math.max(0, (pos - margin) / free)) : 0.5;
  };
  return { x: axis(left, size.w, view.w), y: axis(top, size.h, view.h) };
}

/** A position kept inside the screen with the margin (while dragging). */
export function clampPos(left: number, top: number, size: Size, view: Size, margin = SCREEN_MARGIN): { left: number; top: number } {
  const axis = (pos: number, len: number, room: number) => {
    const max = room - len - margin;
    return max < margin ? (room - len) / 2 : Math.min(max, Math.max(margin, pos));
  };
  return { left: axis(left, size.w, view.w), top: axis(top, size.h, view.h) };
}

function readStored(key: string): Frac | null {
  try {
    return parseFrac(window.localStorage.getItem(key));
  } catch {
    return null;
  }
}
function writeStored(key: string, frac: Frac | null): void {
  try {
    if (frac) window.localStorage.setItem(key, JSON.stringify({ x: +frac.x.toFixed(4), y: +frac.y.toFixed(4) }));
    else window.localStorage.removeItem(key);
  } catch {
    // storage refused: the block simply goes back to its factory place next time
  }
}

/**
 * Makes `block` movable by a handle. Returns the ref of the block, the props of the handle, whether it was moved
 * and `reset` (factory place). The block carries `data-placed` while it has a position; its CSS then drops the
 * factory placement and uses the inline left / top written here (no React render while dragging).
 */
export function useDraggable<T extends HTMLElement>(storageKey: string, visible: boolean) {
  const block = useRef<T>(null);
  const [pos, setPos] = useState<Frac | null>(() => readStored(storageKey));

  const place = useCallback(() => {
    const el = block.current;
    if (!el) return;
    if (!pos) {
      el.style.left = '';
      el.style.top = '';
      return;
    }
    const size = { w: el.offsetWidth, h: el.offsetHeight };
    if (!size.w || !size.h) return; // hidden: placed again when shown
    const { left, top } = fromFrac(pos, size, { w: window.innerWidth, h: window.innerHeight });
    el.style.left = `${Math.round(left)}px`;
    el.style.top = `${Math.round(top)}px`;
  }, [pos]);

  useLayoutEffect(place, [place, visible]);
  // again when the screen or the block changes size (resolution, content of the panel)
  useEffect(() => {
    const el = block.current;
    if (!visible || !el || !pos) return;
    window.addEventListener('resize', place);
    const ro = typeof ResizeObserver === 'undefined' ? null : new ResizeObserver(place);
    ro?.observe(el);
    return () => {
      window.removeEventListener('resize', place);
      ro?.disconnect();
    };
  }, [visible, pos, place]);

  const reset = useCallback(() => {
    writeStored(storageKey, null);
    setPos(null);
  }, [storageKey]);

  const onPointerDown = useCallback(
    (e: ReactPointerEvent<HTMLElement>) => {
      const el = block.current;
      const target = e.target as Element;
      if (!el || e.button !== 0 || target.closest(NO_DRAG)) return;
      const handle = e.currentTarget;
      const rect = el.getBoundingClientRect();
      const size = { w: rect.width, h: rect.height };
      const start = { x: e.clientX, y: e.clientY, left: rect.left, top: rect.top };
      let last: { left: number; top: number } | null = null;
      handle.setPointerCapture(e.pointerId);
      const move = (ev: PointerEvent) => {
        last = clampPos(start.left + ev.clientX - start.x, start.top + ev.clientY - start.y, size, { w: window.innerWidth, h: window.innerHeight });
        el.dataset.placed = '';
        el.style.left = `${Math.round(last.left)}px`;
        el.style.top = `${Math.round(last.top)}px`;
      };
      const up = () => {
        handle.removeEventListener('pointermove', move);
        handle.removeEventListener('pointerup', up);
        handle.removeEventListener('pointercancel', up);
        if (!last) return; // a plain click: nothing moved
        const frac = toFrac(last.left, last.top, size, { w: window.innerWidth, h: window.innerHeight });
        writeStored(storageKey, frac);
        setPos(frac);
      };
      handle.addEventListener('pointermove', move);
      handle.addEventListener('pointerup', up);
      handle.addEventListener('pointercancel', up);
    },
    [storageKey],
  );

  const onDoubleClick = useCallback(
    (e: ReactMouseEvent<HTMLElement>) => {
      if ((e.target as Element).closest(NO_DRAG)) return;
      reset();
    },
    [reset],
  );

  return { block, moved: pos !== null, reset, handle: { onPointerDown, onDoubleClick } };
}
