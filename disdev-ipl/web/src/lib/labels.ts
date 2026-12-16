/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import type { Translator } from './locale';
import type { InteriorSummary } from '../types';

/** "swag_guns" -> "Swag guns", "edgy" -> "Edgy": fallback of a catalogue id that has no locale yet. */
export function humanize(id: string): string {
  const words = id
    .replace(/[._-]+/g, ' ')
    .replace(/([a-z])([A-Z])/g, '$1 $2')
    .trim()
    .toLowerCase();
  return words ? words.charAt(0).toUpperCase() + words.slice(1) : id;
}

/** Readable label of a catalogue value (style, option, variant, tint group): value.<name>, else humanised. */
export function valueLabel(t: Translator, name: string, interiorId?: string): string {
  // the name of this interior first: a shared key (value.vintage) may mean something else in another place
  return (interiorId && t.opt(`value.${interiorId}.${name}`)) || t.opt(`value.${name}`) || humanize(name);
}

/** Name of an interior: interior.<id>, else the English name of the catalogue. */
export function interiorName(t: Translator, it: Pick<InteriorSummary, 'id' | 'name'>): string {
  return t.opt(`interior.${it.id}`) || it.name || humanize(it.id);
}

/** Name of a family: family.<id>, else humanised. */
export function familyName(t: Translator, family: string): string {
  return t.opt(`family.${family}`) || humanize(family);
}

/** Why an interior is unavailable, as a sentence (empty when available). */
export function reasonText(t: Translator, it: Pick<InteriorSummary, 'available' | 'reason' | 'needBuild'>): string {
  if (it.available) return '';
  switch (it.reason) {
    case 'needs_build':
      return t('reason_needs_build', it.needBuild ?? '');
    case 'enhanced_only':
      return t('reason_enhanced_only');
    case 'disabled':
      return t('reason_disabled');
    default:
      return t('state_unavailable');
  }
}

/** Lower case, no accents: search that ignores accents and case (« Écurie » = « ecurie »). */
export function fold(text: string): string {
  return text
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase();
}
