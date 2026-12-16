/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { describe, expect, it } from 'vitest';
import { MockServer } from '../dev/mockServer';
import { makeTranslator } from './locale';
import { failText } from './errors';
import { hasActions, hasSettings, switchNote } from './switchNote';
import type { InteriorDetail } from '../types';

const t = makeTranslator({
  switch_always: 'always',
  switch_part_of: 'with %s',
  switch_kept_by: 'kept by %s',
  switch_room_stays: 'room stays',
  err_not_switchable: 'no switch',
});

const server = () => new MockServer({ lang: 'en', persist: true, teleport: false, modified: false, long: false, noPictures: true, broken: false, mlo: false });
const detail = (s: MockServer, id: string) => (s.get(id) as { interior: InteriorDetail }).interior;

describe('switch of a place', () => {
  it('has no switch, no code and one sentence when nothing can change', () => {
    const d = detail(server(), 'kortz.interior.loadingbay');
    expect([d.switchable, d.enabled, hasSettings(d), hasActions(d), switchNote(t, d)]).toEqual([false, true, false, false, 'always']);
  });
  it('keeps the settings of a place that is always there, without any sentence', () => {
    const d = detail(server(), 'gtao.apartment.midrange');
    expect([d.switchable, hasActions(d), switchNote(t, d)]).toEqual([false, true, '']);
  });
  it('names the place it comes with', () => {
    const d = detail(server(), 'cayoperico.office.main');
    expect(d.enabled).toBe(false);
    expect(switchNote(t, d)).toMatch(/^with .*Cayo/);
  });
  it('says what is left once switched off', () => {
    const s = server();
    expect(switchNote(t, detail(s, 'world.ammunation.lamesa'))).toBe('');
    s.enable('world.ammunation.lamesa', false);
    expect(switchNote(t, detail(s, 'world.ammunation.lamesa'))).toBe('room stays');
    s.enable('mansions.villa.richman', false);
    expect(switchNote(t, detail(s, 'mansions.villa.richman'))).toMatch(/^kept by .+, .+/);
    s.enable('executive.office.arcadius', false);
    expect(switchNote(t, detail(s, 'executive.office.arcadius'))).toBe('');
  });
  it('explains a refused switch', () => {
    expect(failText(t, server().enable('kortz.interior.loadingbay', false))).toBe('no switch');
  });
});
