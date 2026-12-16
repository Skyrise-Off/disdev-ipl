/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { asMap, type Choices, type InteriorDetail, type OptionSeries, type Patch } from '../types';

/** Quantity shown for a numbered series (cash_01 ... cash_24): how many of its options are on. */
export function quantityOf(series: OptionSeries, choices: Choices): number {
  const options = asMap(choices.options);
  return series.items.reduce((n, name) => n + (options[name] ? 1 : 0), 0);
}

/** Options patch that turns on the first n options of the series and off the others (one apply call). */
export function quantityPatch(series: OptionSeries, n: number): Patch {
  const options: Record<string, boolean> = {};
  series.items.forEach((name, i) => {
    options[name] = i < n;
  });
  return { options };
}

/** Choices with the patch put over them: what the screen shows while the server answers. */
export function withPatch(choices: Choices, patch: Patch): Choices {
  const out: Choices = { ...choices };
  if ('style' in patch) out.style = patch.style;
  if ('tint' in patch) out.tint = patch.tint;
  if ('sign' in patch) out.sign = patch.sign;
  if (patch.options) out.options = { ...asMap(choices.options), ...patch.options };
  if (patch.tints) out.tints = { ...asMap(choices.tints), ...patch.tints };
  if (patch.variants) out.variants = { ...asMap(choices.variants), ...patch.variants };
  return out;
}

/** Numbers min..max of a tint group. */
export function tintRange(min: number | undefined, max: number): number[] {
  const out: number[] = [];
  for (let i = min ?? 0; i <= max; i++) out.push(i);
  return out;
}

/** A variant group whose two values are « off » and « on » (any case, any order): shown as a switch. */
export function offOnPair(values: string[], allowNone?: boolean): { off: string; on: string } | null {
  if (allowNone || values.length !== 2) return null;
  const off = values.find((v) => v.toLowerCase() === 'off');
  const on = values.find((v) => v.toLowerCase() === 'on');
  return off && on ? { off, on } : null;
}

/** Does a variant group, option or series exist in the style? `styles` absent = every style; no style = it exists. */
export function inStyle(styles: string[] | undefined, style: string | undefined | null): boolean {
  return !styles || !style || styles.includes(style);
}

/** What a place offers in its current style: rows of other styles are left out and named once per list of styles. */
export function forStyle(detail: InteriorDetail, style: string | undefined | null) {
  const hidden = new Map<string, { styles: string[]; names: string[] }>();
  const keep = <T extends { name: string; styles?: string[] }>(rows: T[]): T[] =>
    rows.filter((r) => {
      if (inStyle(r.styles, style)) return true;
      const key = (r.styles ?? []).join(',');
      const group = hidden.get(key) ?? { styles: r.styles ?? [], names: [] };
      group.names.push(r.name);
      hidden.set(key, group);
      return false;
    });
  const variants = keep(detail.variants);
  const series = keep(detail.series);
  const options = keep(detail.options);
  return { variants, series, options, hidden: [...hidden.values()] };
}
