// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Hand-written pages (texts in tools/site/i18n/<lang>/*.md), with the generated parts put in place of the
// @@TOKENS@@: counts, the bob74_ipl comparison (@@WHY@@) and the bob74_ipl -> disdev-ipl table.
const fs = require('fs'), path = require('path');
const { REPO, LANGS, interiors, FAMILIES, CATEGORIES, BOB74, bob74Of, esc, wikiImg, familyPicture, LINKS } = require('../lib/data.js');
const { page, link } = require('../lib/writer.js');
const { interiorLink, code, fill, familyCards } = require('./catalogue.js');

// ---------- bob74_ipl comparison: every figure counted here, from the catalogue and tools/site/data/bob74.json ----------
// Exports declared by a file of the resource: the names of its `for _, name in ipairs({ ... }) do exports(name` list.
function exportsOf(rel) {
  const text = fs.readFileSync(path.join(REPO, 'disdev-ipl', rel), 'utf8');
  const m = text.match(/ipairs\(\{([^}]*)\}\)\s*do\s*exports\(name/);
  if (!m) throw new Error(`${rel}: export list not found`);
  return [...m[1].matchAll(/'(\w+)'/g)].length;
}
function namesOf(e) {
  const sets = new Set(), ipls = new Set();
  const add = (set, list) => (list || []).forEach(x => set.add(String(x).toLowerCase()));
  for (const l of Object.values(e.styleSets || {})) add(sets, l);
  for (const o of Object.values(e.options || {})) { add(sets, o.sets); add(ipls, o.ipls); }
  for (const g of Object.values(e.variants || {})) for (const v of Object.values(g.values || {})) { add(sets, v.sets); add(ipls, v.ipls); }
  if (e.tint) add(sets, e.tint.sets);
  for (const t of Object.values(e.tints || {})) add(sets, t.sets);
  const i = e.ipls || {};
  add(ipls, i.base); add(ipls, i.remove); add(ipls, i.room);
  for (const l of Object.values(i.byStyle || {})) add(ipls, l);
  return { sets, ipls };
}
function whyFigures() {
  if (!BOB74.counted || !Array.isArray(BOB74.names)) throw new Error('tools/site/data/bob74.json: run node tools/site/bob74-names.js <bob74_ipl folder>');
  const bobNames = new Set(BOB74.names);
  const loadedByBob = e => { const b = bob74Of(e); return !!b && !b.pr; }; // an open pull request is not bob74_ipl
  const sets = new Set(), ipls = new Set();
  for (const e of interiors) { const n = namesOf(e); n.sets.forEach(x => sets.add(x)); n.ipls.forEach(x => ipls.add(x)); }
  const pair = list => [list.filter(loadedByBob).length, list.length];
  const inBob = set => [[...set].filter(x => bobNames.has(x)).length, set.size];
  return {
    places: pair(interiors),
    sets: inBob(sets),
    ipls: inBob(ipls),
    yachts: pair(interiors.filter(e => /yacht/.test(e.id))),
    states: pair(interiors.filter(e => /^world\.state\./.test(e.id))),
    exports: [BOB74.counted.exports, exportsOf('server/api.lua') + exportsOf('client/api.lua')],
    server: exportsOf('server/api.lua'),
    client: exportsOf('client/api.lua'),
  };
}
function whySection(Y) {
  const f = whyFigures();
  const vars = { VERSION: BOB74.counted.version, DATE: BOB74.counted.date, S: f.server, C: f.client };
  const ours = ([b, n]) => (n > b ? `**${n}** (+${n - b})` : `**${n}**`);
  const rows = Object.entries(Y.rows).map(([k, [label, how]]) => `| **${label}** | ${f[k][0]} | ${ours(f[k])} | ${how} |`);
  return [
    `## ${Y.title}`,
    fill(Y.intro, vars),
    `| ${Y.cols.join(' | ')} |\n|---|---:|---:|---|\n${rows.join('\n')}`,
    `### ${Y.addsTitle}`,
    Y.adds.map(a => '- ' + fill(a, vars)).join('\n'),
    `### ${Y.migrateTitle}`,
    Y.migrate,
  ].join('\n\n');
}

