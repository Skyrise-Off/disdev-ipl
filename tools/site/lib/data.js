// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Data of the site: the catalogue of the resource (disdev-ipl/data/*.json, read only, the single source of truth),
// the languages of site/_config.yml, update names, bob74_ipl export names and the links of the header and footer.
const fs = require('fs'), path = require('path');

const REPO = path.resolve(__dirname, '..', '..', '..');
// Jekyll source of the site; DISDEV_IPL_SITE_ROOT: a copy to build into (tools/site/check-generated.js)
const ROOT = process.env.DISDEV_IPL_SITE_ROOT ? path.resolve(process.env.DISDEV_IPL_SITE_ROOT) : path.join(REPO, 'site');
const CATALOGUE_DIR = path.join(REPO, 'disdev-ipl', 'data');
const own = p => JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', p), 'utf8'));
const LANGS = [...fs.readFileSync(path.join(ROOT, '_config.yml'), 'utf8').matchAll(/^\s+- code: ([\w-]+)/gm)].map(m => m[1]);

const REPO_URL = 'https://github.com/Skyrise-Off/disdev-ipl';
const LINKS = { github: REPO_URL, discord: 'https://discord.gg/DrSNm7w7tP', patreon: 'https://www.patreon.com/disdevoff' };
const GTA_DOCS = 'https://skyrise-off.github.io/disdev-gta-docs';

// ---------- catalogue ----------
// index.json lists the files, previews.json holds the game picture names (client/pictures.lua): not catalogue files
// Same order as the in-game menu: the files of index.json, then the entries of each file.
const indexFiles = JSON.parse(fs.readFileSync(path.join(CATALOGUE_DIR, 'index.json'), 'utf8')).files;
const files = indexFiles.filter(f => fs.existsSync(path.join(CATALOGUE_DIR, f)));
const interiors = [];
for (const f of files) {
  const list = JSON.parse(fs.readFileSync(path.join(CATALOGUE_DIR, f), 'utf8'));
  if (!Array.isArray(list)) throw new Error(`${f}: the catalogue file is not a JSON array`);
  for (const e of list) {
    if (!e || typeof e.id !== 'string' || typeof e.family !== 'string') throw new Error(`${f}: entry without id or family`);
    interiors.push(e);
  }
}
const byId = Object.fromEntries(interiors.map(e => [e.id, e]));

// ---------- packs and families ----------
const PACKS = own('packs.json');
// Order of the updates: Catalogue.PACK_FILES of the resource, the list the menu sorts its families with.
const packFiles = [...fs.readFileSync(path.join(REPO, 'disdev-ipl', 'shared', 'catalogue.lua'), 'utf8').match(/PACK_FILES = \{([^}]*)\}/)[1].matchAll(/'([\w-]+)'/g)].map(m => m[1]);
const packIndex = Object.fromEntries(packFiles.map((p, i) => [p, i + 1]));
const updateOf = pack => (PACKS.packs.find(p => p.pack === pack) || {}).update || pack;
const BASE_FAMILIES = ['world', 'story', 'northyankton', 'gtao'];
const familyIds = [...new Set(interiors.map(e => e.family))];
const familyRank = f => {
  const b = BASE_FAMILIES.indexOf(f);
  if (b >= 0) return b - 100;
  const packs = interiors.filter(e => e.family === f).map(e => packIndex[e.dlc] ?? 999);
  return Math.max(...packs);
};
const FAMILIES = familyIds
  .sort((a, b) => familyRank(a) - familyRank(b) || (a < b ? -1 : a > b ? 1 : 0))
  .map(id => {
    const list = interiors.filter(e => e.family === id);
    const packs = [...new Set(list.map(e => e.dlc))].sort((a, b) => (packIndex[a] ?? 999) - (packIndex[b] ?? 999));
    const title = PACKS.families[id] || updateOf(packs[packs.length - 1]);
    return { id, title, list, packs, minBuild: Math.min(...list.map(e => e.minBuild || 1)) };
  });

// ---------- pictures (linked from the GTA Wiki, never copied) and kinds of places ----------
const PICS = own('pictures.json');
const CATEGORIES = own('categories.json').categories;
const IMG_BASE = 'https://static.wikia.nocookie.net/gtawiki/images/';
// width = pixel width asked from the wiki (scale-to-width-down), so a card never downloads the full artwork
const wikiImg = (file, width) => `${IMG_BASE}${file}/revision/latest/scale-to-width-down/${width}`;
const wikiPage = page => 'https://gta.fandom.com/wiki/' + encodeURIComponent(page.replace(/ /g, '_')).replace(/%3A/g, ':').replace(/%2F/g, '/');
const familyPicture = id => PICS.families[id] || null;
const placePicture = id => PICS.places[id] || null;
{
  const listed = CATEGORIES.flatMap(c => c.families);
  const missing = FAMILIES.filter(f => !listed.includes(f.id)).map(f => f.id);
  if (missing.length || new Set(listed).size !== listed.length) throw new Error('tools/site/data/categories.json: every family must be in exactly one category (missing: ' + missing.join(', ') + ')');
}

// ---------- bob74_ipl exports (facts: names only) ----------
const BOB74 = own('bob74.json');
// Indications of docs/research.md 6.3 ("S6:bob74_ipl/<folder>/<file>") that are not the exact file name.
const BOB74_ALIASES = {
  'gtav/pillbox': 'gtav/pillbox_hospital.lua',
  'gtav/strip_club': 'gtav/stripclub.lua',
  'gta_online/house_mid': 'gta_online/house_mid_1.lua',
  'gta_online/house_low': 'gta_online/house_low_1.lua',
  'gta_online/heist_carrier': 'dlc_heists/carrier.lua',
  'gta_online/heist_yacht': 'dlc_heists/yacht.lua',
};
// Interiors whose source names the map fixes but that bob74_ipl also exposes as an object (same IPLs).
const BOB74_BY_ID = { 'world.fix.bahamamamas': 'gtav/bahama.lua' };
// -> { kind: 'export', name, file } | { kind: 'default', file } (loaded by bob74 without an export) | null (not in bob74)
function bob74Of(entry) {
  const src = (entry.sources || []).find(s => /^S6:bob74_ipl/.test(s));
  if (!src) return null;
  const pr = src.match(/PR #(\d+) \(([^)]+)\)/);
  let ind = pr ? pr[2].replace(/\.lua$/, '') : src.replace(/^S6:bob74_ipl\/?/, '');
  if (ind === '' || ind === 'base') ind = 'gtav/base';
  const file = BOB74_BY_ID[entry.id] || BOB74_ALIASES[ind] || ind + '.lua';
  const exp = BOB74.exports.find(x => x.file === file);
  if (exp) return { kind: 'export', name: exp.name, file, pr: pr ? pr[1] : null };
  return { kind: 'default', file };
}

// ---------- helpers ----------
const esc = s => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
const anchor = id => id.replace(/[^a-z0-9_-]+/gi, '-').toLowerCase();
const num = n => {
  const s = Number(n).toFixed(4).replace(/0+$/, '');
  return s.endsWith('.') ? s + '0' : s;
};

module.exports = { PICS, CATEGORIES, wikiImg, wikiPage, familyPicture, placePicture, REPO, ROOT, LANGS, LINKS, REPO_URL, GTA_DOCS, interiors, byId, FAMILIES, PACKS, updateOf, BOB74, bob74Of, esc, anchor, num };
