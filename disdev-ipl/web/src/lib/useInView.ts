/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useEffect, useState, type RefObject } from 'react';

/**
 * One IntersectionObserver per root margin, shared by every thumbnail (a long list = 1 observer, not one per row).
 * Each element is unobserved as soon as it has been seen.
 */
const shared = new Map<string, { io: IntersectionObserver; seen: Map<Element, () => void> }>();

function observe(el: Element, rootMargin: string, onSeen: () => void): () => void {
  let entry = shared.get(rootMargin);
  if (!entry) {
    const seen = new Map<Element, () => void>();
    const io = new IntersectionObserver(
      (entries) => {
        for (const e of entries) {
          if (!e.isIntersecting) continue;
          const cb = seen.get(e.target);
          seen.delete(e.target);
          io.unobserve(e.target);
          cb?.();
        }
      },
      { rootMargin },
    );
    entry = { io, seen };
    shared.set(rootMargin, entry);
  }
  const { io, seen } = entry;
  seen.set(el, onSeen);
  io.observe(el);
  return () => {
    if (seen.delete(el)) io.unobserve(el);
  };
}

/**
 * True once the element has been on screen (stays true): thumbnails ask for their picture only when seen.
 * `enabled = false` (a picture that is not lazy) observes nothing.
 */
export function useSeen(ref: RefObject<Element | null>, enabled = true, rootMargin = '200px'): boolean {
  const [seen, setSeen] = useState(false);
  useEffect(() => {
    const el = ref.current;
    if (!enabled || !el || seen) return;
    if (typeof IntersectionObserver === 'undefined') {
      setSeen(true);
      return;
    }
    return observe(el, rootMargin, () => setSeen(true));
  }, [ref, enabled, seen, rootMargin]);
  return seen;
}