function bob74Table(M) {
  const order = new Map(BOB74.exports.map((x, i) => [x.name, i]));
  const withExport = [], byDefault = [], none = [];
  for (const e of interiors) {
    const b = bob74Of(e);
    if (!b) none.push(e);
    else if (b.kind === 'export') withExport.push([b, e]);
    else byDefault.push([b, e]);
  }
  withExport.sort((a, b) => order.get(a[0].name) - order.get(b[0].name));
  const idCell = e => `[${code(e.id)}](${interiorLink(e, 'interiors/')})`;
  const head = `| ${M.cols.join(' | ')} |\n|---|---|---|`;
  const main = withExport.map(([b, e], i) => `| ${i > 0 && withExport[i - 1][0].name === b.name ? '' : code(b.name) + (b.pr ? ` (PR #${b.pr})` : '')} | ${idCell(e)} | ${esc(e.name)} |`);
  // Sign objects of bob74_ipl (organisation and club names) = the `sign` choice of the interiors with that sign.
  const SIGNS = { GetFinanceOrganizationObject: 'organisation_name', GetBikerGangObject: 'biker_club_name' };
  for (const [name, kind] of Object.entries(SIGNS)) {
    const list = interiors.filter(e => e.signage === kind);
    if (list.length) main.push(`| ${code(name)} | ${code('sign')}: ${list.map(idCell).join(', ')} | — |`);
  }
  const short = list => `| ${M.cols.slice(1).join(' | ')} |\n|---|---|\n${list.map(e => `| ${idCell(e)} | ${esc(e.name)} |`).join('\n')}`;
  return [`${head}\n${main.join('\n')}`, `### ${M.defaultTitle}`, short(byDefault.map(x => x[1])), `### ${M.newTitle}`, short(none)].join('\n\n');
}

// ---------- home: banner, kinds of places, documentation cards ----------
function hero(lang, s) {
  const { S, T, W } = s;
  const l = p => link(lang, p);
  const stat = (n, label) => `<li><b>${n}</b>${esc(label)}</li>`;
  return [
    '<div class="dd-hero">',
    '<img class="dd-hero-bg" src="{{ \'/assets/images/cards/places.webp\' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">',
    '<div class="dd-hero-brand"><img src="{{ \'/assets/images/brand/logo-128.png\' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>',
    `<p>${esc(S.home.lead)}</p>`,
    `<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '${l('/installation.html')}' | relative_url }}">${esc(T.install)}</a><a class="btn btn-outline" href="{{ '${l('/interiors/')}' | relative_url }}">${esc(T.catalogue)}</a><a class="btn btn-outline" href="${LINKS.github}">GitHub</a></div>`,
    `<ul class="dd-hero-stats">${stat(interiors.length, W.interiors)}${stat(FAMILIES.length, W.families)}${stat(LANGS.length, W.languages)}${stat('MIT', W.license)}</ul>`,
    '</div>',
  ].join('\n');
}
const countOf = c => c.families.reduce((n, id) => n + FAMILIES.find(f => f.id === id).list.length, 0);
function kindCards(lang, s) {
  const { S, W } = s;
  return CATEGORIES.map(c => ({
    title: S.categories[c.id].name,
    url: link(lang, `/interiors/#${c.id}`),
    image: wikiImg(familyPicture(c.picture).file, 480),
    text: S.categories[c.id].text,
    badge: `${countOf(c)} ${W.interiors}`,
  }));
}
function docCards(lang, s) {
  const { S, T } = s;
  const l = p => link(lang, p);
  return [
    { title: T.install, url: l('/installation.html'), placeholder: 'basics', text: S.cards.install },
    { title: T.menu, url: l('/menu.html'), placeholder: 'tool', text: S.cards.menu },
    { title: T.api, url: l('/api.html'), image: '/assets/images/cards/natives.webp', text: S.cards.api },
    { title: T.debug, url: l('/debug-tool.html'), placeholder: 'tutorial', text: S.cards.debug },
    { title: T.catalogue, url: l('/interiors/'), image: '/assets/images/cards/places.webp', text: S.cards.catalogue, badge: String(interiors.length) },
    { title: T.migrate, url: l('/migrate-from-bob74.html'), placeholder: 'compare', text: S.cards.migrate },
    { title: T.config, url: l('/configuration.html'), placeholder: 'resource', text: S.cards.config },
    { title: T.command, url: l('/console-command.html'), placeholder: 'library', text: S.cards.command },
  ];
}

const PAGES = [
  ['home', 'index.md'],
  ['install', 'installation.md'],
  ['menu', 'menu.md'],
  ['config', 'configuration.md'],
  ['command', 'console-command.md'],
  ['api', 'api.md'],
  ['debug', 'debug-tool.md'],
  ['migrate', 'migrate-from-bob74.md'],
  ['faq', 'faq.md'],
];

// Icon of each page in the side menu (names of site/assets/images/icons.svg).
const NAV_ICONS = {
  home: 'home', install: 'package', menu: 'layout-grid', config: 'tool', command: 'list-details',
  api: 'code', debug: 'target', migrate: 'truck-delivery', faq: 'book',
};

module.exports = function buildPages(lang, s) {
  const { T, S, md, nav } = s;
  const vars = {
    COUNT: interiors.length, FAMILIES: FAMILIES.length, WHY: whySection(S.why), BOB74_TABLE: bob74Table(S.migrate),
    HERO: hero(lang, s), INSTALL_TITLE: S.home.installTitle,
    MENUSHOT: `<figure class="dd-shot"><img src="{{ '/assets/images/menu-${lang === 'fr' ? 'fr' : 'en'}.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>${esc(S.words.menuCaption)}</figcaption></figure>`,
    NOTES: `<p class="dd-note-small">${S.words.aiNote} ${S.words.picturesNote}</p>`,
    KINDS: `## ${S.home.kindsTitle}\n\n${S.home.kindsText}\n\n{% include cards.html items=page.cards_kinds %}`,
    DOCS: `## ${S.home.docsTitle}\n\n{% include cards.html items=page.cards %}`,
  };
  for (const [key, rel] of PAGES) {
    const front = { title: T[key], icon: NAV_ICONS[key], nav_order: nav[key] };
    if (key === 'home') {
      front.permalink = link(lang, '/');
      front.cards_kinds = kindCards(lang, s);
      front.cards = docCards(lang, s);
    }
    page(lang, rel, front, fill(md(rel), vars));
  }
};

// The same comparison for the READMEs of the repository (between <!-- why:start --> and <!-- why:end -->), with the
// links of the site written in full and plain Markdown code.
const SITE_URL = 'https://skyrise-off.github.io/disdev-ipl';
module.exports.readmeWhy = function readmeWhy(lang, S, first) {
  const base = SITE_URL + (lang === first ? '' : '/' + lang);
  return whySection(S.why)
    .replace(/\]\(([\w-]+)\.md\)/g, (m, p) => `](${base}/${p}.html)`)
    .replace(/<code>/g, '`').replace(/<\/code>/g, '`');
};
