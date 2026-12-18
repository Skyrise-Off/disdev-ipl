// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Game screenshots of the places (made in game by DisDev with outils/devtools/disdev_photos, not under the MIT License).
// tools/site/photos.js resizes the originals (docs/studio/photos-ipl/<id>/<n>.webp, 1280x720) into
// site/assets/images/places/<id>/<n>-card.webp (640x360) and <n>-full.webp (1280x720), and writes photos.json beside them
// (from rapport.json; full size for the angles only): photos 1 to 3 are angles of the default style, photo 4 and more are one style each.
// One copy for the 14 languages. The generator only reads those resized files.
const fs = require('fs'), path = require('path');
const { ROOT } = require('./data.js');
const DIR = path.join(ROOT, 'assets', 'images', 'places');
const site = (id, n, kind) => `/assets/images/places/${id}/${n}-${kind}.webp`;

// { angles: [{ n, card, full }], styles: { <style>: { n, card, full } } }; both empty when the place has no photo yet.
function photosOf(id) {
  const dir = path.join(DIR, id);
  const out = { angles: [], styles: {} };
  if (!fs.existsSync(dir)) return out;
  const hasCard = n => fs.existsSync(path.join(dir, `${n}-card.webp`));
  const have = n => hasCard(n) && fs.existsSync(path.join(dir, `${n}-full.webp`));
  const one = n => ({ n, card: site(id, n, 'card'), full: site(id, n, 'full') }); // style photos have a card only
  const manifest = fs.existsSync(path.join(dir, 'photos.json')) ? JSON.parse(fs.readFileSync(path.join(dir, 'photos.json'), 'utf8')) : null;
  if (manifest) {
    out.angles = (manifest.angles || []).filter(have).map(one);
    for (const [style, n] of Object.entries(manifest.styles || {})) if (hasCard(n)) out.styles[style] = one(n);
  } else {
    out.angles = fs.readdirSync(dir).map(f => f.match(/^(\d+)-card\.webp$/)).filter(Boolean).map(m => +m[1]).sort((a, b) => a - b).filter(have).map(one);
  }
  return out;
}
// First picture of a place (for cards): its first angle.
const coverOf = id => photosOf(id).angles[0] || null;
module.exports = { photosOf, coverOf };
