/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { PHOTOS } from '../photos.generated';
import type { Translator } from './locale';
import { hasSettings } from './switchNote';
import { asList, asMap, type InteriorDetail } from '../types';

// In-game photos of the places (docs/NUI.md 7.8), shipped in web/build/photos and listed in photos.generated.ts
// (tools/menu-photos.mjs). A photo is a picture reference like the game ones ("photo:<id>/<n>"), read from the page
// itself, never asked to the Lua side. Angles and styles: <n>.webp (sharp, big picture of the detail and of the panel)
// and <n>-s.webp (small: list card and style cards only, so only the cover and the style photos). Photos of an option
// value (o): <n>-s.webp (thumbnail of its row) and <n>-m.webp (medium: the big picture while it is hovered or picked).
//
// Rule of the menu: every picture shows the choice on screen. Angles (photos 1 to 3) were taken with the default
// choices; photo 4 and more show one style each. The game pictures of a choice (data/previews.json) show that
// choice; the general game pictures (`gallery`) often show other places, so they are only used for a place that has
// nothing to choose.

const PREFIX = 'photo:';
type Entry = { a: number[]; s?: Record<string, number>; o?: Record<string, number> };
/** What an option photo shows: a variant value, a decor option switched on, a level of a numbered series, a tint. */
export type OptionKind = 'variant' | 'option' | 'series' | 'tint';
const list: Record<string, Entry | undefined> = PHOTOS;

const ref = (id: string, n: number) => `${PREFIX}${id}/${n}`;
const activeStyle = (d: InteriorDetail) => (d.styles ? (d.choices.style ?? d.styles.default) : null);

/** True for a photo reference (caption « Capture en jeu », no Lua call). */
export const isPhoto = (r: string | null | undefined): boolean => typeof r === 'string' && r.startsWith(PREFIX);

/**
 * URL of a photo reference, relative to web/build/index.html; null when the reference is not a known photo.
 * `big` = the sharp file; the small one exists only for the cover and the style photos (else the sharp one is used).
 */
export function photoUrl(r: string, big = false): string | null {
  const m = /^photo:([a-z0-9_.]+)\/(\d{1,3})$/.exec(r);
  if (!m) return null;
  const e = list[m[1]];
  const n = Number(m[2]);
  if (!e) return null;
  if (Object.values(e.o ?? {}).includes(n)) return `./photos/${m[1]}/${n}${big ? '-m' : '-s'}.webp`;
  const styleShot = Object.values(e.s ?? {}).includes(n);
  if (!e.a.includes(n) && !styleShot) return null;
  const small = !big && (styleShot || n === e.a[0]);
  return `./photos/${m[1]}/${n}${small ? '-s' : ''}.webp`;
}

/** Key of an option photo, the same as tools/menu-photos.mjs: kind|group|value (group '' = the main tint). */
export const optionKey = (kind: OptionKind, group: string, value: string | number | boolean): string => `${kind}|${group}|${String(value)}`;

/** Photo of one value of an option (variant value, option on, series level, tint), or null. */
export function optionPhoto(id: string, kind: OptionKind, group: string, value: string | number | boolean): string | null {
  const n = list[id]?.o?.[optionKey(kind, group, value)];
  return n ? ref(id, n) : null;
}

/** True when the place has a photo of at least one value of this option group (a tint group: thumbnail boxes). */
export function hasOptionPhotos(id: string, kind: OptionKind, group: string): boolean {
  const prefix = `${kind}|${group}|`;
  return Object.keys(list[id]?.o ?? {}).some((k) => k.startsWith(prefix));
}

/**
 * Photo of a numbered series: the level photographed nearest to `quantity` (a tie takes the larger one); quantity 0
 * = the fullest level (what the series adds). null when the series has no photo.
 */
export function seriesPhoto(id: string, name: string, quantity: number): string | null {
  const prefix = `series|${name}|`;
  const levels = Object.entries(list[id]?.o ?? {})
    .filter(([k]) => k.startsWith(prefix))
    .map(([k, n]) => ({ level: Number(k.slice(prefix.length)), n }))
    .filter((l) => Number.isInteger(l.level) && l.level > 0);
  if (!levels.length) return null;
  const want = quantity > 0 ? quantity : Math.max(...levels.map((l) => l.level));
  const best = levels.reduce((a, b) => {
    const da = Math.abs(a.level - want);
    const db = Math.abs(b.level - want);
    return db < da || (db === da && b.level > a.level) ? b : a;
  });
  return ref(id, best.n);
}

/** Cover of a place (first angle), or null: the list card shows it before the game picture. */
export function photoCover(id: string): string | null {
  const e = list[id];
  return e && e.a.length ? ref(id, e.a[0]) : null;
}

/** Photo of one style: its own photo, the cover for the default style, else null. */
export function stylePhoto(d: InteriorDetail, value: string): string | null {
  const e = list[d.id];
  if (!e || !d.styles) return null;
  const n = e.s?.[value];
  if (n) return ref(d.id, n);
  return value === d.styles.default ? photoCover(d.id) : null;
}

/** Photos of the choices on screen: the angles for the default style (or a place without styles), else the photo of the active style. null = the place has no photo. */
export function currentPhotos(d: InteriorDetail): string[] | null {
  const e = list[d.id];
  if (!e || !e.a.length) return null;
  const style = activeStyle(d);
  if (!style || !d.styles || style === d.styles.default) return e.a.map((n) => ref(d.id, n));
  const n = e.s?.[style];
  return n ? [ref(d.id, n)] : [];
}

/**
 * Pictures of the gallery (big picture, arrows): only the choices on screen. The photos of the active style, else
 * its game pictures (style picture + styleGallery); a place without styles: its angles, else the game main picture,
 * plus the general game pictures when it has nothing to choose. Never a photo of another style or of another place.
 */
export function currentPictures(d: InteriorDetail): string[] {
  const photos = currentPhotos(d);
  if (photos && photos.length) return photos;
  const style = activeStyle(d);
  if (style) {
    const game = asMap(d.pictures?.styles)[style];
    const more = asList(asMap(d.pictures?.styleGallery)[style]);
    const main = style === d.styles?.default ? (d.pictures?.main ?? d.picture) : null;
    return [game, ...more, ...(more.length || game ? [] : [main])].filter((r): r is string => typeof r === 'string' && r !== '');
  }
  const main = d.pictures?.main ?? d.picture;
  return [main, ...(hasSettings(d) ? [] : asList(d.pictures?.gallery))].filter((r): r is string => typeof r === 'string' && r !== '');
}

/** Caption of the big picture: « Capture en jeu » for a photo, « Photo du site du jeu » for a game picture. */
export function pictureCaption(t: Translator, r: string | null | undefined, label?: string): string {
  if (isPhoto(r)) return label ? t('picture_photo_of', label) : t('picture_photo');
  return label ? t('picture_game_of', label) : t('picture_game');
}
