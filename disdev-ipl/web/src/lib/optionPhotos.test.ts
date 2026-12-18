/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { describe, expect, it, vi } from 'vitest';

// A made-up list: the real one only gets option photos once the studio has taken them.
vi.mock('../photos.generated', () => ({
  PHOTOS: {
    'test.place.main': {
      a: [1, 2, 3],
      s: { other: 4 },
      o: {
        'variant|bed|messy': 5,
        'option|booze|true': 6,
        'series|cash|6': 7,
        'series|cash|12': 8,
        'series|cash|24': 9,
        'tint||3': 10,
        'tint|walls|2': 11,
      },
    },
  },
}));

const { hasOptionPhotos, optionKey, optionPhoto, photoUrl, seriesPhoto } = await import('./photos');
const { groupTintShown, optionShown, seriesShown, tintShown, variantShown } = await import('./pictureChoices');
const { makeTranslator } = await import('./locale');
import type { InteriorDetail } from '../types';

const t = makeTranslator({ picture_label: '%s : %s', section_tint: 'Tint' });
const d = { id: 'test.place.main', pictures: { options: { booze: 'D/booze_game' }, tints: { '1': 'D/tint1' } } } as unknown as InteriorDetail;
const series = { name: 'cash', items: Array.from({ length: 24 }, (_, i) => `cash_${String(i + 1).padStart(2, '0')}`) };

describe('photos of the option values (docs/NUI.md 7.9)', () => {
  it('key and lookup: the same key as tools/menu-photos.mjs', () => {
    expect(optionKey('tint', '', 3)).toBe('tint||3');
    expect(optionPhoto('test.place.main', 'variant', 'bed', 'messy')).toBe('photo:test.place.main/5');
    expect(optionPhoto('test.place.main', 'variant', 'bed', 'tidy')).toBeNull();
    expect(optionPhoto('no.such.place', 'option', 'booze', true)).toBeNull();
    expect(hasOptionPhotos('test.place.main', 'tint', 'walls')).toBe(true);
    expect(hasOptionPhotos('test.place.main', 'tint', 'floor')).toBe(false);
  });

  it('an option photo has a small thumbnail and a medium hover picture, never the sharp file', () => {
    expect(photoUrl('photo:test.place.main/5')).toBe('./photos/test.place.main/5-s.webp');
    expect(photoUrl('photo:test.place.main/5', true)).toBe('./photos/test.place.main/5-m.webp');
    expect(photoUrl('photo:test.place.main/1', true)).toBe('./photos/test.place.main/1.webp');
    expect(photoUrl('photo:test.place.main/12')).toBeNull();
  });

  it('a series shows the level nearest to its quantity, the fullest one at 0', () => {
    expect(seriesPhoto('test.place.main', 'cash', 0)).toBe('photo:test.place.main/9');
    expect(seriesPhoto('test.place.main', 'cash', 2)).toBe('photo:test.place.main/7');
    expect(seriesPhoto('test.place.main', 'cash', 9)).toBe('photo:test.place.main/8'); // tie 6/12: the larger one
    expect(seriesPhoto('test.place.main', 'cash', 20)).toBe('photo:test.place.main/9');
    expect(seriesShown(t, d, series, 13)?.ref).toBe('photo:test.place.main/8');
  });

  it('the photo of the value comes before the game picture; the game picture stays when there is no photo', () => {
    expect(optionShown(t, d, 'booze')?.ref).toBe('photo:test.place.main/6');
    expect(variantShown(t, d, 'bed', 'messy')?.ref).toBe('photo:test.place.main/5');
    expect(tintShown(t, d, 3)?.ref).toBe('photo:test.place.main/10');
    expect(tintShown(t, d, 1)?.ref).toBe('D/tint1');
    expect(groupTintShown(t, d, 'walls', 2)?.ref).toBe('photo:test.place.main/11');
    expect(groupTintShown(t, d, 'walls', 4)).toBeNull();
  });
});
