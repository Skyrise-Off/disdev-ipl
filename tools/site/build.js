// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Builds the pages of the documentation site (site/), in every language of site/_config.yml.
// Usage: node tools/site/build.js   (then node tools/site/check-links.js)
//
// - Facts come from the catalogue of the resource: disdev-ipl/data/*.json (never edited here).
// - Texts live in tools/site/i18n/<lang>/: strings.json (interface, labels) and one Markdown file per hand-written page.
//   Code, ids, IPL and entity set names and the names of the game are never translated.
// - The first language is written at the root of site/, the others in site/languages/<lang>/ (public URL /<lang>/).
// - Only files whose front matter has `generated: true` are overwritten.
// - The comparison with bob74_ipl is also written in README.md (English) and README.fr.md (French), between
//   <!-- why:start --> and <!-- why:end -->. tools/site/check-generated.js fails when site/ or these blocks differ.
const fs = require('fs'), path = require('path');
const { LANGS, REPO } = require('./lib/data.js');
const { writeSearchData, writeUiTexts, pageCount } = require('./lib/writer.js');
const buildPages = require('./sections/pages.js');
const { readmeWhy } = buildPages;
// DISDEV_IPL_README_ROOT: a copy of the READMEs to write into (tools/site/check-generated.js)
const README_ROOT = process.env.DISDEV_IPL_README_ROOT || REPO;
const READMES = { en: 'README.md', fr: 'README.fr.md' };
const buildCatalogue = require('./sections/catalogue.js');

const I18N = path.join(__dirname, 'i18n');
const NAV = { home: 1, install: 2, menu: 3, config: 4, command: 5, api: 6, debug: 7, catalogue: 8, migrate: 9, faq: 10 };
const en = JSON.parse(fs.readFileSync(path.join(I18N, 'en', 'strings.json'), 'utf8'));

// Same keys as English; a missing text falls back to English (and is reported) so the build never breaks.
const missing = [];
function merge(base, over, where) {
  if (Array.isArray(base)) return Array.isArray(over) && over.length === base.length ? over : (missing.push(where), base);
  if (base && typeof base === 'object') return Object.fromEntries(Object.keys(base).map(k => [k, merge(base[k], over ? over[k] : undefined, `${where}.${k}`)]));
  return typeof over === 'string' && over !== '' ? over : (missing.push(where), base);
}

for (const lang of LANGS) {
  const dir = path.join(I18N, lang);
  const own = fs.existsSync(path.join(dir, 'strings.json')) ? JSON.parse(fs.readFileSync(path.join(dir, 'strings.json'), 'utf8')) : null;
  const S = lang === 'en' ? en : merge(en, own, lang);
  const md = rel => {
    const name = rel === 'index.md' ? 'home.md' : rel;
    const file = fs.existsSync(path.join(dir, name)) ? path.join(dir, name) : (missing.push(`${lang}/${name}`), path.join(I18N, 'en', name));
    return fs.readFileSync(file, 'utf8').replace(/\r\n/g, '\n');
  };
  const s = { S, T: S.titles, C: S.cat, W: S.words, md, nav: NAV };
  buildPages(lang, s);
  buildCatalogue(lang, s);
  writeUiTexts(lang, { ...S.ui, copy: S.words.copy, copied: S.words.copied });
  if (READMES[lang]) {
    const file = path.join(README_ROOT, READMES[lang]);
    const text = fs.readFileSync(file, 'utf8');
    const a = text.indexOf('<!-- why:start -->'), b = text.indexOf('<!-- why:end -->');
    if (a < 0 || b < a) throw new Error(`${READMES[lang]}: markers <!-- why:start --> / <!-- why:end --> missing`);
    const block = '<!-- why:start -->\n' + readmeWhy(lang, S, LANGS[0]) + '\n';
    fs.writeFileSync(file, text.slice(0, a) + block + text.slice(b));
  }
}
writeSearchData();
console.log(`${pageCount()} pages written for ${LANGS.join(', ')}`);
if (missing.length) console.log(`English fallback for ${missing.length} text(s): ${missing.slice(0, 10).join(', ')}${missing.length > 10 ? ', ...' : ''}`);
