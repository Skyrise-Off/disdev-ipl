/*
 * disdev-ipl - DisDev Studio
 * Support, updates and other scripts: https://discord.gg/DrSNm7w7tP
 * Released under the MIT License. See LICENSE.
 */

// S5 helper: compares the catalogue entity sets with the decompiled game scripts (build 3889).
// Reads the scripts, writes nothing but its report on stdout. No game file is copied anywhere.
//
// Usage:
//   node tools/s5-extract.mjs <scriptsDir> [--catalogue <dataDir>] [--json]
//
//   scriptsDir   folder of decompiled *.c scripts (clone of the decompiled scripts repository,
//                build 3889 branch; see docs/catalogue-format.md)
//   --catalogue  defaults to ../disdev-ipl/data
//   --json       machine-readable output
//   --strict     exit code 1 when a catalogue set is never seen in the scripts (used by tools/check.mjs)
//
// Two passes:
//   1. every string literal passed directly to ACTIVATE_INTERIOR_ENTITY_SET,
//      DEACTIVATE_INTERIOR_ENTITY_SET or SET_INTERIOR_ENTITY_SET_TINT_INDEX (and the old
//      _SET_INTERIOR_ENTITY_SET_COLOR name), with script and line;
//   2. every entity set of the catalogue looked up as a string literal anywhere in the scripts
//      (the game often passes names through wrapper functions, which pass 1 cannot follow).
// Names built at run time (StringCopy of a prefix followed by StringIntConCat, e.g. "Floor_vinyl_0"
// + 1..9) count as seen when a catalogue set is that prefix followed by digits.
// Result: catalogue sets never seen in the scripts (to check), and sets seen in pass 1 that the
// catalogue does not list (candidates).

import { readdirSync, readFileSync, statSync, existsSync } from 'node:fs';
import { join, dirname, resolve, relative } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const args = process.argv.slice(2);
let scriptsDir = null;
let dataDir = resolve(here, '..', 'disdev-ipl', 'data');
let asJson = false;
let strict = false;
for (let i = 0; i < args.length; i++) {
  if (args[i] === '--catalogue') dataDir = resolve(args[++i]);
  else if (args[i] === '--json') asJson = true;
  else if (args[i] === '--strict') strict = true;
  else if (!args[i].startsWith('--')) scriptsDir = resolve(args[i]);
}
if (!scriptsDir || !existsSync(scriptsDir)) {
  console.error('Usage: node tools/s5-extract.mjs <scriptsDir> [--catalogue <dataDir>] [--json] [--strict]');
  process.exit(1);
}

// ---------------------------------------------------------------------------
// Catalogue: every entity set name, with the ids that use it
// ---------------------------------------------------------------------------
const catalogueSets = new Map(); // lower-case set -> { name, ids:Set }
function addSet(name, id) {
  const k = name.toLowerCase();
  if (!catalogueSets.has(k)) catalogueSets.set(k, { name, ids: new Set() });
  catalogueSets.get(k).ids.add(id);
}
// data files: a plain array, or { "interiors": [...], "signage": {...} } (docs/catalogue-format.md); previews.json and
// index.json hold no interior
for (const file of readdirSync(dataDir).filter((f) => f.endsWith('.json') && f !== 'index.json' && f !== 'previews.json')) {
  const raw = JSON.parse(readFileSync(join(dataDir, file), 'utf8'));
  for (const e of Array.isArray(raw) ? raw : raw.interiors || []) {
    const lists = [];
    if (e.styleSets) lists.push(...Object.values(e.styleSets));
    if (e.tint) lists.push(e.tint.sets);
    if (e.tints) lists.push(...Object.values(e.tints).map((t) => t.sets));
    if (e.options) lists.push(...Object.values(e.options).map((o) => o.sets || []));
    if (e.variants) for (const v of Object.values(e.variants)) lists.push(...Object.values(v.values).map((x) => x.sets || []));
    for (const list of lists) for (const s of list) addSet(s, e.id);
  }
}

// ---------------------------------------------------------------------------
// Scripts
// ---------------------------------------------------------------------------
function* walk(dir) {
  for (const name of readdirSync(dir)) {
    const p = join(dir, name);
    const st = statSync(p);
    if (st.isDirectory()) {
      if (name === '.git') continue;
      yield* walk(p);
    } else if (name.endsWith('.c')) yield p;
  }
}

