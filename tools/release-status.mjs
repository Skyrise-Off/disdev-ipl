/*
 * disdev-ipl - DisDev Studio
 * Support, updates and other scripts: https://discord.gg/DrSNm7w7tP
 * Released under the MIT License. See LICENSE.
 */

// One place to change when the in-game check is done and 1.0.0 is released: removes every "Not tested in game yet"
// release notice (the two README banners, the text of the release in dist/, and the notice at the top of the home,
// installation and menu pages of the site, in every language) and writes the release date in the CHANGELOG. The
// per-place line "Not tested in game yet" of the interior pages comes from `verified: null` in the catalogue and is
// left alone: it is set place by place.
//
// Usage:
//   node tools/release-status.mjs <YYYY-MM-DD> [--dry-run]
// Then: node tools/site/build.js && node tools/check.mjs

import { existsSync, readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const root = join(import.meta.dirname, '..');
const [date, flag] = process.argv.slice(2);
const dry = flag === '--dry-run';
if (!/^\d{4}-\d{2}-\d{2}$/.test(date || '')) {
  console.error('Usage: node tools/release-status.mjs <YYYY-MM-DD> [--dry-run]');
  process.exit(2);
}

let changed = 0;
function edit(file, transform) {
  const before = readFileSync(file, 'utf8');
  const after = transform(before);
  if (after === before) return;
  changed++;
  console.log(`${dry ? 'would change' : 'changed'}: ${file.slice(root.length + 1)}`);
  if (!dry) writeFileSync(file, after);
}

// README banners and the text of the release (dist/release-notes-<version>.md, not tracked), between
// <!-- release-status:start --> and <!-- release-status:end -->
const notes = join(root, 'dist', 'release-notes-1.0.0.md');
for (const file of [join(root, 'README.md'), join(root, 'README.fr.md'), ...(existsSync(notes) ? [notes] : [])]) {
  edit(file, (s) => s.replace(/<!-- release-status:start -->[\s\S]*?<!-- release-status:end -->\n\n?/g, ''));
}

// Site notices: a "{: .warning }" block as the first block of the page (after an optional @@HERO@@ or title line)
const i18n = join(root, 'tools', 'site', 'i18n');
for (const lang of readdirSync(i18n)) {
  for (const page of ['home.md', 'installation.md', 'menu.md']) {
    const file = join(i18n, lang, page);
    if (!existsSync(file)) continue;
    edit(file, (s) => s.replace(/^(@@HERO@@\n\n|# .*\n\n)?\{: \.warning \}\n[^\n]*\n\n/, '$1'));
  }
}

// CHANGELOG date
edit(join(root, 'disdev-ipl', 'CHANGELOG.md'), (s) => s.replace('## [1.0.0] - unreleased', `## [1.0.0] - ${date}`));

console.log(`${changed} file(s) ${dry ? 'would change' : 'changed'}. Next: node tools/site/build.js && node tools/check.mjs`);
