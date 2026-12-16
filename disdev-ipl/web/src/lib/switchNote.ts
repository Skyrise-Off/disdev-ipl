/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import type { Translator } from './locale';
import { interiorName } from './labels';
import type { InteriorDetail } from '../types';

/** Is there anything to set in this place (style, tint, sign, option)? Without it: no code and no reset either. */
export function hasSettings(d: InteriorDetail): boolean {
  return !!(d.styles?.values.length || d.tint || d.tints.length || d.variants.length || d.series.length || d.options.length || d.signage);
}

/** Can the place be turned off, or set at all? `false` = the sheet is a description only. */
export function hasActions(d: InteriorDetail): boolean {
  return d.switchable || hasSettings(d);
}

/** One sentence on what the switch does here, or on why there is none. Empty when the switch says it all. */
export function switchNote(t: Translator, d: InteriorDetail): string {
  if (!d.switchable) {
    if (d.partOf && (!d.enabled || !hasSettings(d))) return t('switch_part_of', interiorName(t, d.partOf));
    return hasSettings(d) ? '' : t('switch_always');
  }
  if (d.enabled) return '';
  if (d.keptBy?.length) return t('switch_kept_by', d.keptBy.map((p) => interiorName(t, p)).join(', '));
  return d.roomStays ? t('switch_room_stays') : '';
}
