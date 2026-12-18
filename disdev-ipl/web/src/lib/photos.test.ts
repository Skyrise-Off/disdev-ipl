/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { describe, expect, it } from 'vitest';
import { galleryItems } from './gallery';
import { makeTranslator } from './locale';
import { currentPictures, isPhoto, photoCover, photoUrl, pictureCaption, stylePhoto } from './photos';
import { PHOTOS } from '../photos.generated';
import type { InteriorDetail } from '../types';

const t = makeTranslator({ picture_game: 'Game', picture_game_of: 'Game · %s', picture_photo: 'Shot', picture_photo_of: 'Shot · %s' });
const detail = (id: string, styles: InteriorDetail['styles'], pictures: InteriorDetail['pictures']) =>
  ({
    id,
    name: id,
    family: 'afterhours',
    dlc: 'mpbattle',
    available: true,
    enabled: true,
    modified: false,
    default: true, switchable: true, roomStays: false,
    styles,
    tint: null,
    tints: [],
    variants: [],
    series: [],
    options: [],
    signage: false,
    exclusiveWith: [],
    choices: {},
    pictures,
  }) as InteriorDetail;

describe('in-game photos', () => {
  it('every photo of the list is shipped: sharp for the angles and styles, small for the cover, styles and options, medium for the options', () => {
    // every file of web/public/photos (keys only: nothing is loaded)
    const shipped = new Set(Object.keys(import.meta.glob('../../public/photos/*/*.webp')).map((k) => k.replace('../../public/photos/', '')));
    const expected = new Set<string>();
    for (const [id, e] of Object.entries(PHOTOS)) {
      for (const n of [...e.a, ...Object.values(e.s ?? {})]) expected.add(`${id}/${n}.webp`);
      for (const n of [e.a[0], ...Object.values(e.s ?? {})]) expected.add(`${id}/${n}-s.webp`);
      for (const n of Object.values(e.o ?? {})) {
        expected.add(`${id}/${n}-s.webp`);
        expected.add(`${id}/${n}-m.webp`);
      }
    }
    expect([...expected].filter((f) => !shipped.has(f))).toEqual([]);
    expect([...shipped].filter((f) => !expected.has(f))).toEqual([]);
  });

  it('only known photos get a URL (no path built from anything else); small file only where it exists', () => {
    expect(photoUrl('photo:afterhours.nightclub.main/1')).toBe('./photos/afterhours.nightclub.main/1-s.webp');
    expect(photoUrl('photo:afterhours.nightclub.main/1', true)).toBe('./photos/afterhours.nightclub.main/1.webp');
    expect(photoUrl('photo:afterhours.nightclub.main/2')).toBe('./photos/afterhours.nightclub.main/2.webp');
    expect(photoUrl('photo:afterhours.nightclub.main/4')).toBe('./photos/afterhours.nightclub.main/4-s.webp');
    expect(photoUrl('photo:afterhours.nightclub.main/99')).toBeNull();
    expect(photoUrl('photo:../../x/1')).toBeNull();
    expect(photoUrl('photo:world.farm.oneil/1')).toBeNull(); // review verdict "impossible": no photo
    expect(isPhoto('D/listing')).toBe(false);
  });

  it('a style shows its own photo, the default style the cover, another style without photo nothing', () => {
    const d = detail('biker.clubhouse.1', { default: 'plain', values: ['brick', 'plain'] }, {});
    expect(stylePhoto(d, 'brick')).toBe('photo:biker.clubhouse.1/4');
    expect(stylePhoto(d, 'plain')).toBe('photo:biker.clubhouse.1/1');
    expect(stylePhoto(detail('biker.clubhouse.1', { default: 'plain', values: ['brick', 'plain', 'other'] }, {}), 'other')).toBeNull();
  });

  it('gallery = the choices on screen only: never another style, never the general game pictures', () => {
    const styles = { default: 'modern', values: ['modern', 'moody', 'monochrome'] };
    const pics = { main: 'D/main', styles: { monochrome: 'X/mono' }, gallery: ['D/other_place'] };
    const d = detail('apartment.penthouse.eclipse2', styles, pics);
    expect(currentPictures(d)).toEqual(['photo:apartment.penthouse.eclipse2/1', 'photo:apartment.penthouse.eclipse2/2', 'photo:apartment.penthouse.eclipse2/3']);
    const mono = { ...d, choices: { style: 'monochrome' } };
    expect(currentPictures(mono)).toEqual(['photo:apartment.penthouse.eclipse2/7']);
    expect(galleryItems(mono, []).length).toBe(1); // one photo: no arrows
    // a style without photo: its game picture only, else nothing
    const other = detail('apartment.penthouse.eclipse2', { default: 'modern', values: ['modern', 'x'] }, pics);
    expect(currentPictures({ ...other, choices: { style: 'x' } })).toEqual([]);
    // a place without photos and with settings: no general game pictures (they show other places)
    const club = detail('no.such.place', null, { main: 'D/main', gallery: ['D/other_place'] });
    expect(currentPictures({ ...club, options: [{ name: 'o', default: false }] })).toEqual(['D/main']);
    expect(currentPictures(club)).toEqual(['D/main', 'D/other_place']);
    expect(photoCover('no.such.place')).toBeNull();
  });

  it('caption says where the picture comes from', () => {
    expect(pictureCaption(t, 'photo:afterhours.nightclub.main/1')).toBe('Shot');
    expect(pictureCaption(t, 'photo:afterhours.nightclub.main/4', 'Style : Trad')).toBe('Shot · Style : Trad');
    expect(pictureCaption(t, 'D/club')).toBe('Game');
    expect(pictureCaption(t, 'D/club', 'Mural')).toBe('Game · Mural');
  });
});
