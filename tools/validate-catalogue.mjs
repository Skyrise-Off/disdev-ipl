/*
 * disdev-ipl - DisDev Studio
 * Support, updates and other scripts: https://discord.gg/DrSNm7w7tP
 * Released under the MIT License. See LICENSE.
 */

// Catalogue validator for disdev-ipl/data/*.json (format: docs/catalogue-format.md).
//
// Usage:
//   node tools/validate-catalogue.mjs [dataDir] [--gta-data <dir>] [--report] [--write-index]
//
//   dataDir      defaults to ../disdev-ipl/data (relative to this file)
//   --gta-data   folder holding ipls.json and mloInteriors.json (DurtyFree dumps); enables the
//                S1/S2 cross-checks. Also read from the DISDEV_GTA_DATA environment variable.
//   --report     prints counts per file and family, and the entries still missing data.
//   --write-index  writes data/index.json (the list of data files read by the resource).
//
// Exit code: 0 when there is no error (warnings allowed), 1 otherwise.

import { readdirSync, readFileSync, existsSync, writeFileSync } from 'node:fs';
import { join, dirname, basename, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));

// ---------------------------------------------------------------------------
// Arguments
// ---------------------------------------------------------------------------
const args = process.argv.slice(2);
let dataDir = resolve(here, '..', 'disdev-ipl', 'data');
let gtaDataDir = process.env.DISDEV_GTA_DATA || null;
let report = false;
let writeIndex = false;
for (let i = 0; i < args.length; i++) {
  const a = args[i];
  if (a === '--gta-data') gtaDataDir = args[++i];
  else if (a === '--report') report = true;
  else if (a === '--write-index') writeIndex = true;
  else if (!a.startsWith('--')) dataDir = resolve(a);
  else {
    console.error(`Unknown option: ${a}`);
    process.exit(1);
  }
}

// ---------------------------------------------------------------------------
// Reference tables
// ---------------------------------------------------------------------------

// Pack -> sv_enforceGameBuild minimum (FiveM server commands page, 13/12/2026).
const PACKS_1604 = [
  'mpbeach', 'mpbusiness', 'mpbusiness2', 'mphipster', 'mpindependence', 'mppilot', 'mpheist',
  'mplts', 'mpluxe', 'mpluxe2', 'mpchristmas2', 'mpreplay', 'mplowrider', 'mplowrider2', 'mphalloween',
  'mpapartment', 'mpjanuary2016', 'mpvalentines2', 'mpexecutive', 'mpstunt', 'mpbiker', 'mpimportexport',
  'mpspecialraces', 'mpgunrunning', 'mpairraces', 'mpsmuggler', 'mpchristmas2017', 'mpassault',
  'mpbattle', 'mpchristmas2018',
];
const PACK_BUILDS = {
  basegame: 1,
  mpvinewood: 2060, mpheist3: 2060, mpsum: 2060,
  mpheist4: 2189,
  mptuner: 2372,
  mpsecurity: 2545,
  mpsum2: 2699,
  mpchristmas3: 2802,
  mp2023_01: 2944,
  mp2023_02: 3095,
  mp2024_01: 3258,
  mp2024_02: 3407,
  mp2025_01: 3570,
  mp2025_02: 3751,
  mp2026_01: 3889,
};
for (const p of PACKS_1604) PACK_BUILDS[p] = 1604;

// Packs absent from the v3717 dumps: no S1/S2 cross-check possible.
const PACKS_NOT_IN_DUMPS = new Set(['mp2026_01']);

const ENHANCED_BUILD = 3889;

function expectedBuild(dlc) {
  if (/^patchday\d+(ng)?$/.test(dlc)) return 1;
  if (dlc === 'mpg9ec' || dlc.endsWith('_g9ec')) return ENHANCED_BUILD;
  return PACK_BUILDS[dlc];
}
function isEnhancedPack(dlc) {
  return dlc === 'mpg9ec' || dlc.endsWith('_g9ec');
}

