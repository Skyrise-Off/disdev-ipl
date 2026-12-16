/*
 * disdev-ipl - DisDev Studio
 * Support, updates and other scripts: https://discord.gg/DrSNm7w7tP
 * Released under the MIT License. See LICENSE.
 */

// One command for every check of the repository, to run after any change to the code or the data:
//   1. tools/validate-catalogue.mjs  (format and coherence of disdev-ipl/data/*.json)
//      tools/check-places.mjs        (base sets of the styles, entry points, sources of the sets, pictures)
//   2. tools/s5-extract.mjs --strict (every entity set of the catalogue is used by the game scripts)
//   3. lua tests/run.lua             (offline tests of the resource on the real data)
//   4. tools/site/check-generated.js (site/ is exactly what tools/site/build.js produces)
//      tools/site/check-i18n.js      (every text and page of the site exists in the 14 languages)
//
// Usage:
//   node tools/check.mjs [--scripts <dir>]
//
//   --scripts  folder of decompiled game scripts (*.c) for step 2. Defaults to the environment variable
//              DISDEV_IPL_SCRIPTS. Without it, step 2 is skipped with a warning (the other steps still run).
// Exit code 1 when a step fails.

import { spawnSync } from 'node:child_process';
import { existsSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const args = process.argv.slice(2);
let scriptsDir = process.env.DISDEV_IPL_SCRIPTS || null;
for (let i = 0; i < args.length; i++) {
  if (args[i] === '--scripts') scriptsDir = args[++i];
}

const results = [];

function run(label, command, commandArgs) {
  console.log(`\n== ${label}`);
  const res = spawnSync(command, commandArgs, { cwd: root, stdio: 'inherit' });
  if (res.error) {
    console.log(`   cannot run ${command}: ${res.error.message}`);
    results.push({ label, ok: false });
    return;
  }
  results.push({ label, ok: res.status === 0 });
}

run('catalogue format', process.execPath, [join('tools', 'validate-catalogue.mjs')]);
// base sets of the styles, entry points, sources of the sets, pictures (DISDEV_GTA_DATA / DISDEV_IPL_SOURCES for all of it)
run('places', process.execPath, [join('tools', 'check-places.mjs')]);

if (scriptsDir && existsSync(scriptsDir)) {
  run('entity sets used by the game', process.execPath, [join('tools', 's5-extract.mjs'), scriptsDir, '--strict']);
} else {
  console.log('\n== entity sets used by the game');
  console.log('   skipped: no decompiled scripts (set DISDEV_IPL_SCRIPTS or pass --scripts <dir>)');
  results.push({ label: 'entity sets used by the game', ok: true, skipped: true });
}

run('offline tests', 'lua', [join('tests', 'run.lua')]);
run('site matches its generator', process.execPath, [join('tools', 'site', 'check-generated.js')]);
run('site translations', process.execPath, [join('tools', 'site', 'check-i18n.js')]);

console.log('\n== summary');
for (const r of results) console.log(`   ${r.skipped ? 'SKIP' : r.ok ? 'OK  ' : 'FAIL'}  ${r.label}`);
process.exit(results.every((r) => r.ok) ? 0 : 1);
