// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Neutral picture of a place without a picture: the glyph of its family, the same one as the in-game menu (the
// resource's own web/src/families.ts and ui/glyphs.generated.ts, Phosphor Icons, MIT). Never the picture of another place.
const fs = require('fs'), path = require('path');
const { REPO } = require('./data.js');
const WEB = path.join(REPO, 'disdev-ipl', 'web', 'src');
const icons = {};
for (const m of fs.readFileSync(path.join(WEB, 'families.ts'), 'utf8').matchAll(/^\s+(\w+):\s*'([a-z-]+)',/gm)) icons[m[1]] = m[2];
const glyphs = {};
for (const m of fs.readFileSync(path.join(WEB, 'ui', 'glyphs.generated.ts'), 'utf8').matchAll(/^\s+'([a-z-]+)':\s*\[(.*)\],?$/gm)) glyphs[m[1]] = [...m[2].matchAll(/"([^"]+)"/g)].map(x => x[1]);

// <svg> of the glyph of a family (unknown family = house, like the menu)
function familyGlyph(family) {
  const name = icons[family] && glyphs[icons[family]] ? icons[family] : 'house';
  return `<svg class="dd-glyph" viewBox="0 0 256 256" fill="currentColor" aria-hidden="true" focusable="false">${(glyphs[name] || []).map(d => `<path d="${d}"/>`).join('')}</svg>`;
}
module.exports = { familyGlyph };
