// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Checks the translations of the site (tools/site/i18n) in every language of site/_config.yml:
// 1. every text of strings.json exists, is not empty and is not the English one (except proper names and codes, ALLOWED_SAME);
// 2. every page of English (<page>.md) has its translation, which is not the English text and keeps the same tokens
//    (@@NAME@@), code blocks and table rows;
// 3. the language files hold no key and no page that English does not have.
// Usage: node tools/site/check-i18n.js   (also run by tools/check.mjs and by npm run check in tools/site)
const fs = require('fs'), path = require('path');
const I18N = path.join(__dirname, 'i18n');
const ROOT = path.resolve(__dirname, '..', '..');
const LANGS = [...fs.readFileSync(path.join(ROOT, 'site', '_config.yml'), 'utf8').matchAll(/^\s+- code: ([\w-]+)/gm)].map(m => m[1]);

// Texts allowed to be the same as English: names of the game and of the project, codes, words that are the same in the language.
const ALLOWED_SAME = new Set(['GitHub', 'Discord', 'Patreon', 'Yachts', 'Code', 'Interior', 'Interiors', 'Build', 'Style', 'Styles', 'Variants', 'Options', 'ID', 'Archetype', 'Entity sets', 'IPLs', 'Timecycles', 'MIT', 'DisDev IPL', 'bob74_ipl export', 'disdev-ipl id', 'API', 'FAQ', 'Debug', 'Notes', 'Sources', 'Standalone', 'Menu', 'Base', 'Tint', 'Sign', 'Version', 'Document']);
const SAME_BY_LANG = {
  // a real word of that language that is spelled like the English one
  fr: ['Yachts', 'Style', 'Styles', 'Variants', 'Options', 'Archetype', 'Installation', 'Configuration', 'Documentation', 'Notes', 'Sources', 'Version', 'Menu', 'Code', 'Debug', 'Standalone', 'Interior', 'Interiors'],
  de: ['Installation', 'Konfiguration', 'Dokumentation', 'Archetyp', 'Standalone', 'Notizen', 'Quellen', 'Version', 'Debug', 'Menü', 'Code', 'Stil', 'Optionen', 'Varianten', 'Standard'],
  es: ['Instalación', 'Configuración', 'Documentación', 'Notas', 'Versión', 'Debug', 'Menú', 'Estilo', 'Estilos', 'Opciones', 'Variantes', 'Arquetipo', 'Código'],
  'pt-br': ['Instalação', 'Configuração', 'Documentação', 'Notas', 'Versão', 'Debug', 'Menu', 'Estilo', 'Estilos', 'Opções', 'Variantes', 'Arquétipo', 'Código', 'Console'],
  nl: ['Installatie', 'Configuratie', 'Documentatie', 'Debug', 'Menu', 'Standaard', 'Opties', 'Varianten', 'Notities', 'Bronnen', 'Console'],
  pl: ['Instalacja', 'Konfiguracja', 'Dokumentacja', 'Debug', 'Menu', 'Style', 'Opcje', 'Warianty', 'Notatki', 'Źródła', 'Wersja'],
  tr: ['Kurulum', 'Yapılandırma', 'Dokümantasyon', 'Debug', 'Menü', 'Stil', 'Stiller', 'Seçenekler', 'Varyantlar', 'Notlar', 'Kaynaklar', 'Sürüm'],
  it: ['Installazione', 'Configurazione', 'Documentazione', 'Debug', 'Menu', 'Stile', 'Stili', 'Opzioni', 'Varianti', 'Note', 'Fonti', 'Versione', 'Codice'],
  cs: ['Instalace', 'Konfigurace', 'Dokumentace', 'Debug', 'Menu', 'Styl', 'Styly', 'Volby', 'Varianty', 'Poznámky', 'Zdroje', 'Verze'],
  sv: ['Installation', 'Konfiguration', 'Dokumentation', 'Debug', 'Meny', 'Stil', 'Stilar', 'Alternativ', 'Varianter', 'Anteckningar', 'Källor', 'Version', 'Kod'],
  da: ['Installation', 'Konfiguration', 'Dokumentation', 'Debug', 'Menu', 'Stil', 'Stilarter', 'Indstillinger', 'Varianter', 'Noter', 'Kilder', 'Version', 'Kode'],
  ro: ['Instalare', 'Configurare', 'Documentație', 'Debug', 'Meniu', 'Stil', 'Stiluri', 'Opțiuni', 'Variante', 'Note', 'Surse', 'Versiune', 'Cod'],
  hu: ['Telepítés', 'Konfiguráció', 'Dokumentáció', 'Debug', 'Menü', 'Stílus', 'Stílusok', 'Opciók', 'Változatok', 'Jegyzetek', 'Források', 'Verzió', 'Kód'],
};
const CODE_LIKE = /^(<code>.*<\/code>|[a-z0-9_.@-]+|-- .*|\d+)$/i;
const hasWords = s => /[A-Za-zÀ-ÿ]{3,}/.test(s.replace(/<[^>]+>|`[^`]*`|\[[^\]]*\]\([^)]*\)|https?:\/\/\S+|@@\w+@@/g, ''));

const errors = [];
const flat = (v, prefix, out) => {
  if (typeof v === 'string') out[prefix] = v;
  else if (Array.isArray(v)) v.forEach((x, i) => flat(x, `${prefix}[${i}]`, out));
  else if (v && typeof v === 'object') for (const [k, x] of Object.entries(v)) flat(x, prefix ? `${prefix}.${k}` : k, out);
  return out;
};
const read = (lang, f) => fs.readFileSync(path.join(I18N, lang, f), 'utf8').replace(/\r\n/g, '\n');
const en = flat(JSON.parse(read('en', 'strings.json')), '', {});
const pagesOf = lang => fs.readdirSync(path.join(I18N, lang)).filter(f => f.endsWith('.md')).sort();
const enPages = pagesOf('en');
const tokens = s => (s.match(/@@\w+@@/g) || []).sort().join(',');
const fences = s => (s.match(/^```/gm) || []).length;
const rows = s => (s.match(/^\|/gm) || []).length;

