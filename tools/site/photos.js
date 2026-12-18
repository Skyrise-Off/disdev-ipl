// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Resizes the in-game photos for the site: docs/studio/photos-ipl/<id>/<n>.webp (originals, 1280x720) ->
// site/assets/images/places/<id>/<n>-card.webp (640x360) and <n>-full.webp (1280x720). Run it, then node tools/site/build.js.
// Needs the `sharp` package (npm i sharp in a scratch folder, then NODE_PATH=<that folder>/node_modules).
// Usage: node tools/site/photos.js [photos folder]
const fs = require('fs'), path = require('path');
let sharp;
try { sharp = require('sharp'); } catch { console.error('sharp is missing: npm i sharp, then set NODE_PATH to its node_modules'); process.exit(1); }
// Places whose photos do not show the place (review docs/studio/photos-ipl-revue.md, verdict "impossible"): they keep the placeholder.
const SKIP = new Set(['bounties.fix.base', 'chopshop.fix.base', 'drugwars.fix.base', 'mercenaries.fix.legacy', 'moneyfronts.fix.base', 'sabotage.fix.base', 'sabotage.world.hangardoor', 'world.state.cargoplane', 'world.state.chemgrill', 'world.state.crimescene', 'world.state.scaffolding', 'gunrunning.moc.main', 'world.ammunation.littleseoul', 'world.farm.oneil', 'world.hospital.pillbox']);
const SRC = path.resolve(process.argv[2] || path.join(__dirname, '..', '..', '..', 'docs', 'studio', 'photos-ipl'));
const OUT = path.join(__dirname, '..', '..', 'site', 'assets', 'images', 'places');
(async () => {
  let done = 0;
  const report = fs.existsSync(path.join(SRC, 'rapport.json')) ? JSON.parse(fs.readFileSync(path.join(SRC, 'rapport.json'), 'utf8')).places || {} : {};
  for (const id of fs.existsSync(SRC) ? fs.readdirSync(SRC) : []) {
    const dir = path.join(SRC, id);
    if (!fs.statSync(dir).isDirectory() || SKIP.has(id)) continue;
    // photos.json: angles (1 to 3) and style -> photo number (4 and more), from rapport.json (photos[n].style)
    const manifest = { angles: [], styles: {} };
    const listed = (report[id] && report[id].photos) || [];
    fs.mkdirSync(path.join(OUT, id), { recursive: true });
    for (const f of fs.readdirSync(dir).filter(x => /^\d+\.webp$/.test(x))) {
      const k = +f.replace('.webp', ''), shot = listed[k - 1] || {};
      if (shot.option) continue; // photo of one option value (menu only, tools/menu-photos.mjs)
      if (k <= 3 || !shot.style) manifest.angles.push(k); else manifest.styles[shot.style] = k;
    }
    manifest.angles.sort((a, b) => a - b);
    fs.writeFileSync(path.join(OUT, id, 'photos.json'), JSON.stringify(manifest) + '\n');
    for (const f of fs.readdirSync(dir).filter(x => /^\d+\.webp$/.test(x))) {
      const n = f.replace('.webp', ''), input = path.join(dir, f);
      if (!manifest.angles.includes(+n) && !Object.values(manifest.styles).includes(+n)) continue; // option photos: menu only
      fs.mkdirSync(path.join(OUT, id), { recursive: true });
      const isAngle = manifest.angles.includes(+n); // style photos are only shown as cards: no full size for them
      for (const [suffix, w, h, q] of [['card', 640, 360, 70], ['full', 1280, 720, 72]]) {
        if (suffix === 'full' && !isAngle) continue;
        const out = path.join(OUT, id, `${n}-${suffix}.webp`);
        if (fs.existsSync(out) && fs.statSync(out).mtimeMs > fs.statSync(input).mtimeMs) continue; // one at a time, nothing redone
        await sharp(input).resize(w, h, { fit: 'cover' }).webp({ quality: q }).toFile(out);
        done++;
      }
    }
  }
  console.log(`${done} picture(s) written in ${OUT}`);
})();
