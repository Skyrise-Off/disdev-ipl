// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Fails when site/ (or the bob74_ipl comparison of README.md / README.fr.md) differs from what tools/site/build.js
// produces: a page edited by hand (lost at the next build) or a source changed without building again. The generator
// is the only source. It builds into copies in the temp folder and compares every file; site/ and the READMEs
// themselves are never written.
// Usage: node tools/site/check-generated.js
const fs = require('fs'), os = require('os'), path = require('path');
const { spawnSync } = require('child_process');

const REPO = path.resolve(__dirname, '..', '..');
const SITE = path.join(REPO, 'site');
const READMES = ['README.md', 'README.fr.md'];
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'disdev-ipl-site-'));
const copy = path.join(tmp, 'site');

function files(root, dir = '', out = []) {
  for (const n of fs.readdirSync(path.join(root, dir))) {
    const rel = path.join(dir, n);
    if (fs.statSync(path.join(root, rel)).isDirectory()) files(root, rel, out);
    else out.push(rel);
  }
  return out;
}
const same = (a, b) => fs.readFileSync(a).equals(fs.readFileSync(b));

let code = 0;
try {
  fs.cpSync(SITE, copy, { recursive: true });
  for (const f of READMES) fs.copyFileSync(path.join(REPO, f), path.join(tmp, f));
  const res = spawnSync(process.execPath, [path.join(__dirname, 'build.js')], {
    env: { ...process.env, DISDEV_IPL_SITE_ROOT: copy, DISDEV_IPL_README_ROOT: tmp },
    encoding: 'utf8',
  });
  if (res.status !== 0) {
    console.log(res.stdout + res.stderr);
    throw new Error('the generator failed');
  }
  const before = new Set(files(SITE)), after = files(copy);
  const changed = after.filter(rel => !before.has(rel) || !same(path.join(SITE, rel), path.join(copy, rel)));
  for (const f of READMES) if (!same(path.join(REPO, f), path.join(tmp, f))) changed.push(f);
  if (changed.length) {
    code = 1;
    console.log(`differs from the generator in ${changed.length} file(s): ${changed.slice(0, 15).join(', ')}${changed.length > 15 ? ', ...' : ''}`);
    console.log('Edit the sources (tools/site/i18n, tools/site/sections, tools/site/data), then run node tools/site/build.js.');
  } else {
    console.log(`site/ and the README comparison match the generator (${after.length} files)`);
  }
} catch (err) {
  code = 1;
  console.log(`check-generated: ${err.message}`);
} finally {
  fs.rmSync(tmp, { recursive: true, force: true });
}
process.exit(code);
