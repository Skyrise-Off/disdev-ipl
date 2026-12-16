/*
 * disdev-ipl - DisDev Studio
 * Support, updates and other scripts: https://discord.gg/DrSNm7w7tP
 * Released under the MIT License. See LICENSE.
 */

// Checks every place of the catalogue for the mistakes that broke places in game (run by tools/check.mjs):
//   1. base sets: a style that lacks a base set the other styles have (walls and floors missing: the player
//      sees through the interior);
//   2. entry points: an entry point equal to the coordinates (error), an entry point at the origin of the MLO (under
//      the floor; needs the MLO dump, see --gta-data), the places without entry point (warning: the teleport looks
//      for a floor at their coordinates, client/debug_teleport.lua; measure one in game with /ipldebug entry), the candidate
//      entry points not measured yet (entryVerified: false, counted);
//   3. sources: an entity set that none of the cited files contains (S5 game scripts, S6 bob74_ipl; needs the
//      cached files, see --sources and --fetch);
//   4. pictures: a choice without a picture while the other values of the same group have one (data/previews.json);
//   5. picture dictionaries: a picture from a newer update than the build the place needs.
//
// Usage:
//   node tools/check-places.mjs [--gta-data <dir>] [--sources <dir>] [--fetch]
//
//   --gta-data  folder holding mloInteriors.json (DurtyFree dump). Defaults to DISDEV_GTA_DATA. Without it, check 2
//               only looks at the entry points themselves.
//   --sources   cache folder of the cited source files. Defaults to DISDEV_IPL_SOURCES. Without it, check 3 is skipped.
//   --fetch     downloads the cited files missing from the cache (public GitHub repositories, read only).
// Exit code 1 when a check finds an error. Warnings never fail.

