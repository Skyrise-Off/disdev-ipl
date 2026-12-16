/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { describe, expect, it } from 'vitest';
import { galleryItems, step } from './gallery';
import { makeTranslator } from './locale';
import { pictureDots } from './pictureChoices';
import type { InteriorDetail } from '../types';

const t = makeTranslator({ section_style: 'Style', picture_label: '%s : %s' });
const office = (style: string | undefined, extra: Partial<InteriorDetail['pictures'] & object> = {}) =>
  ({
    id: 'executive.office.arcadius',
    name: 'Office',
    family: 'executive',
    dlc: 'mpexecutive',
    available: true,
    enabled: true,
    modified: false,
    default: true, switchable: true, roomStays: false,
    styles: { default: 'rich', values: ['rich', 'cool'] },
    tint: null,
    tints: [],
    variants: [],
    series: [],
    options: [],
    signage: false,
    exclusiveWith: [],
    choices: style ? { style } : {},
    pictures: {
      main: 'D/listing',
      styles: { rich: 'X/rich_1', cool: 'X/cool_1' },
      styleGallery: { rich: ['X/rich_bed', 'X/rich_vault'], cool: ['X/cool_bed'] },
      gallery: ['D/outside', 'X/rich_1'],
      ...extra,
    },
  }) as InteriorDetail;

describe('gallery of a place', () => {
  it('current choices, main picture, active style, then the others, each once', () => {
    const d = office(undefined);
    expect(galleryItems(d, pictureDots(t, d)).map((s) => s.ref)).toEqual(['X/rich_1', 'D/listing', 'X/rich_bed', 'X/rich_vault', 'D/outside']);
  });
  it('follows the chosen style', () => {
    const d = office('cool');
    expect(galleryItems(d, pictureDots(t, d)).map((s) => s.ref)).toEqual(['X/cool_1', 'D/listing', 'X/cool_bed', 'D/outside', 'X/rich_1']);
  });
  it('keeps the caption of a choice, none for the other pictures', () => {
    const d = office('cool');
    const items = galleryItems(d, pictureDots(t, d));
    expect(items[0].label).toBe('Style : Cool');
    expect(items[1].label).toBe('');
  });
  it('reads an empty Lua table sent as []', () => {
    const d = office(undefined, { gallery: [], styleGallery: [] });
    expect(galleryItems(d, []).map((s) => s.ref)).toEqual(['D/listing']);
  });
  it('a place without pictures has no gallery', () => {
    const d = { ...office(undefined), pictures: null, picture: null } as InteriorDetail;
    expect(galleryItems(d, [])).toEqual([]);
  });
  it('arrows wrap around and skip the missing pictures', () => {
    const items = ['a', 'b', 'c', 'd'].map((ref) => ({ ref, label: '' }));
    expect(step(items, 0, 1, new Set())).toBe(1);
    expect(step(items, 0, -1, new Set())).toBe(3);
    expect(step(items, 0, 1, new Set(['b', 'c']))).toBe(3);
    expect(step(items, 3, 1, new Set(['a']))).toBe(1);
    expect(step(items, 1, 1, new Set(['a', 'b', 'c', 'd']))).toBe(-1);
  });
});