const GROUPS = new Set(['world', 'online', 'northyankton', 'cayoperico']);
const SIGNAGE = new Set(['organisation_name', 'biker_club_name']);
const SPECIAL_EXACT = new Set(['northyankton', 'cayoperico-island', 'yachtWater', 'officeSafeDoors']);
const NUM = '-?\\d+(?:\\.\\d+)?';
const OBJECT_RE = new RegExp(`^[A-Za-z0-9_]+@${NUM},${NUM},${NUM},${NUM}(?:,${NUM},${NUM})?(?:~\\d+)?(?:#[A-Za-z0-9_]+)?$`);
const SPECIAL_PREFIX = ['exteriorCull:', 'mansionGenericSwap:', 'hideModel:', 'object:'];

const KNOWN_KEYS = new Set([
  'id', 'name', 'family', 'group', 'dlc', 'minBuild', 'enhancedOnly', 'coords', 'entry', 'entryVerified', 'archetype',
  'radius', 'default', 'ipls', 'styles', 'styleSets', 'variants', 'tint', 'tints', 'options',
  'timecycles', 'exclusiveWith', 'signage', 'special', 'sources', 'verified', 'notes', 'yacht',
  'roomStays', 'partOf',
]);
const REQUIRED_KEYS = [
  'id', 'name', 'family', 'group', 'dlc', 'minBuild', 'enhancedOnly', 'coords', 'entry', 'archetype',
  'radius', 'default', 'ipls', 'styles', 'tint', 'options', 'timecycles', 'exclusiveWith', 'signage',
  'sources', 'verified',
];

// Map limits (with margin): main map, Cayo Perico, North Yankton, interiors far below ground or in the sky.
const BOUNDS = { minXY: -8000, maxXY: 8000, minZ: -300, maxZ: 3000 };

// ---------------------------------------------------------------------------
// Reporting helpers
// ---------------------------------------------------------------------------
const errors = [];
const warnings = [];
const err = (where, msg) => errors.push(`${where}: ${msg}`);
const warn = (where, msg) => warnings.push(`${where}: ${msg}`);

const isObj = (v) => v !== null && typeof v === 'object' && !Array.isArray(v);
const isStr = (v) => typeof v === 'string' && v.length > 0;
const isNum = (v) => typeof v === 'number' && Number.isFinite(v);
const isInt = (v) => Number.isInteger(v);

function checkStringList(where, list, label) {
  if (!Array.isArray(list)) {
    err(where, `${label} must be an array`);
    return [];
  }
  const seen = new Set();
  for (const s of list) {
    if (!isStr(s)) {
      err(where, `${label} contains a non-string or empty value`);
      continue;
    }
    const key = s.toLowerCase();
    if (seen.has(key)) err(where, `${label} lists "${s}" twice`);
    seen.add(key);
    if (/\s/.test(s)) warn(where, `${label} entry "${s}" contains whitespace`);
  }
  return list.filter(isStr);
}

function checkTint(where, t, label) {
  if (!isObj(t)) {
    err(where, `${label} must be an object or null`);
    return;
  }
  const sets = checkStringList(where, t.sets, `${label}.sets`);
  if (sets.length === 0) err(where, `${label}.sets is empty`);
  if (!isInt(t.max) || t.max < 0) err(where, `${label}.max must be an integer >= 0`);
  const min = t.min === undefined ? 0 : t.min;
  if (!isInt(min) || min < 0 || (isInt(t.max) && min > t.max)) err(where, `${label}.min must be an integer from 0 to max`);
  if (!isInt(t.default)) err(where, `${label}.default must be an integer`);
  else if (isInt(t.max) && (t.default < min || t.default > t.max)) err(where, `${label}.default ${t.default} is outside [${min}, ${t.max}]`);
}

