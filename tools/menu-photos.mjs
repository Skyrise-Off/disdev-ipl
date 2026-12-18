/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */

// In-game photos of the places for the /ipl menu (docs/NUI.md 7.8). Same photos and same rules as the site
// (tools/site/photos.js): photos 1 to 3 are angles of the default style, then one photo per other style
// (photos[n].style), then one photo per value of an option (photos[n].option, made by the "options" mode of the studio
// photo tool: variant value, decor option, level of a numbered series, tint).
//   originals  docs/studio/photos-ipl/<id>/<n>.webp (1280x720) + rapport.json (style or option of each photo)
//   output     disdev-ipl/web/public/photos/<id>/<n>.webp    sharp, angles and styles, for the big picture (1024x576,
//                                                          WebP q58: 694 px wide at 1080p, 925 at 1440p)
//              disdev-ipl/web/public/photos/<id>/<n>-s.webp  small, for the list card, the style cards and the
//                                                          thumbnails of the options (384x216, WebP q50)
//              disdev-ipl/web/public/photos/<id>/<n>-m.webp  medium, option photos only: the picture shown while the
//                                                          option is hovered or picked (640x360, WebP q55)
//              Vite copies public/ into web/build.
//              disdev-ipl/web/src/photos.generated.ts      (which photos each place has)
// Places whose photos do not show the place (review verdict "impossible") or that were not photographed get no
// photo: the menu keeps the game picture, else its neutral card.
// Needs the `sharp` package (npm i sharp in a scratch folder, then NODE_PATH=<that folder>/node_modules).
// Usage: node tools/menu-photos.mjs [photos folder]
import { createRequire } from 'node:module';
import { existsSync, mkdirSync, readdirSync, readFileSync, rmSync, statSync, writeFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const require = createRequire(import.meta.url);
let sharp;
try {
  sharp = require('sharp');
} catch {
  console.error('sharp is missing: npm i sharp in a scratch folder, then set NODE_PATH to its node_modules');
  process.exit(1);
}

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const SRC = resolve(process.argv[2] || join(root, '..', 'docs', 'studio', 'photos-ipl'));
const OUT = join(root, 'disdev-ipl', 'web', 'public', 'photos');
const LIST = join(root, 'disdev-ipl', 'web', 'src', 'photos.generated.ts');
// [suffix, width, height, quality]
const BIG = ['', 1024, 576, 58];
const SMALL = ['-s', 384, 216, 50];
const MEDIUM = ['-m', 640, 360, 55];
// Key of an option photo, the same as the menu (web/src/lib/photos.ts, optionKey): kind|group|value
const optionKey = (o) => `${o.kind}|${o.group}|${String(o.value)}`;
const KINDS = new Set(['variant', 'option', 'series', 'tint']);
// The sizes and qualities used last time (cache in web/node_modules/.cache): a change makes every file again.
const SIZES = JSON.stringify([BIG, SMALL, MEDIUM]);
// Verdict "impossible" in the photo review: the photos do not show the place.
const SKIP = new Set([
  'bounties.fix.base',
  'chopshop.fix.base',
  'drugwars.fix.base',
  'gunrunning.moc.main',
  'mercenaries.fix.legacy',
  'moneyfronts.fix.base',
  'sabotage.fix.base',
  'sabotage.world.hangardoor',
  'world.ammunation.littleseoul',
  'world.farm.oneil',
  'world.hospital.pillbox', // 18/12: the photos show the destroyed ward (old mapping), retake the normal front
  'world.state.cargoplane',
  'world.state.chemgrill',
  'world.state.crimescene',
  'world.state.scaffolding',
]);

if (!existsSync(SRC)) {
  console.error(`menu-photos: ${SRC} not found`);
  process.exit(1);
}
const ids = new Set(JSON.parse(readFileSync(join(root, 'disdev-ipl', 'data', 'index.json'), 'utf8')).files.flatMap((f) => {
  const data = JSON.parse(readFileSync(join(root, 'disdev-ipl', 'data', f), 'utf8'));
  return (Array.isArray(data) ? data : data.interiors || []).map((e) => e.id);
}));
const report = existsSync(join(SRC, 'rapport.json')) ? JSON.parse(readFileSync(join(SRC, 'rapport.json'), 'utf8')).places || {} : {};

const STAMP = join(root, 'disdev-ipl', 'web', 'node_modules', '.cache', 'menu-photos-sizes.json');
const sameSizes = existsSync(STAMP) && readFileSync(STAMP, 'utf8') === SIZES;
const list = {};
let written = 0;
let bytes = 0;
for (const id of readdirSync(SRC).sort()) {
  const dir = join(SRC, id);
  if (!statSync(dir).isDirectory() || SKIP.has(id)) continue;
  if (!ids.has(id)) {
    console.warn(`menu-photos: ${id} is not in the catalogue, left out`);
    continue;
  }
  const files = readdirSync(dir).filter((f) => /^\d+\.webp$/.test(f)).map((f) => Number(f.slice(0, -5))).sort((a, b) => a - b);
  if (!files.length) continue;
  const listed = (report[id] && report[id].photos) || [];
  const entry = { a: [], s: {}, o: {} };
  for (const n of files) {
    const shot = listed[n - 1] || {};
    if (shot.option) {
      if (KINDS.has(shot.option.kind)) entry.o[optionKey(shot.option)] = n;
    } else if (n <= 3 || !shot.style) entry.a.push(n);
    else entry.s[shot.style] = n;
  }
  if (!entry.a.length) continue; // no angle = no cover: the place keeps its game picture
  mkdirSync(join(OUT, id), { recursive: true });
  const keep = new Set();
  for (const n of files) {
    const input = join(dir, `${n}.webp`);
    const isOption = Object.values(entry.o).includes(n);
    if (!isOption && !entry.a.includes(n) && !Object.values(entry.s).includes(n)) continue; // left by an older run
    const sizes = isOption ? [SMALL, MEDIUM] : n === entry.a[0] || Object.values(entry.s).includes(n) ? [BIG, SMALL] : [BIG];
    for (const [suffix, w, h, q] of sizes) {
      const out = join(OUT, id, `${n}${suffix}.webp`);
      keep.add(`${n}${suffix}.webp`);
      // redone when the original is newer or the size changed
      const fresh = existsSync(out) && sameSizes && statSync(out).mtimeMs >= statSync(input).mtimeMs && (await sharp(readFileSync(out)).metadata()).width === w;
      if (!fresh) {
        await sharp(input).resize(w, h, { fit: 'cover' }).webp({ quality: q, effort: 6 }).toFile(out);
        written++;
      }
      bytes += statSync(out).size;
    }
  }
  for (const f of readdirSync(join(OUT, id))) if (!keep.has(f)) rmSync(join(OUT, id, f));
  const out = { a: entry.a };
  if (Object.keys(entry.s).length) out.s = entry.s;
  if (Object.keys(entry.o).length) out.o = entry.o;
  list[id] = out;
}
// a place dropped since the last run loses its folder (never a photo left behind in the build)
if (existsSync(OUT)) for (const id of readdirSync(OUT)) if (!list[id]) rmSync(join(OUT, id), { recursive: true, force: true });

const header = `/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
// Generated by tools/menu-photos.mjs: do not edit. In-game photos of each place (web/public/photos/<id>/<n>.webp,
// small <n>-s.webp for the cover and the style photos):
// a = angles of the default style (the first one is the cover), s = style value -> photo of that style,
// o = option key (kind|group|value, see web/src/lib/photos.ts) -> photo of that value.
`;
const body = Object.entries(list).map(([id, e]) => `  ${JSON.stringify(id)}: ${JSON.stringify(e)},`).join('\n');
writeFileSync(LIST, `${header}export const PHOTOS: Record<string, { a: number[]; s?: Record<string, number>; o?: Record<string, number> }> = {\n${body}\n};\n`);
const count = Object.values(list).reduce((n, e) => n + e.a.length + Object.keys(e.s || {}).length + Object.keys(e.o || {}).length, 0);
const options = Object.values(list).reduce((n, e) => n + Object.keys(e.o || {}).length, 0);
mkdirSync(dirname(STAMP), { recursive: true });
writeFileSync(STAMP, SIZES);
console.log(`menu-photos: ${Object.keys(list).length} places, ${count} photos (${options} of options), ${bytes} bytes (${(bytes / 1048576).toFixed(2)} MB), ${written} files written`);