import { existsSync, mkdirSync, readFileSync, readdirSync, writeFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const dataDir = resolve(here, '..', 'disdev-ipl', 'data');
const args = process.argv.slice(2);
let gtaData = process.env.DISDEV_GTA_DATA || null;
let sourcesDir = process.env.DISDEV_IPL_SOURCES || null;
let fetchMissing = false;
for (let i = 0; i < args.length; i++) {
  if (args[i] === '--gta-data') gtaData = args[++i];
  else if (args[i] === '--sources') sourcesDir = args[++i];
  else if (args[i] === '--fetch') fetchMissing = true;
  else {
    console.error(`Unknown option: ${args[i]}`);
    process.exit(1);
  }
}

const errors = [];
const warnings = [];
const err = (where, msg) => errors.push(`${where}: ${msg}`);
const warn = (where, msg) => warnings.push(`${where}: ${msg}`);

// ---------------------------------------------------------------------------
// Catalogue
// ---------------------------------------------------------------------------
const entries = [];
for (const file of readdirSync(dataDir).sort()) {
  if (!file.endsWith('.json') || file === 'index.json' || file === 'previews.json') continue;
  const raw = JSON.parse(readFileSync(join(dataDir, file), 'utf8'));
  const list = Array.isArray(raw) ? raw : raw.interiors || [];
  for (const e of list) entries.push({ file, e });
}
const previews = JSON.parse(readFileSync(join(dataDir, 'previews.json'), 'utf8'));

const setsOf = (e) => {
  const out = new Set();
  for (const list of Object.values(e.styleSets || {})) for (const s of list) out.add(s);
  for (const o of Object.values(e.options || {})) for (const s of o.sets || []) out.add(s);
  for (const g of Object.values(e.variants || {})) for (const v of Object.values(g.values)) for (const s of v.sets || []) out.add(s);
  for (const s of e.tint?.sets || []) out.add(s);
  for (const t of Object.values(e.tints || {})) for (const s of t.sets || []) out.add(s);
  return out;
};

// ---------------------------------------------------------------------------
// 1. Base sets of the styles
// ---------------------------------------------------------------------------
// A set whose name says it is the shell of the interior.
const BASE_NAME = /constant|geometry|shell/i;
// Styles that rightly lack a base set, with the proof. Anything else is an error.
const STYLE_EXEMPT = {
  'casinoheist.arcade.main/derelict/entity_set_constant_geometry':
    'S5 am_mp_arcade (func_7337): the arcade not renovated yet shows only the derelict sets; constant_geometry is the renovated decor',
  'biker.lab.meth/empty/meth_lab_setup': 'S6 bob74 dlc_bikers/meth.lua: the empty lab is meth_lab_empty alone (nothing set up yet)',
};

for (const { file, e } of entries) {
  const styleSets = e.styleSets || {};
  const styles = e.styles?.values || [];
  if (styles.length < 2) continue;
  const where = `${file} ${e.id}`;
  const all = new Set(styles.flatMap((s) => styleSets[s] || []));
  for (const set of all) {
    const having = styles.filter((s) => (styleSets[s] || []).includes(set));
    const missing = styles.filter((s) => !having.includes(s));
    if (missing.length === 0) continue;
    // a base set that some styles lack (a shell that IS one style, like the 3 shells of a garage, is no base set),
    // or (3 styles and more) a set every style has but one
    const base = BASE_NAME.test(set) && (having.length >= 2 || styles.length === 2);
    const suspect = base || (styles.length >= 3 && missing.length === 1 && having.length >= 2);
    if (!suspect) continue;
    for (const style of missing) {
      if (STYLE_EXEMPT[`${e.id}/${style}/${set}`]) continue;
      err(where, `style "${style}" lacks "${set}" that ${having.map((s) => `"${s}"`).join(', ')} ${having.length > 1 ? 'have' : 'has'}`);
    }
  }
}

// Choices limited to some styles (`styles`): a set they carry must not be part of another style's decor (it would
// be switched off with the choice in that style), and the style names must exist (validate-catalogue.mjs too).
let limited = 0;
for (const { file, e } of entries) {
  const where = `${file} ${e.id}`;
  const styles = e.styles?.values || [];
  const rows = [
    ...Object.entries(e.variants || {}).map(([g, def]) => [`variants.${g}`, def.styles, Object.values(def.values || {}).flatMap((v) => v.sets || [])]),
    ...Object.entries(e.options || {}).map(([n, o]) => [`options.${n}`, o.styles, o.sets || []]),
  ];
  for (const [label, only, sets] of rows) {
    if (!Array.isArray(only)) continue;
    limited++;
    for (const st of only) if (!styles.includes(st)) err(where, `${label}.styles: "${st}" is not a style of the place`);
    for (const st of styles.filter((x) => !only.includes(x))) {
      for (const set of sets) if ((e.styleSets?.[st] || []).includes(set)) err(where, `${label} exists only in ${only.join(', ')} but its set "${set}" is part of style "${st}"`);
    }
  }
}

// ---------------------------------------------------------------------------
// 2. Entry points
// ---------------------------------------------------------------------------
let origins = null; // archetype (lower case) -> [ { x, y, z } ]
if (gtaData && existsSync(join(gtaData, 'mloInteriors.json'))) {
  origins = new Map();
  for (const m of JSON.parse(readFileSync(join(gtaData, 'mloInteriors.json'), 'utf8'))) {
    const list = origins.get(m.Name.toLowerCase()) || [];
    for (const l of m.Locations || []) list.push({ x: l.Position.X, y: l.Position.Y, z: l.Position.Z });
    origins.set(m.Name.toLowerCase(), list);
  }
}
const dist = (a, b) => Math.hypot(a[0] - b.x, a[1] - b.y, a[2] - b.z);
let atOrigin = 0;
for (const { file, e } of entries) {
  const where = `${file} ${e.id}`;
  if (Array.isArray(e.entry) && Math.hypot(e.entry[0] - e.coords[0], e.entry[1] - e.coords[1]) < 0.5 && Math.abs(e.entry[2] - e.coords[2]) < 1) {
    err(where, 'entry is the same point as coords: give a walkable point (or null when coords is one)');
  }
  if (!origins || !e.archetype) continue;
  const p = Array.isArray(e.entry) ? e.entry : e.coords;
  for (const name of [].concat(e.archetype)) {
    const near = (origins.get(String(name).toLowerCase()) || []).find((o) => dist(p, o) < 1.5);
    if (near) {
      atOrigin++;
      if (Array.isArray(e.entry)) warn(where, `entry = origin of the MLO ${name}: the teleport lands under the floor (measure the entry point in game: /ipldebug entry)`);
      break;
    }
  }
}
if (!origins) warnings.push('entry points: MLO origins not checked (no mloInteriors.json, pass --gta-data or set DISDEV_GTA_DATA)');
const noEntry = entries.filter((x) => !Array.isArray(x.e.entry)).map((x) => x.e.id);
// candidate entry points from a source (entryVerified: false): the teleport tries them, then looks for a floor
const candidates = entries.filter((x) => Array.isArray(x.e.entry) && x.e.entryVerified === false).length;
for (const { file, e } of entries) {
  if ('entryVerified' in e && !Array.isArray(e.entry)) err(`${file} ${e.id}`, 'entryVerified without an entry point');
}
if (noEntry.length > 0) {
  warnings.push(
    `entry points: ${noEntry.length} place(s) without entry, the teleport looks for a floor at their coordinates (${atOrigin} at an MLO origin; measure them in game with /ipldebug entry): ${noEntry.join(', ')}`,
  );
}

// ---------------------------------------------------------------------------
// 3. Sources of the entity sets
// ---------------------------------------------------------------------------
const SOURCE_URLS = {
  S5: (name) => [`S5/${name}.c`, `https://raw.githubusercontent.com/Sainan/GTA-V-Decompiled-Scripts/master/decompiled_scripts/${name}.c`],
  S6: (path) => {
    const rel = path.replace(/^bob74_ipl\//, "");
    return [`S6/${rel}.lua`, `https://raw.githubusercontent.com/Bob74/bob74_ipl/master/${rel}.lua`];
  },
};
const fileText = new Map();
async function sourceText(code, ref) {
  const make = SOURCE_URLS[code];
  if (!make) return null;
  const [rel, url] = make(ref);
  if (fileText.has(rel)) return fileText.get(rel);
  const path = join(sourcesDir, rel);
  if (!existsSync(path) && fetchMissing) {
    const res = await fetch(url);
    if (res.ok) {
      mkdirSync(dirname(path), { recursive: true });
      writeFileSync(path, await res.text());
    } else {
      warn('sources', `cannot download ${url} (${res.status})`);
    }
  }
  const text = existsSync(path) ? readFileSync(path, 'utf8').toLowerCase() : null;
  fileText.set(rel, text);
  return text;
}

if (sourcesDir) {
  mkdirSync(sourcesDir, { recursive: true });
  for (const { file, e } of entries) {
    const where = `${file} ${e.id}`;
    const sets = setsOf(e);
    if (sets.size === 0) continue;
    const texts = [];
    let missingFile = false;
    for (const s of e.sources || []) {
      const [code, ref] = String(s).split(/:(.*)/s);
      // only "S5:<script>" and "S6:bob74_ipl/<path>" name a file; other source texts are notes
      if (!ref || !SOURCE_URLS[code] || !/^[A-Za-z0-9_./-]+$/.test(ref)) continue;
      const text = await sourceText(code, ref);
      if (text === null) missingFile = true;
      else texts.push(text);
    }
    if (texts.length === 0) {
      warn(where, missingFile ? 'cited source files not cached (run with --fetch)' : 'no S5/S6 file cited: entity sets not checked');
      continue;
    }
    for (const set of sets) {
      // whole name: a string in the game scripts, a string or a table key in bob74_ipl
      const name = set.toLowerCase().replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
      const needle = new RegExp(`(^|[^a-z0-9_])${name}([^a-z0-9_]|$)`, 'm');
      if (texts.some((t) => needle.test(t))) continue;
      // a numbered name the script builds: "Set_Dystopian_" then "0" and the number (StringIntConCat)
      const prefix = set.toLowerCase().match(/^(.*?)0?\d+$/);
      if (prefix && prefix[1].length > 3 && texts.some((t) => t.includes(`"${prefix[1]}"`))) continue;
      err(where, `entity set "${set}" is in none of the cited source files`);
    }
  }
} else {
  warnings.push('sources: not checked (pass --sources <cache dir> [--fetch] or set DISDEV_IPL_SOURCES)');
}

// ---------------------------------------------------------------------------
// 4. Pictures of the choices
// ---------------------------------------------------------------------------
// A value named like "nothing" has no picture on the purchase website (the picture shows the feature bought).
const NOTHING = /^(off|none|no|empty|nobed|default|basic|standard|down|low)$/i;
const byId = new Map(entries.map((x) => [x.e.id, x]));
const partial = (where, label, values, map, level) => {
  const pictured = values.filter((v) => map && map[v] !== undefined);
  if (pictured.length === 0 || pictured.length === values.length) return;
  const missing = values.filter((v) => !pictured.includes(v) && !NOTHING.test(v));
  if (missing.length === 0) return;
  (level === 'error' ? err : warn)(where, `${label}: ${missing.map((v) => `"${v}"`).join(', ')} without a picture while ${pictured.length} other value(s) have one`);
};
for (const [id, p] of Object.entries(previews)) {
  const x = byId.get(id);
  if (!x) continue; // validate-catalogue.mjs reports unknown ids
  const { file, e } = x;
  const where = `${file} ${id}`;
  partial(where, 'styles', e.styles?.values || [], p.styles, 'error');
  for (const [g, def] of Object.entries(e.variants || {})) partial(where, `variants.${g}`, Object.keys(def.values), p.variants?.[g], 'error');
  if (e.tint) {
    const values = [];
    for (let n = e.tint.min ?? 0; n <= e.tint.max; n++) values.push(String(n));
    partial(where, 'tints', values, p.tints, 'warn');
  }
  // the website pictures only some extras: an option without picture is a warning, not an error
  partial(where, 'options', Object.keys(e.options || {}), p.options, 'warn');
}
// Places with choices (styles, variants, options) and no picture at all in data/previews.json: one warning line, so
// a new place or a place given new choices is never left without its pictures unnoticed.
const unpictured = entries
  .filter(({ e }) => !previews[e.id])
  .filter(({ e }) => (e.styles?.values?.length || 0) > 1 || Object.keys(e.variants || {}).length > 0 || Object.keys(e.options || {}).length > 0)
  .map(({ e }) => e.id);
if (unpictured.length > 0) {
  warnings.push(`pictures: ${unpictured.length} place(s) with choices and no picture (data/previews.json): ${unpictured.join(', ')}`);
}

// ---------------------------------------------------------------------------
// 5. Picture dictionaries and game builds
// ---------------------------------------------------------------------------
// A picture comes from the dictionary of the update that added it: a place must not need an older build than its
// pictures (the menu would ask an older game for a dictionary it does not have). First update of each dictionary:
// pack of the website or app that shows it (decompiled scaleforms), build from the FiveM server commands page.
const DICT_BUILDS = [
  [/^DYN_MP_([0-9]+)$/, (m) => (Number(m[1]) <= 66 ? 1 : 1604)], // base listings; 72+ = mpapartment stilt houses
  [/^(DYN_DLC_APARTMENTS|DYN_GARAGE|DYN_OFFICE_[1-4]|DYN8_EXEC_DEFAULT|DYN_MPWH_GENERIC|MP_BWH_GENERIC)$/, () => 1604],
  [/^FORECLOSURES_(STYLE|MURAL|GUN_LOCKER|BIKE_SHOP|BUNKER|HANGAR|BASE|CLUB)$/, () => 1604],
  [/^MBA_GARAGE$/, () => 1604],
  [/^(CASINO_SUITES|FORECLOSURES_ARC)$/, () => 2060],
  [/^FORECLOSURES_AUTO$/, () => 2372],
  [/^(DYN8_EXEC_AGENCY|MP_AGENCY[0-3])$/, () => 2545],
  [/^FORECLOSURES_SALVAGE$/, () => 3095],
  [/^FORECLOSURES_BAIL$/, () => 3258],
  [/^MP_GARMENTFAC$/, () => 3407],
  [/^FORECLOSURES_(CARWASH|HELITOURS|WEEDSHOP)$/, () => 3570],
  [/^PRIX_LUXURY_MANSION(_INTERNAL)?$/, () => 3751],
  // locations of the Foreclosures site and the Warstock submarine (gallery: <txd>/<txd>_EXT, <txd>/<txd>_INT)
  [/^MP_(BNKR|HNGR|BASE|CLUB|CLUBH)[0-9]+$/, () => 1604],
  [/^MP_ARC[0-9]$/, () => 2060],
  [/^CANDC_SUB$/, () => 2189],
  [/^MP_AUTOSHOP[0-9]$/, () => 2372],
  [/^MP_SALVAGEYARD[0-9]$/, () => 3095],
  [/^MP_BAILOFFICE[0-9]$/, () => 3258],
  [/^MP_(CARWASH|HELITOURS|WEEDSHOP)$/, () => 3570],
];
const dictBuild = (dict) => {
  for (const [re, build] of DICT_BUILDS) {
    const m = dict.match(re);
    if (m) return build(m);
  }
  return null;
};
for (const [id, p] of Object.entries(previews)) {
  const x = byId.get(id);
  if (!x) continue;
  const refs = [p.main];
  for (const field of ['styles', 'tints', 'options']) refs.push(...Object.values(p[field] || {}));
  for (const values of Object.values(p.variants || {})) refs.push(...Object.values(values));
  if (Array.isArray(p.gallery)) refs.push(...p.gallery);
  for (const list of Object.values(p.styleGallery || {})) if (Array.isArray(list)) refs.push(...list);
  const minBuild = x.e.minBuild ?? 1;
  for (const dict of new Set(refs.filter((r) => typeof r === 'string').map((r) => r.split('/')[0]))) {
    const build = dictBuild(dict);
    if (build === null) warn(`${x.file} ${id}`, `picture dictionary "${dict}" is not in the build table of tools/check-places.mjs`);
    else if (build > minBuild) err(`${x.file} ${id}`, `picture dictionary "${dict}" needs build ${build}, the place only ${minBuild}`);
  }
}

// ---------------------------------------------------------------------------
// Output
// ---------------------------------------------------------------------------
for (const w of warnings) console.log(`WARN  ${w}`);
for (const e of errors) console.log(`ERROR ${e}`);
console.log(`\n${entries.length} places, ${limited} choice(s) limited to some styles, ${noEntry.length} without entry (${atOrigin} at an MLO origin), ${candidates} candidate entry point(s) to measure in game, ${errors.length} error(s), ${warnings.length} warning(s).`);
process.exit(errors.length > 0 ? 1 : 0);
