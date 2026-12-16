/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { describe, expect, it } from 'vitest';
import { clampPos, fromFrac, parseFrac, toFrac } from './position';
import { isPanelKey, plainKey } from './keys';
import { codeLines, codePieces, luaTokens } from './code';
import { MAX_DOTS, pictureDots, styleShown, variantShown } from './pictureChoices';
import { makeTranslator } from './locale';
import type { InteriorDetail } from '../types';

const view = { w: 1920, h: 1080 };
const size = { w: 400, h: 600 };

describe('movable menus', () => {
  it('reads only a valid stored position', () => {
    expect(parseFrac('{"x":0.25,"y":1}')).toEqual({ x: 0.25, y: 1 });
    expect(parseFrac(null)).toBeNull();
    expect(parseFrac('nope')).toBeNull();
    expect(parseFrac('{"x":2,"y":0}')).toBeNull();
    expect(parseFrac('{"x":"0.5","y":0}')).toBeNull();
  });
  it('keeps the whole block on screen with the 8 px margin', () => {
    expect(fromFrac({ x: 0, y: 0 }, size, view)).toEqual({ left: 8, top: 8 });
    expect(fromFrac({ x: 1, y: 1 }, size, view)).toEqual({ left: 1920 - 400 - 8, top: 1080 - 600 - 8 });
    expect(clampPos(-500, 5000, size, view)).toEqual({ left: 8, top: 1080 - 600 - 8 });
  });
  it('fractions survive a change of resolution', () => {
    const f = toFrac(1512, 472, size, view);
    expect(f).toEqual({ x: 1, y: 1 });
    const small = fromFrac(f, size, { w: 1280, h: 720 });
    expect(small.left + size.w).toBe(1280 - 8);
    expect(small.top + size.h).toBe(720 - 8);
  });
  it('centres a block larger than the screen', () => {
    expect(fromFrac({ x: 0, y: 0 }, { w: 2000, h: 100 }, view).left).toBe(-40);
  });
});

describe('panel key', () => {
  it('knows only plain keys', () => {
    expect(plainKey('F3')).toBe('F3');
    expect(plainKey('f12')).toBe('F12');
    expect(plainKey('K')).toBe('K');
    expect(plainKey('7')).toBe('7');
    expect(plainKey('')).toBeNull();
    expect(plainKey('F13')).toBeNull();
    expect(plainKey('LSHIFT')).toBeNull();
  });
  it('a letter typed in a field never counts', () => {
    // a text field (no DOM in the tests: only closest() is read)
    const input = { closest: (sel: string) => (sel.includes('input') ? {} : null) } as unknown as EventTarget;
    expect(isPanelKey({ key: 'F3' }, 'F3')).toBe(true);
    expect(isPanelKey({ key: 'F3', repeat: true }, 'F3')).toBe(false);
    expect(isPanelKey({ key: 'k', target: input }, 'K')).toBe(false);
    expect(isPanelKey({ key: 'F3', target: input }, 'F3')).toBe(true);
    expect(isPanelKey({ key: 'F3' }, '')).toBe(false);
  });
});

describe('code colouring', () => {
  it('wraps code only at token limits, never inside a name', () => {
    const words = (kind: 'code' | 'string' | 'comment', text: string) => codePieces({ kind, text }).map((p) => (p.kind === 'space' ? '_' : p.text));
    expect(words('code', "]:SetStyle(")).toEqual([']', ':', 'SetStyle(']);
    expect(words('code', 'Config.Interiors = {')).toEqual(['Config', '.Interiors', '_', '=', '_', '{']);
    expect(words('code', '-139.540,')).toEqual(['-139.540,']);
    expect(words('string', "'disdev-ipl'")).toEqual(["'disdev-ipl'"]);
    expect(words('string', "'executive.office.arcadius'")).toEqual(["'executive", '.office', ".arcadius'"]);
    expect(words('comment', '-- a-b c')).toEqual(['--', '_', 'a-b', '_', 'c']);
    expect(words('comment', '-- restart (server script)')).toEqual(['--', '_', 'restart', '_', '(server', '_', 'script)']);
    expect(words('comment', "-- exports['x']:SetPlayerView(source,")).toEqual(['--', '_', "exports['x']", ':', 'SetPlayerView(', 'source,']);
  });
  it('cuts the text in lines and keeps the indent of each', () => {
    const lines = codeLines("a = {\n    b = 'x', -- note\n\n\tc");
    expect(lines.map((l) => l.indent)).toEqual([0, 4, 0, 4]);
    expect(lines[1].tokens.map((tk) => tk.kind)).toEqual(['code', 'string', 'code', 'comment']);
    expect(lines[2].tokens).toEqual([]);
    expect(codeLines('')).toEqual([]);
  });
  it('splits comments, strings and code, text unchanged', () => {
    const src = "-- Office\n['a.b'] = { sign = 'It\\'s -- here' }, -- end";
    const tokens = luaTokens(src);
    expect(tokens.map((t) => t.text).join('')).toBe(src);
    expect(tokens[0]).toEqual({ kind: 'comment', text: '-- Office' });
    expect(tokens.find((t) => t.kind === 'string' && t.text.includes('here'))?.text).toBe("'It\\'s -- here'");
    expect(tokens[tokens.length - 1]).toEqual({ kind: 'comment', text: '-- end' });
  });
});

describe('pictures that follow the choices', () => {
  const t = makeTranslator({ section_style: 'Style', 'value.mural': 'Mural', 'value.graffiti': 'Graffiti', picture_label: '%s : %s' });
  const detail = {
    id: 'biker.clubhouse.1',
    name: 'Clubhouse',
    family: 'biker',
    dlc: 'mpbiker',
    available: true,
    enabled: true,
    modified: false,
    default: true, switchable: true, roomStays: false,
    styles: { default: 'a', values: ['a', 'b'] },
    tint: null,
    tints: [],
    variants: [{ name: 'mural', default: 'graffiti', values: ['graffiti', 'skulls'], allowNone: false }],
    series: [],
    options: [],
    signage: false,
    exclusiveWith: [],
    choices: { style: 'b', variants: [] as unknown as Record<string, string> },
    pictures: { main: 'D/main', styles: { a: 'D/a', b: 'D/b' }, variants: { mural: { graffiti: 'D/g' } } },
  } as InteriorDetail;
  it('labels a choice like the caption of the game', () => {
    expect(styleShown(t, detail, 'b')).toEqual({ ref: 'D/b', label: 'Style : B' });
    expect(variantShown(t, detail, 'mural', 'graffiti')).toEqual({ ref: 'D/g', label: 'Mural : Graffiti' });
    expect(variantShown(t, detail, 'mural', 'skulls')).toBeNull();
    expect(variantShown(t, detail, 'mural', false)).toBeNull();
  });
  it('one dot per current choice with a picture, in order, at most 6', () => {
    expect(pictureDots(t, detail).map((d) => d.ref)).toEqual(['D/b', 'D/g']);
    expect(MAX_DOTS).toBe(6);
  });
});