const NATIVE_CALL = /(ACTIVATE_INTERIOR_ENTITY_SET|DEACTIVATE_INTERIOR_ENTITY_SET|SET_INTERIOR_ENTITY_SET_TINT_INDEX|_SET_INTERIOR_ENTITY_SET_COLOR)\s*\(([^;]*)\)/g;
const STRING_LITERAL = /"((?:[^"\\]|\\.)*)"/g;

const directUses = new Map(); // lower-case set -> { name, uses: [{ script, line, native }] }
const literalSeen = new Map(); // lower-case catalogue set -> [script:line]
const COPY_CALL = /StringCopy\([^,]+,\s*"((?:[^"\\]|\\.)*)"/;
const prefixes = new Map(); // lower-case prefix completed by StringIntConCat -> script:line

for (const path of walk(scriptsDir)) {
  const script = relative(scriptsDir, path);
  const lines = readFileSync(path, 'utf8').split('\n');
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    if (line.indexOf('"') === -1) continue;

    // pass 1
    NATIVE_CALL.lastIndex = 0;
    let m;
    while ((m = NATIVE_CALL.exec(line)) !== null) {
      STRING_LITERAL.lastIndex = 0;
      let s;
      while ((s = STRING_LITERAL.exec(m[2])) !== null) {
        const k = s[1].toLowerCase();
        if (!directUses.has(k)) directUses.set(k, { name: s[1], uses: [] });
        directUses.get(k).uses.push({ script, line: i + 1, native: m[1] });
      }
    }

    // names built from a prefix and a number
    // (next line, or a few lines further on the same variable: a switch picks the prefix, then a "0" may pad the number)
    const copy = COPY_CALL.exec(line);
    if (copy) {
      const target = line.match(/StringCopy\(([^,]+),/)[1].trim();
      for (let j = i + 1; j < Math.min(lines.length, i + 16); j++) {
        if (j === i + 1 ? lines[j].includes('StringIntConCat') : lines[j].includes(`StringIntConCat(${target},`)) {
          const k = copy[1].toLowerCase();
          if (!prefixes.has(k)) prefixes.set(k, `${script}:${i + 1}`);
          break;
        }
      }
    }

    // pass 2
    STRING_LITERAL.lastIndex = 0;
    let s;
    while ((s = STRING_LITERAL.exec(line)) !== null) {
      const k = s[1].toLowerCase();
      if (catalogueSets.has(k)) {
        if (!literalSeen.has(k)) literalSeen.set(k, []);
        const list = literalSeen.get(k);
        if (list.length < 5) list.push(`${script}:${i + 1}`);
      }
    }
  }
}

for (const [k, c] of catalogueSets) {
  if (literalSeen.has(k)) continue;
  const m = /^(.*?)(\d+)$/.exec(k);
  if (!m) continue;
  // the prefix may already hold leading digits ("floor_vinyl_0" + 1)
  for (let cut = 0; cut <= m[2].length - 1; cut++) {
    const prefix = m[1] + m[2].slice(0, cut);
    if (prefixes.has(prefix)) {
      literalSeen.set(k, [`${prefixes.get(prefix)} (built: "${prefix}" + number)`]);
      break;
    }
  }
}

// ---------------------------------------------------------------------------
// Report
// ---------------------------------------------------------------------------
const missing = [...catalogueSets.values()].filter((c) => !literalSeen.has(c.name.toLowerCase()));
const candidates = [...directUses.values()].filter((d) => !catalogueSets.has(d.name.toLowerCase()));

if (asJson) {
  console.log(JSON.stringify({
    catalogueSets: catalogueSets.size,
    seen: literalSeen.size,
    missing: missing.map((c) => ({ set: c.name, ids: [...c.ids] })),
    candidates: candidates.map((d) => ({ set: d.name, uses: d.uses.slice(0, 5) })),
  }, null, 2));
} else {
  console.log(`Catalogue entity sets: ${catalogueSets.size}, found as literals in the scripts: ${literalSeen.size}`);
  console.log(`\nCatalogue sets never seen in the scripts (${missing.length}) - check them:`);
  for (const c of missing) console.log(`  ${c.name}  <- ${[...c.ids].join(', ')}`);
  console.log(`\nSets passed directly to the interior natives but absent from the catalogue (${candidates.length}):`);
  for (const d of candidates) console.log(`  ${d.name}  (${d.uses.slice(0, 3).map((u) => `${u.script}:${u.line}`).join(', ')})`);
}

if (strict && missing.length > 0) process.exit(1);