// ---------------------------------------------------------------------------
// Load optional S1 / S2 dumps
// ---------------------------------------------------------------------------
let s1Names = null; // lower-case IPL names
let s2Archetypes = null; // lower-case MLO archetype names
if (gtaDataDir) {
  const iplsPath = join(gtaDataDir, 'ipls.json');
  const mloPath = join(gtaDataDir, 'mloInteriors.json');
  if (existsSync(iplsPath)) {
    s1Names = new Set(JSON.parse(readFileSync(iplsPath, 'utf8')).map((e) => String(e.Name).toLowerCase()));
  } else warn('gta-data', `${iplsPath} not found, S1 checks skipped`);
  if (existsSync(mloPath)) {
    const mlo = JSON.parse(readFileSync(mloPath, 'utf8'));
    s2Archetypes = new Set(mlo.map((e) => String(e.Name).toLowerCase()));
    if (s1Names) {
      // MloName of IPL entries are archetypes too.
      for (const e of JSON.parse(readFileSync(iplsPath, 'utf8'))) if (e.MloName) s2Archetypes.add(String(e.MloName).toLowerCase());
    }
  } else warn('gta-data', `${mloPath} not found, S2 checks skipped`);
}

// ---------------------------------------------------------------------------
// Load catalogue
// ---------------------------------------------------------------------------
if (!existsSync(dataDir)) {
  console.error(`Data folder not found: ${dataDir}`);
  process.exit(1);
}
// data/index.json lists the files the resource reads (one LoadResourceFile per file, no probing of missing packs)
// previews.json is not a catalogue file: names of the game pictures of the menu, checked below
const PREVIEWS = 'previews.json';
const files = readdirSync(dataDir)
  .filter((f) => f.endsWith('.json') && f !== 'index.json' && f !== PREVIEWS)
  .sort();
const indexPath = join(dataDir, 'index.json');
if (writeIndex) {
  writeFileSync(indexPath, JSON.stringify({ files }, null, 2) + '\n');
  console.log(`data/index.json written (${files.length} files)`);
}
const all = []; // { file, entry }
for (const file of files) {
  let parsed;
  try {
    parsed = JSON.parse(readFileSync(join(dataDir, file), 'utf8'));
  } catch (e) {
    err(file, `invalid JSON (${e.message})`);
    continue;
  }
  // a plain array, or { "interiors": [...], "signage": {...} } (docs/catalogue-format.md)
  const list = Array.isArray(parsed) ? parsed : isObj(parsed) && Array.isArray(parsed.interiors) ? parsed.interiors : null;
  if (!list) {
    err(file, 'the file must hold a JSON array of interiors or { "interiors": [...] }');
    continue;
  }
  for (const entry of list) all.push({ file, entry });
}
{
  let listed = null;
  try {
    listed = JSON.parse(readFileSync(indexPath, 'utf8')).files;
  } catch {
    listed = null;
  }
  if (!Array.isArray(listed) || listed.slice().sort().join('|') !== files.join('|')) {
    err('index.json', 'missing or out of date: run node tools/validate-catalogue.mjs --write-index');
  }
}

// ---------------------------------------------------------------------------
// Per-entry checks
// ---------------------------------------------------------------------------
const byId = new Map();
const iplOwners = new Map(); // lower-case ipl -> [ids] (base IPLs only)

