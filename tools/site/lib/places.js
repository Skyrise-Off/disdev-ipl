// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// The places of the site: one page per place, one page for a series of identical places (yachts, stores...), and
// a short section on the page of its kind for a place with nothing to adjust. Names in plain words come from the
// menu texts of the resource (disdev-ipl/locales/<lang>.json); a missing text keeps the English one, then the id.
const fs = require('fs'), path = require('path');
const { REPO, interiors, updateOf } = require('./data.js');

const LOCALES = {};
const locale = lang => {
  const code = lang === 'fr' ? 'fr' : 'en';
  return LOCALES[code] || (LOCALES[code] = { en: read('en'), over: code === 'en' ? {} : read(code) });
};
const read = code => JSON.parse(fs.readFileSync(path.join(REPO, 'disdev-ipl', 'locales', code + '.json'), 'utf8'));
// Text of the menu in the language of the site (French, otherwise English).
const text = (lang, key) => { const l = locale(lang); return l.over[key] || l.en[key] || null; };
const nameOf = (lang, e) => text(lang, 'interior.' + e.id) || e.name;
const labelOf = (lang, key) => text(lang, 'value.' + key) || key;
const familyTitle = (lang, f) => text(lang, 'family.' + f.id) || f.title;
const updateName = (lang, dlc) => text(lang, 'dlc.' + dlc) || updateOf(dlc);

const slugOf = s => s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/['’]/g, '').replace(/[^a-zA-Z0-9]+/g, '-').replace(/^-|-$/g, '').toLowerCase();
const has = o => !!o && Object.keys(o).length > 0;
const hasSettings = e => !!((e.styles && e.styles.values && e.styles.values.length) || has(e.variants) || has(e.options) || e.tint || has(e.tints));

// ---------- units: one place = one page (places/<name>.html), in the order of the in-game menu ----------
const taken = new Set();
const unique = slug => { let s = slug, n = 2; while (taken.has(s)) s = slug + '-' + n++; taken.add(s); return s; };
const units = interiors.map(e => ({ type: 'page', slug: unique(slugOf(nameOf('en', e))), entries: [e], family: e.family }));
const pageUnits = units;
const unitOf = Object.fromEntries(units.map(u => [u.entries[0].id, u]));
const first = u => u.entries[0];
const unitTitle = (lang, u) => nameOf(lang, first(u));
const unitPath = u => `/places/${u.slug}.html`;
const pathOfId = id => unitPath(unitOf[id]);
// Markdown link target of an id, from a page at the root of the site
const mdPathOfId = id => `places/${unitOf[id].slug}.md`;

module.exports = { units, pageUnits, unitOf, unitPath, pathOfId, mdPathOfId, unitTitle, nameOf, labelOf, familyTitle, updateName, text, hasSettings, first, slugOf };
