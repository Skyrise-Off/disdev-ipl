// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Game screenshots of the places (made in game by DisDev, not under the MIT License). tools/site/photos.js resizes the
// originals (docs/studio/photos-ipl/<id>/<n>.webp, 1280x720) into site/assets/images/places/<id>/<n>-card.webp (480x270)
// and <n>-full.webp (1280x720): one copy for the 14 languages. The generator only looks at those resized files.
const fs = require('fs'), path = require('path');
const { ROOT } = require('./data.js');
const DIR = path.join(ROOT, 'assets', 'images', 'places');

// Angles of one place: [{ n, card, full }] with site paths, [] when the place has no photo yet.
function photosOf(id) {
  const dir = path.join(DIR, id);
  if (!fs.existsSync(dir)) return [];
  return fs.readdirSync(dir).map(f => f.match(/^(\d+)-card\.webp$/)).filter(Boolean).map(m => +m[1]).sort((a, b) => a - b)
    .filter(n => fs.existsSync(path.join(dir, `${n}-full.webp`)))
    .map(n => ({ n, card: `/assets/images/places/${id}/${n}-card.webp`, full: `/assets/images/places/${id}/${n}-full.webp` }));
}
module.exports = { photosOf };