for (const { file, entry: e } of all) {
  const where = `${file} ${isObj(e) && isStr(e.id) ? e.id : '(no id)'}`;
  if (!isObj(e)) {
    err(file, 'an array item is not an object');
    continue;
  }

  for (const k of REQUIRED_KEYS) if (!(k in e)) err(where, `missing field "${k}"`);
  for (const k of Object.keys(e)) if (!KNOWN_KEYS.has(k)) warn(where, `unknown field "${k}"`);

  // identity
  if (!isStr(e.id) || !/^[a-z0-9]+(\.[a-z0-9_]+)+$/.test(e.id)) err(where, 'id must look like family.type.place (lower case, dots)');
  else if (byId.has(e.id)) err(where, `duplicate id (also in ${byId.get(e.id).file})`);
  else byId.set(e.id, { file, e });
  if (!isStr(e.name)) err(where, 'name must be a non-empty string');
  if (!isStr(e.family)) err(where, 'family must be a non-empty string');
  if (!GROUPS.has(e.group)) err(where, `group must be one of ${[...GROUPS].join(', ')}`);

  // pack and build
  if (!isStr(e.dlc)) err(where, 'dlc must be a non-empty string');
  else {
    const pack = basename(file, '.json');
    if (pack !== e.dlc) err(where, `dlc "${e.dlc}" does not match its file (${pack}.json)`);
    const want = expectedBuild(e.dlc);
    if (want === undefined) warn(where, `pack "${e.dlc}" is not in the build table`);
    else if (e.minBuild !== want) err(where, `minBuild ${e.minBuild} differs from the pack table (${want})`);
    if (isEnhancedPack(e.dlc) && e.enhancedOnly !== true) err(where, 'a *_g9ec / mpg9ec entry must be enhancedOnly');
  }
  if (!isInt(e.minBuild) || e.minBuild < 1) err(where, 'minBuild must be an integer >= 1');
  if (typeof e.enhancedOnly !== 'boolean') err(where, 'enhancedOnly must be a boolean');

  // position
  if (!Array.isArray(e.coords) || e.coords.length !== 3 || !e.coords.every(isNum)) err(where, 'coords must be [x, y, z] numbers');
  else {
    const [x, y, z] = e.coords;
    if (x < BOUNDS.minXY || x > BOUNDS.maxXY || y < BOUNDS.minXY || y > BOUNDS.maxXY || z < BOUNDS.minZ || z > BOUNDS.maxZ) {
      err(where, `coords out of map bounds (${e.coords.join(', ')})`);
    }
    if (x === 0 && y === 0) warn(where, 'coords at the map origin (placeholder?)');
  }
  if (e.entry !== null && (!Array.isArray(e.entry) || e.entry.length !== 4 || !e.entry.every(isNum))) err(where, 'entry must be [x, y, z, heading] or null');
  // yacht: { at: [x, y, z, heading], jacuzzi } = the superstructure choices are built by the resource
  // (shared/yacht.lua), so the entry carries no styles, styleSets or variants
  if ('yacht' in e) {
    const y = e.yacht;
    if (!isObj(y) || !Array.isArray(y.at) || y.at.length !== 4 || !y.at.every((n) => typeof n === 'number' && Number.isFinite(n))) {
      err(where, 'yacht must be { at: [x, y, z, heading], jacuzzi }');
    } else if ('jacuzzi' in y && typeof y.jacuzzi !== 'boolean') err(where, 'yacht.jacuzzi must be a boolean');
    if (e.styles !== null || 'styleSets' in e || 'variants' in e) err(where, 'a yacht gets its styles and variants from "yacht": styles null, no styleSets or variants');
  }
  // entryVerified: false = a candidate point taken from a source, not yet measured in game (absent = measured)
  if ('entryVerified' in e) {
    if (typeof e.entryVerified !== 'boolean') err(where, 'entryVerified must be a boolean');
    else if (e.entry === null) err(where, 'entryVerified without an entry point');
    else if (e.entryVerified) warn(where, 'entryVerified: true is the default, leave it out');
  }
  if (!isNum(e.radius) || e.radius <= 0 || e.radius > 3000) err(where, 'radius must be a number in ]0, 3000]');
  if (typeof e.default !== 'boolean') err(where, 'default must be a boolean');

  // archetype
  const archetypes = e.archetype === null ? [] : Array.isArray(e.archetype) ? e.archetype : [e.archetype];
  if (e.archetype !== null && !archetypes.every(isStr)) err(where, 'archetype must be a string, an array of strings or null');
  if (s2Archetypes && isStr(e.dlc) && !PACKS_NOT_IN_DUMPS.has(e.dlc)) {
    for (const a of archetypes) if (isStr(a) && !s2Archetypes.has(a.toLowerCase())) err(where, `archetype "${a}" not found in S2/S1`);
  }

  // IPLs
  const iplNames = [];
  if (!isObj(e.ipls)) err(where, 'ipls must be an object { base, byStyle, remove? }');
  else {
    const base = checkStringList(where, e.ipls.base, 'ipls.base');
    iplNames.push(...base);
    for (const name of base) {
      const k = name.toLowerCase();
      if (!iplOwners.has(k)) iplOwners.set(k, []);
      iplOwners.get(k).push(e.id);
    }
    if (!isObj(e.ipls.byStyle)) err(where, 'ipls.byStyle must be an object');
    else for (const [style, list] of Object.entries(e.ipls.byStyle)) iplNames.push(...checkStringList(where, list, `ipls.byStyle.${style}`));
    if ('remove' in e.ipls) {
      const remove = checkStringList(where, e.ipls.remove, 'ipls.remove');
      for (const r of remove) if (base.some((b) => b.toLowerCase() === r.toLowerCase())) err(where, `"${r}" is both requested and removed`);
      iplNames.push(...remove);
    }
    if ('room' in e.ipls) iplNames.push(...checkStringList(where, e.ipls.room, 'ipls.room'));
    for (const k of Object.keys(e.ipls)) if (!['base', 'byStyle', 'remove', 'room'].includes(k)) warn(where, `unknown ipls field "${k}"`);
  }

  // styles
  const styleValues = new Set();
  if (e.styles !== null) {
    if (!isObj(e.styles)) err(where, 'styles must be an object or null');
    else {
      const values = checkStringList(where, e.styles.values, 'styles.values');
      if (values.length === 0) err(where, 'styles.values is empty');
      values.forEach((v) => styleValues.add(v));
      if (!styleValues.has(e.styles.default)) err(where, `styles.default "${e.styles.default}" is not in styles.values`);
    }
  }
  const byStyle = isObj(e.ipls) && isObj(e.ipls.byStyle) ? e.ipls.byStyle : {};
  const styleSets = e.styleSets === undefined ? {} : e.styleSets;
  if (e.styleSets !== undefined && !isObj(e.styleSets)) err(where, 'styleSets must be an object');
  for (const k of Object.keys(byStyle)) if (!styleValues.has(k)) err(where, `ipls.byStyle key "${k}" is not a style value`);
  if (isObj(styleSets)) {
    for (const [k, list] of Object.entries(styleSets)) {
      if (!styleValues.has(k)) err(where, `styleSets key "${k}" is not a style value`);
      checkStringList(where, list, `styleSets.${k}`);
    }
  }
  for (const v of styleValues) if (!(v in byStyle) && !(isObj(styleSets) && v in styleSets)) err(where, `style "${v}" is carried by neither ipls.byStyle nor styleSets`);

  // tints
  if (e.tint !== null) checkTint(where, e.tint, 'tint');
  if (e.tints !== undefined) {
    if (!isObj(e.tints)) err(where, 'tints must be an object');
    else for (const [k, t] of Object.entries(e.tints)) checkTint(where, t, `tints.${k}`);
  }

  // optional `styles` of a variant group or an option: the styles where it exists (absent = every style)
  const checkOnlyStyles = (list, label) => {
    if (list === undefined) return;
    const names = checkStringList(where, list, label);
    if (names.length === 0) err(where, `${label} is empty (leave it out: every style)`);
    if (styleValues.size === 0) err(where, `${label} needs styles on the interior`);
    else for (const n of names) if (!styleValues.has(n)) err(where, `${label} has "${n}" that is not a style value`);
    if (names.length > 0 && names.length === styleValues.size) warn(where, `${label} lists every style: leave it out`);
  };

  // objects placed by the game script (options and variant values): model@x,y,z,heading[,pitch,roll][~tint][#room]
  const checkObjects = (list, label) => {
    if (list === undefined) return [];
    const names = checkStringList(where, list, label);
    for (const n of names) if (!OBJECT_RE.test(n)) err(where, `${label}: "${n}" must be model@x,y,z,heading[,pitch,roll][~tint][#room]`);
    return names;
  };

  // variants
  if (e.variants !== undefined) {
    if (!isObj(e.variants)) err(where, 'variants must be an object');
    else {
      for (const [g, v] of Object.entries(e.variants)) {
        const w = `variants.${g}`;
        if (!isObj(v) || !isObj(v.values) || Object.keys(v.values).length === 0) {
          err(where, `${w} must be { default, values: { ... } } with at least one value`);
          continue;
        }
        if (v.default !== null && !(v.default in v.values)) err(where, `${w}.default "${v.default}" is not one of its values`);
        checkOnlyStyles(v.styles, `${w}.styles`);
        for (const [val, def] of Object.entries(v.values)) {
          if (!isObj(def)) {
            err(where, `${w}.values.${val} must be an object { sets?, ipls?, objects? }`);
            continue;
          }
          const sets = def.sets === undefined ? [] : checkStringList(where, def.sets, `${w}.values.${val}.sets`);
          const ipls = def.ipls === undefined ? [] : checkStringList(where, def.ipls, `${w}.values.${val}.ipls`);
          const objects = checkObjects(def.objects, `${w}.values.${val}.objects`);
          iplNames.push(...ipls);
          if (sets.length === 0 && ipls.length === 0 && objects.length === 0) err(where, `${w}.values.${val} has no sets, ipls or objects`);
        }
      }
    }
  }

  // options
  if (!isObj(e.options)) err(where, 'options must be an object');
  else {
    for (const [name, o] of Object.entries(e.options)) {
      const w = `options.${name}`;
      if (!isObj(o)) {
        err(where, `${w} must be an object`);
        continue;
      }
      // "sets" may be omitted when the option only carries IPLs or objects
      const sets = o.sets === undefined && (o.ipls !== undefined || o.objects !== undefined) ? [] : checkStringList(where, o.sets, `${w}.sets`);
      const ipls = o.ipls === undefined ? [] : checkStringList(where, o.ipls, `${w}.ipls`);
      const objects = checkObjects(o.objects, `${w}.objects`);
      iplNames.push(...ipls);
      if (sets.length === 0 && ipls.length === 0 && objects.length === 0) err(where, `${w} has no sets, ipls or objects`);
      if (typeof o.default !== 'boolean') err(where, `${w}.default must be a boolean`);
      checkOnlyStyles(o.styles, `${w}.styles`);
    }
    // numbered options (cash_01, plushie_01...) are one row of the menu when 3 or more share a name: same styles
    const series = new Map();
    for (const [name, o] of Object.entries(e.options)) {
      const m = name.match(/^(.*?)_?(\d+)$/);
      if (!m || !m[1] || !isObj(o)) continue;
      const list = series.get(m[1]) || [];
      list.push([name, JSON.stringify([...(o.styles || [])].sort())]);
      series.set(m[1], list);
    }
    for (const [prefix, list] of series) {
      if (list.length >= 3 && new Set(list.map((x) => x[1])).size > 1) err(where, `options ${prefix}_*: every numbered option of the series needs the same styles`);
    }
  }

  // misc
  if (!Array.isArray(e.timecycles)) err(where, 'timecycles must be an array');
  if (!Array.isArray(e.exclusiveWith) || !e.exclusiveWith.every(isStr)) err(where, 'exclusiveWith must be an array of ids');
  if (e.signage !== null && !SIGNAGE.has(e.signage)) err(where, `signage must be null or one of ${[...SIGNAGE].join(', ')}`);
  if (e.special !== undefined) {
    for (const s of checkStringList(where, e.special, 'special')) {
      if (!SPECIAL_EXACT.has(s) && !SPECIAL_PREFIX.some((p) => s.startsWith(p) && s.length > p.length)) err(where, `unknown special tag "${s}"`);
    }
  }
  if (!Array.isArray(e.sources) || e.sources.length === 0 || !e.sources.every(isStr)) err(where, 'sources must be a non-empty array of strings');
  if (e.verified !== null && !(isStr(e.verified) && /^\d+-(legacy|enhanced)$/.test(e.verified))) err(where, 'verified must be null or "<build>-legacy|enhanced"');
  if (e.roomStays !== undefined && typeof e.roomStays !== 'boolean') err(where, 'roomStays must be true or false');
  if (e.partOf !== undefined && !isStr(e.partOf)) err(where, 'partOf must be the id of another place');
  if (e.notes !== undefined && !isStr(e.notes)) err(where, 'notes must be a non-empty string');

  // the entry must do something
  const hasSets = (isObj(styleSets) && Object.keys(styleSets).length > 0) || e.tint !== null || (isObj(e.options) && Object.keys(e.options).length > 0) || (isObj(e.variants) && Object.keys(e.variants).length > 0);
  if (iplNames.length === 0 && !hasSets && !(e.special && e.special.length)) warn(where, 'no IPL, entity set or special behaviour (listing only)');

  // S1 cross-check of IPL names
  if (s1Names && isStr(e.dlc) && !PACKS_NOT_IN_DUMPS.has(e.dlc)) {
    for (const n of iplNames) if (!s1Names.has(n.toLowerCase())) warn(where, `IPL "${n}" not found in S1 (ipls.json v3717)`);
  }
}