for (const lang of LANGS.filter(l => l !== 'en')) {
  if (!fs.existsSync(path.join(I18N, lang))) { errors.push(`${lang}: folder missing`); continue; }
  const same = new Set([...ALLOWED_SAME, ...(SAME_BY_LANG[lang] || [])]);
  const tr = flat(JSON.parse(read(lang, 'strings.json')), '', {});
  for (const k of Object.keys(en)) {
    if (en[k] === '') continue;
    if (tr[k] === undefined || tr[k] === '') { errors.push(`${lang}/strings.json: missing ${k}`); continue; }
    if (tr[k] === en[k] && hasWords(en[k]) && !same.has(en[k]) && !CODE_LIKE.test(en[k])) errors.push(`${lang}/strings.json: same as English ${k} = ${en[k].slice(0, 50)}`);
    if (tokens(tr[k]) !== tokens(en[k])) errors.push(`${lang}/strings.json: tokens differ in ${k}`);
  }
  for (const k of Object.keys(tr)) if (!(k in en)) errors.push(`${lang}/strings.json: key not in English ${k}`);
  const pages = pagesOf(lang);
  for (const p of enPages) {
    if (!pages.includes(p)) { errors.push(`${lang}: page missing ${p}`); continue; }
    const a = read('en', p), b = read(lang, p);
    if (a === b) errors.push(`${lang}/${p}: identical to English`);
    if (tokens(a) !== tokens(b)) errors.push(`${lang}/${p}: tokens differ`);
    if (fences(a) !== fences(b)) errors.push(`${lang}/${p}: code blocks differ (${fences(a)} / ${fences(b)})`);
    if (rows(a) !== rows(b)) errors.push(`${lang}/${p}: table rows differ (${rows(a)} / ${rows(b)})`);
  }
  for (const p of pages) if (!enPages.includes(p)) errors.push(`${lang}: page not in English ${p}`);
}
// A token written {LIKE_THIS} is never replaced (the generator only knows @@LIKE_THIS@@) and would show on the page.
for (const lang of ['en', ...LANGS.filter(l => l !== 'en')]) {
  const f = path.join(I18N, lang, 'strings.json');
  if (fs.existsSync(f) && /\{[A-Z_]{3,}\}/.test(fs.readFileSync(f, 'utf8'))) errors.push(`${lang}/strings.json: token in single braces, write @@NAME@@`);
}
if (errors.length) { console.log(errors.join('\n')); console.log(`${errors.length} translation problem(s)`); process.exit(1); }
console.log(`translations: ${LANGS.length} languages, ${Object.keys(en).length} texts and ${enPages.length} pages each, 0 problem(s)`);
