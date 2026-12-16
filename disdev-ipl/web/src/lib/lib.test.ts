/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { describe, expect, it } from 'vitest';
import { fold, humanize, interiorName, valueLabel } from './labels';
import { forStyle, inStyle, offOnPair, quantityOf, quantityPatch, tintRange, withPatch } from './choices';
import type { InteriorDetail } from '../types';
import { formatLocale, makeTranslator } from './locale';
import { failText } from './errors';
import { asMap } from '../types';
import { acceptChanged, newRevisionLog, raiseRevision } from './revision';

const t = makeTranslator({ 'value.warm': 'Old Spice Warms', 'value.bail.office.warm': 'Warm office', err_invalid: 'Refused: %s', err_generic: 'Failed', err_timeout: 'Timeout' });

describe('labels', () => {
  it('makes catalogue ids readable', () => {
    expect(humanize('swag_guns')).toBe('Swag guns');
    expect(humanize('cash_01')).toBe('Cash 01');
    expect(valueLabel(t, 'warm')).toBe('Old Spice Warms');
    expect(valueLabel(t, 'edgy')).toBe('Edgy');
    expect(valueLabel(t, 'warm', 'bail.office')).toBe('Warm office');
    expect(valueLabel(t, 'warm', 'other.place')).toBe('Old Spice Warms');
    expect(interiorName(t, { id: 'a.b', name: 'Nightclub' })).toBe('Nightclub');
  });
  it('folds accents and case', () => {
    expect(fold('Écurie ÉTÉ')).toBe('ecurie ete');
  });
});

describe('choices', () => {
  const series = { name: 'cash', items: ['cash_01', 'cash_02', 'cash_03'] };
  it('counts and builds a quantity', () => {
    expect(quantityOf(series, { options: { cash_01: true, cash_03: true } })).toBe(2);
    expect(quantityPatch(series, 2)).toEqual({ options: { cash_01: true, cash_02: true, cash_03: false } });
  });
  it('puts a patch over choices, [] read as an empty map', () => {
    const c = withPatch({ style: 'a', options: [] as unknown as Record<string, boolean> }, { options: { x: true } });
    expect(c).toEqual({ style: 'a', options: { x: true } });
    expect(asMap([])).toEqual({});
    expect(tintRange(undefined, 3)).toEqual([0, 1, 2, 3]);
  });
});

describe('texts', () => {
  it('formats like string.format', () => {
    expect(formatLocale('%d/%d %s %%', [3.7, 32, 'x'])).toBe('3/32 x %');
  });
  it('never leaves a refusal silent', () => {
    expect(failText(t, { ok: false, reason: 'invalid_choice', detail: 'bad' })).toBe('Refused: bad');
    expect(failText(t, { ok: false, reason: 'not_open' })).toBe('Failed');
    expect(failText(t, undefined)).toBe('Timeout');
  });
});

describe('revision of changed', () => {
  it('applies a message without revision', () => {
    expect(acceptChanged(newRevisionLog(5), undefined)).toBe(true);
  });
  it('ignores a changed lower than or equal to the highest applied', () => {
    const log = newRevisionLog(10);
    expect(acceptChanged(log, 10)).toBe(false);
    expect(acceptChanged(log, 9)).toBe(false);
    expect(acceptChanged(log, 11)).toBe(true);
    // an answer raises the kept revision: the latent changed 12 arriving after it is old news
    raiseRevision(log, 13);
    expect(acceptChanged(log, 12)).toBe(false);
    raiseRevision(log, 5);
    expect(log.last).toBe(13);
  });
});
describe('off / on variants', () => {
  it('turns a pair off / on into a switch, nothing else', () => {
    expect(offOnPair(['On', 'Off'])).toEqual({ off: 'Off', on: 'On' });
    expect(offOnPair(['off', 'on'], true)).toBeNull();
    expect(offOnPair(['set1', 'set2'])).toBeNull();
  });
});

describe('styles of the rows', () => {
  const detail = {
    variants: [
      { name: 'ceiling', default: 'flat', values: ['flat', 'beams'], allowNone: false, styles: ['normal'] },
      { name: 'floor', default: 'floor01', values: ['floor01', 'floor02'], allowNone: false },
    ],
    series: [{ name: 'plushie', items: ['plushie_01', 'plushie_02', 'plushie_03'], styles: ['normal'] }],
    options: [
      { name: 'screens', default: true, styles: ['normal'] },
      { name: 'clutter', default: false },
    ],
  } as unknown as InteriorDetail;

  it('keeps every row without styles, or in its style', () => {
    expect(inStyle(undefined, 'derelict')).toBe(true);
    expect(inStyle(['normal'], undefined)).toBe(true);
    expect(inStyle(['normal'], 'derelict')).toBe(false);
    const normal = forStyle(detail, 'normal');
    expect(normal.variants.length + normal.series.length + normal.options.length).toBe(5);
    expect(normal.hidden).toEqual([]);
  });

  it('leaves out the rows of another style and names them once per list of styles', () => {
    const derelict = forStyle(detail, 'derelict');
    expect(derelict.variants.map((g) => g.name)).toEqual(['floor']);
    expect(derelict.series).toEqual([]);
    expect(derelict.options.map((o) => o.name)).toEqual(['clutter']);
    expect(derelict.hidden).toEqual([{ styles: ['normal'], names: ['ceiling', 'plushie', 'screens'] }]);
  });
});
