// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Resizes the in-game photos for the site: docs/studio/photos-ipl/<id>/<n>.webp (originals, 1280x720) ->
// site/assets/images/places/<id>/<n>-card.webp (480x270) and <n>-full.webp (1280x720). Run it, then node tools/site/build.js.
// Needs the `sharp` package (npm i sharp in a scratch folder, then NODE_PATH=<that folder>/node_modules).
// Usage: node tools/site/photos.js [photos folder]
const fs = require('fs'), path = require('path');
let sharp;
try { sharp = require('sharp'); } catch { console.error('sharp is missing: npm i sharp, then set NODE_PATH to its node_modules'); process.exit(1); }
const SRC = path.resolve(process.argv[2] || path.join(__dirname, '..', '..', '..', 'docs', 'studio', 'photos-ipl'));
const OUT = path.join(__dirname, '..', '..', 'site', 'assets', 'images', 'places');
(async () => {
  let done = 0;
  for (const id of fs.existsSync(SRC) ? fs.readdirSync(SRC) : []) {
    const dir = path.join(SRC, id);
    if (!fs.statSync(dir).isDirectory()) continue;
    for (const f of fs.readdirSync(dir).filter(x => /^\d+\.webp$/.test(x))) {
      const n = f.replace('.webp', ''), input = path.join(dir, f);
      fs.mkdirSync(path.join(OUT, id), { recursive: true });
      for (const [suffix, w, h, q] of [['card', 480, 270, 72], ['full', 1280, 720, 80]]) {
        const out = path.join(OUT, id, `${n}-${suffix}.webp`);
        if (fs.existsSync(out) && fs.statSync(out).mtimeMs > fs.statSync(input).mtimeMs) continue; // one at a time, nothing redone
        await sharp(input).resize(w, h, { fit: 'cover' }).webp({ quality: q }).toFile(out);
        done++;
      }
    }
  }
  console.log(`${done} picture(s) written in ${OUT}`);
})();