// ---------------------------------------------------------------------------
// Cross-entry checks
// ---------------------------------------------------------------------------
for (const [id, { file, e }] of byId) {
  const where = `${file} ${id}`;
  if (!Array.isArray(e.exclusiveWith)) continue;
  for (const other of e.exclusiveWith) {
    if (other === id) {
      err(where, 'exclusiveWith lists itself');
      continue;
    }
    const o = byId.get(other);
    if (!o) {
      err(where, `exclusiveWith "${other}" is not a known id`);
      continue;
    }
    if (!Array.isArray(o.e.exclusiveWith) || !o.e.exclusiveWith.includes(id)) err(where, `exclusiveWith "${other}" is not reciprocal`);
    if (e.default === true && o.e.default === true) err(where, `exclusive with "${other}" but both are active by default`);
  }
}
for (const [ipl, owners] of iplOwners) {
  if (owners.length > 1) warn('ipls', `"${ipl}" is requested by several entries: ${owners.join(', ')}`);
}

// ---------------------------------------------------------------------------
// Pictures of the menu (data/previews.json): names only, every key must exist in the catalogue
// ---------------------------------------------------------------------------
const PICTURE_REF = /^[A-Za-z0-9_]+\/[A-Za-z0-9_]+$/;
const PREVIEW_KEYS = new Set(['main', 'styles', 'tints', 'options', 'variants', 'gallery', 'styleGallery', 'source', 'verified']);
/** Most pictures of one gallery (the menu shows them one at a time; more would be a list, not a gallery). */
const GALLERY_MAX = 24;
let pictureCount = 0;
const checkPictureRef = (where, ref) => {
  if (typeof ref !== 'string' || !PICTURE_REF.test(ref)) err(where, `picture "${ref}" must look like dict/texture`);
  else pictureCount++;
};
const checkPictureMap = (where, map, allowed) => {
  if (!isObj(map)) {
    err(where, 'must be an object');
    return;
  }
  for (const [k, ref] of Object.entries(map)) {
    if (!allowed(k)) err(where, `"${k}" is not a value of this interior`);
    checkPictureRef(`${where}.${k}`, ref);
  }
};
// gallery: more pictures of the place, in order (a list of dict/texture, no duplicate, not the main picture again)
const checkGallery = (where, list, main) => {
  if (!Array.isArray(list) || list.length === 0) return err(where, 'must be a non-empty list of pictures');
  if (list.length > GALLERY_MAX) err(where, `${list.length} pictures, ${GALLERY_MAX} at most`);
  const seen = new Set();
  list.forEach((ref, i) => {
    checkPictureRef(`${where}[${i + 1}]`, ref);
    if (ref === main) err(`${where}[${i + 1}]`, 'is the main picture (already shown first)');
    if (seen.has(ref)) err(`${where}[${i + 1}]`, `"${ref}" twice`);
    seen.add(ref);
  });
};
const checkPreview = (id, p) => {
  const where = `${PREVIEWS} ${id}`;
  const known = byId.get(id);
  if (!known) return err(where, 'unknown interior id');
  if (!isObj(p)) return err(where, 'must be an object');
  const e = known.e;
  for (const k of Object.keys(p)) if (!PREVIEW_KEYS.has(k)) err(where, `unknown field "${k}"`);
  if (!isStr(p.source)) err(where, 'source must say where the names come from');
  // verified = the parts whose names were checked in the game scripts (the rest is deduced): 'main', 'styles', 'tints',
  // 'options', 'variants.<group>', 'gallery' or 'styleGallery', each present in this entry
  if ('verified' in p) {
    if (!Array.isArray(p.verified) || !p.verified.every(isStr)) err(where, 'verified must be a list of parts');
    else {
      for (const part of p.verified) {
        const [k, g] = part.split('.');
        const ok = g === undefined ? k in p : k === 'variants' && isObj(p.variants) && g in p.variants;
        if (!ok) err(where, `verified "${part}" is not a part of this entry`);
      }
    }
  }
  checkPictureRef(`${where}.main`, p.main);
  if ('styles' in p) checkPictureMap(`${where}.styles`, p.styles, (k) => Array.isArray(e.styles?.values) && e.styles.values.includes(k));
  if ('tints' in p) {
    checkPictureMap(`${where}.tints`, p.tints, (k) => {
      const n = Number(k);
      return isObj(e.tint) && Number.isInteger(n) && n >= (e.tint.min ?? 0) && n <= e.tint.max;
    });
  }
  if ('options' in p) checkPictureMap(`${where}.options`, p.options, (k) => isObj(e.options) && k in e.options);
  if ('gallery' in p) checkGallery(`${where}.gallery`, p.gallery, p.main);
  // styleGallery: more pictures shown only while one style is chosen (style value -> list)
  if ('styleGallery' in p) {
    if (!isObj(p.styleGallery)) err(`${where}.styleGallery`, 'must be an object');
    for (const [k, list] of Object.entries(isObj(p.styleGallery) ? p.styleGallery : {})) {
      if (!(Array.isArray(e.styles?.values) && e.styles.values.includes(k))) err(`${where}.styleGallery`, `"${k}" is not a style of this interior`);
      checkGallery(`${where}.styleGallery.${k}`, list, p.main);
    }
  }
  if (!('variants' in p)) return;
  if (!isObj(p.variants)) return err(`${where}.variants`, 'must be an object');
  for (const [g, map] of Object.entries(p.variants)) {
    const values = isObj(e.variants) && isObj(e.variants[g]) ? e.variants[g].values : null;
    if (!isObj(values)) err(`${where}.variants`, `"${g}" is not a variant group of this interior`);
    else checkPictureMap(`${where}.variants.${g}`, map, (k) => k in values);
  }
};
if (existsSync(join(dataDir, PREVIEWS))) {
  let previews = null;
  try {
    previews = JSON.parse(readFileSync(join(dataDir, PREVIEWS), 'utf8'));
  } catch (e) {
    err(PREVIEWS, `invalid JSON (${e.message})`);
  }
  if (previews !== null && !isObj(previews)) err(PREVIEWS, 'must hold one object per interior id');
  for (const [id, p] of Object.entries(isObj(previews) ? previews : {})) checkPreview(id, p);
}

