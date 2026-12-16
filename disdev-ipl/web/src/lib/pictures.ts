/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useEffect, useState } from 'react';
import { fetchNui } from './nui';
import type { PictureReply } from '../types';

// Game pictures: the Lua loads the texture dictionary of a known "dict/texture" reference and answers its
// https://nui-img/ URL. One request per reference and per opening (a failure is remembered: no retry on each hover).
// The picture is decoded before it is shown: a texture missing on this build becomes "no picture", never a broken
// image.
const REF = /^[A-Za-z0-9_]+\/[A-Za-z0-9_]+$/;
let cache = new Map<string, Promise<string | null>>();

/** Forgets every picture (called when the menu closes: the Lua frees the dictionaries). */
export function clearPictures(): void {
  cache = new Map();
}

function decode(url: string): Promise<string | null> {
  return new Promise((resolve) => {
    const img = new Image();
    img.onload = () => resolve(img.naturalWidth > 0 ? url : null);
    img.onerror = () => resolve(null);
    img.src = url;
  });
}

export function loadPicture(ref: string): Promise<string | null> {
  let p = cache.get(ref);
  if (!p) {
    p = REF.test(ref)
      ? fetchNui<PictureReply>('picture', { ref }).then((r) => (r?.ok && r.url ? decode(r.url) : null))
      : Promise.resolve(null);
    cache.set(ref, p);
  }
  return p;
}

/**
 * The first reference of `refs` that loads (in order) with its URL, or { url: null } when none does. Nothing is asked
 * while `active` is false (a thumbnail out of view). url undefined = still loading; `keepStale` keeps the previous
 * picture while the next one loads (the big picture does not blink when the pointer moves from one choice to the
 * next).
 */
export function usePictureRef(
  refs: (string | null | undefined)[],
  { active = true, keepStale = false }: { active?: boolean; keepStale?: boolean } = {},
): { url: string | null | undefined; ref: string | null } {
  const key = refs.filter(Boolean).join('|');
  const [state, setState] = useState<{ key: string; url: string | null | undefined; ref: string | null }>({ key: '', url: undefined, ref: null });
  useEffect(() => {
    if (!active) return;
    let live = true;
    const list = key ? key.split('|') : [];
    (async () => {
      for (const ref of list) {
        const url = await loadPicture(ref);
        if (url) return { url, ref };
      }
      return { url: null, ref: null };
    })().then((found) => {
      if (live) setState({ key, ...found });
    });
    return () => {
      live = false;
    };
  }, [key, active]);
  if (state.key === key || keepStale) return { url: state.url, ref: state.ref };
  return { url: undefined, ref: null };
}

/** URL only (see usePictureRef). */
export function usePicture(
  refs: (string | null | undefined)[],
  options: { active?: boolean; keepStale?: boolean } = {},
): string | null | undefined {
  return usePictureRef(refs, options).url;
}
