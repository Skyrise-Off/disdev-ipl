/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import type { Translator } from './locale';
import { valueLabel } from './labels';
import { quantityOf } from './choices';
import { optionPhoto, seriesPhoto, stylePhoto } from './photos';
import { asMap, type InteriorDetail, type OptionSeries } from '../types';

// Pictures that follow the choices (docs/NUI.md 7.5). A choice with a picture is shown as { ref, label }: the label
// is the caption of the big picture (« Style Classique », « Mural Graffiti »). The in-game photo of the value
// (docs/NUI.md 7.9) comes first, else the game picture of the choice.

export interface Shown {
  ref: string;
  label: string;
}

/** Most summary dots under the big picture. */
export const MAX_DOTS = 6;

export function styleShown(t: Translator, d: InteriorDetail, value: string): Shown | null {
  const ref = stylePhoto(d, value) ?? asMap(d.pictures?.styles)[value];
  return ref ? { ref, label: t('picture_label', t('section_style'), valueLabel(t, value, d.id)) } : null;
}

export function tintShown(t: Translator, d: InteriorDetail, n: number): Shown | null {
  const ref = optionPhoto(d.id, 'tint', '', n) ?? asMap(d.pictures?.tints)[String(n)];
  return ref ? { ref, label: t('picture_label', t('section_tint'), n) } : null;
}

/** A secondary tint (« Plus d'options »): its in-game photo only (the game has no picture of them). */
export function groupTintShown(t: Translator, d: InteriorDetail, group: string, n: number): Shown | null {
  const ref = optionPhoto(d.id, 'tint', group, n);
  return ref ? { ref, label: t('picture_label', valueLabel(t, group, d.id), n) } : null;
}

export function optionShown(t: Translator, d: InteriorDetail, name: string): Shown | null {
  const ref = optionPhoto(d.id, 'option', name, true) ?? asMap(d.pictures?.options)[name];
  return ref ? { ref, label: valueLabel(t, name, d.id) } : null;
}

export function variantShown(t: Translator, d: InteriorDetail, group: string, value: string | false): Shown | null {
  if (value === false) return null;
  const ref = optionPhoto(d.id, 'variant', group, value) ?? asMap(asMap(d.pictures?.variants)[group])[value];
  return ref ? { ref, label: t('picture_label', valueLabel(t, group, d.id), valueLabel(t, value, d.id)) } : null;
}

/**
 * A numbered series has one thumbnail: its photo nearest to the quantity on (0 = the fullest one), else the game
 * picture of its first option that has one.
 */
export function seriesShown(t: Translator, d: InteriorDetail, series: OptionSeries, quantity = 0): Shown | null {
  const label = valueLabel(t, series.name, d.id);
  const photo = seriesPhoto(d.id, series.name, quantity);
  if (photo) return { ref: photo, label };
  const refs = asMap(d.pictures?.options);
  const name = series.items.find((n) => refs[n]);
  return name ? { ref: refs[name], label } : null;
}

/** True when the map of pictures has at least one entry (thumbnail column of a section). */
export const hasAny = (m: Record<string, unknown> | unknown[] | null | undefined): boolean => Object.keys(asMap(m)).length > 0;

/**
 * One dot per current choice that has a picture, in the order of the detail: style, variants, options switched on,
 * tint. At most MAX_DOTS, no duplicate picture.
 */
export function pictureDots(t: Translator, d: InteriorDetail): Shown[] {
  const c = d.choices;
  const out: Shown[] = [];
  const add = (s: Shown | null) => {
    if (s && out.length < MAX_DOTS && !out.some((o) => o.ref === s.ref)) out.push(s);
  };
  if (d.styles) add(styleShown(t, d, c.style ?? d.styles.default));
  const variants = asMap(c.variants);
  for (const g of d.variants) add(variantShown(t, d, g.name, g.name in variants ? variants[g.name] : g.default));
  const options = asMap(c.options);
  for (const o of d.options) if (options[o.name] ?? o.default) add(optionShown(t, d, o.name));
  for (const s of d.series) if (s.items.some((n) => options[n])) add(seriesShown(t, d, s, quantityOf(s, c)));
  if (d.tint) add(tintShown(t, d, c.tint ?? d.tint.default));
  return out;
}
