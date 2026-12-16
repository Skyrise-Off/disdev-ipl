// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Records the facts of a bob74_ipl folder that the comparison of the site counts (tools/site/sections/pages.js):
// its version, the number of exports and every string written in its Lua files (names only, never code), in
// tools/site/data/bob74.json. Run it on a clean clone of https://github.com/Bob74/bob74_ipl, never on a patched copy.
// Usage: node tools/site/bob74-names.js <bob74_ipl folder>
const fs = require('fs'), path = require('path');

const dir = process.argv[2];
if (!dir || !fs.existsSync(path.join(dir, 'fxmanifest.lua'))) {
  console.error('usage: node tools/site/bob74-names.js <bob74_ipl folder>');
  process.exit(1);
}
const lua = [];
(function walk(d) {
  for (const n of fs.readdirSync(d)) {
    const p = path.join(d, n);
    if (fs.statSync(p).isDirectory()) { if (n !== '.git') walk(p); } else if (n.endsWith('.lua')) lua.push(fs.readFileSync(p, 'utf8'));
  }
})(dir);
const text = lua.join('\n');
const version = (fs.readFileSync(path.join(dir, 'fxmanifest.lua'), 'utf8').match(/^version\s+['"]([^'"]+)['"]/m) || [])[1];
const exportNames = new Set([...text.matchAll(/exports\(\s*['"](\w+)['"]/g)].map(m => m[1]));
// IPL and entity set names are case-insensitive for the game: kept in lower case
const names = [...new Set([...text.matchAll(/["']([A-Za-z0-9_]{3,})["']/g)].map(m => m[1].toLowerCase()))].sort();

const file = path.join(__dirname, 'data', 'bob74.json');
const data = JSON.parse(fs.readFileSync(file, 'utf8'));
data.counted = {
  version,
  date: new Date().toLocaleDateString('sv-SE'), // local date, YYYY-MM-DD
  luaFiles: lua.length,
  exports: exportNames.size,
  note: 'Every string of its Lua files (3 characters or more, lower case): the site counts the names of our catalogue found there.',
};
data.names = names;
fs.writeFileSync(file, JSON.stringify(data, null, 2) + '\n');
console.log(`bob74_ipl ${version}: ${lua.length} Lua files, ${exportNames.size} exports, ${names.length} strings`);