// ---------------------------------------------------------------------------
// Output
// ---------------------------------------------------------------------------
if (report) {
  const perFile = new Map();
  const perFamily = new Map();
  let nullArchetype = [];
  let nullEntry = 0;
  let candidateEntry = 0;
  for (const { file, entry: e } of all) {
    if (!isObj(e)) continue;
    perFile.set(file, (perFile.get(file) || 0) + 1);
    perFamily.set(e.family, (perFamily.get(e.family) || 0) + 1);
    if (e.archetype === null) nullArchetype.push(e.id);
    if (e.entry === null) nullEntry++;
    else if (e.entryVerified === false) candidateEntry++;
  }
  console.log(`Entries: ${all.length} in ${files.length} file(s)`);
  console.log('\nPer file:');
  for (const [f, n] of perFile) console.log(`  ${f.padEnd(24)} ${n}`);
  console.log('\nPer family:');
  for (const [f, n] of [...perFamily].sort()) console.log(`  ${String(f).padEnd(24)} ${n}`);
  console.log(`\nEntries without entry point: ${nullEntry}, with a candidate entry point not measured yet: ${candidateEntry}`);
  console.log(`Entries without verified archetype (${nullArchetype.length}):`);
  for (const id of nullArchetype) console.log(`  ${id}`);
  console.log('');
}

for (const w of warnings) console.log(`WARN  ${w}`);
for (const e of errors) console.log(`ERROR ${e}`);
console.log(`\n${all.length} entries, ${pictureCount} picture name(s), ${errors.length} error(s), ${warnings.length} warning(s).`);
process.exit(errors.length > 0 ? 1 : 0);
