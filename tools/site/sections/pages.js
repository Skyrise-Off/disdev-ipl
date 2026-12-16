// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Hand-written pages (texts in tools/site/i18n/<lang>/*.md), with the generated parts put in place of the
// @@TOKENS@@: counts, the bob74_ipl comparison (@@WHY@@) and the bob74_ipl -> disdev-ipl table.
const fs = require('fs'), path = require('path');
const { REPO, LANGS, interiors, FAMILIES, CATEGORIES, BOB74, bob74Of, esc, anchor, wikiImg, familyPicture, placePicture, LINKS, GTA_DOCS } = require('../lib/data.js');
const { page, link, writeNav } = require('../lib/writer.js');
const { code, fill } = require('../lib/html.js');
const P = require('../lib/places.js');
const { familyGlyph } = require('../lib/glyphs.js');
const { photosOf } = require('../lib/photos.js');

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
  const idCell = e => `[${code(e.id)}](${P.mdPathOfId(e.id)})`;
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

// ---------- home: banner, install in 3 steps, search, kinds of places ----------
function hero(lang, s) {
  const { S, T, W } = s;
  const l = p => link(lang, p);
  const stat = (n, label) => `<li><b>${n}</b>${esc(label)}</li>`;
  return [
    '<div class="dd-hero">',
    '<img class="dd-hero-bg" src="{{ \'/assets/images/cards/places.webp\' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">',
    '<div class="dd-hero-brand"><img src="{{ \'/assets/images/brand/logo-128.png\' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>',
    `<p>${esc(S.home.lead)}</p>`,
    `<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '${l('/installation.html')}' | relative_url }}">${esc(T.install)}</a><a class="btn btn-outline" href="{{ '${l('/interiors/')}' | relative_url }}">${esc(T.places)}</a><a class="btn btn-outline" href="${LINKS.github}">GitHub</a></div>`,
    `<ul class="dd-hero-stats">${stat(interiors.length, W.interiors)}${stat(FAMILIES.length, W.families)}${stat(LANGS.length, W.languages)}${stat('MIT', W.license)}</ul>`,
    '</div>',
  ].join('\n');
}
// Cards of the families, in the order of the in-game menu: picture of the update, else the glyph of the family.
function familyCards(lang, s) {
  const { W } = s;
  const used = new Set(); // two cards never share one picture
  return FAMILIES.map(f => {
    // a place of the family first (game photo, then photo of the wiki), then the poster of the update
    const options = [
      ...f.list.filter(e => photosOf(e.id).length).map(e => ({ key: photosOf(e.id)[0].card, url: photosOf(e.id)[0].card })),
      ...f.list.filter(e => placePicture(e.id)).map(e => ({ key: placePicture(e.id).file, url: wikiImg(placePicture(e.id).file, 480) })),
      ...(familyPicture(f.id) ? [{ key: familyPicture(f.id).file, url: wikiImg(familyPicture(f.id).file, 480) }] : []),
    ];
    const pick = options.find(o => !used.has(o.key));
    const card = { title: P.familyTitle(lang, f), url: link(lang, `/interiors/${f.id}.html`), text: [...new Set(f.packs.map(p => P.updateName(lang, p)))].join(', '), badge: `${f.list.length} ${f.list.length === 1 ? W.interior : W.interiors}` };
    if (pick) { used.add(pick.key); card.image = pick.url; } else card.glyph = familyGlyph(f.id);
    return card;
  });
}
function homeBody(lang, s) {
  const { S, T } = s;
  const H = S.home;
  const a = (p, label) => `[${label}](${p})`;
  return `@@HERO@@

## ${H.installTitle}

1. ${H.step1}
2. ${H.step2}

   \`\`\`cfg
   ensure disdev-ipl
   \`\`\`

3. ${H.step3}

${a('installation.md', T.install)} · ${a('first-change.md', T.first)}

## ${H.searchTitle}

${H.searchText}

## ${H.kindsTitle}

${H.kindsText}

{% include cards.html items=page.cards_families %}

## ${H.moreTitle}

${[['config', 'configuration.md'], ['command', 'console-command.md'], ['api', 'api.md'], ['debug', 'debug-tool.md'], ['migrate', 'migrate-from-bob74.md'], ['faq', 'faq.md']].map(([k, f]) => a(f, T[k])).join(' · ')}

## ${H.linksTitle}

- ${S.home.linkGithub}: [GitHub](${LINKS.github}/releases)
- ${S.home.linkDiscord}: [Discord](${LINKS.discord})
- ${S.home.linkPatreon}: [Patreon](${LINKS.patreon})
- ${S.home.linkDocs}: [DisDev GTA Docs](${GTA_DOCS}/)

@@NOTES@@`;
}
// Your first change: the same change by menu, then in config.lua.
function firstBody(s) {
  const F = s.S.first;
  return `# ${s.T.first}

${F.lead}

## 1. ${F.s1Title}

${F.s1Text}

## 2. ${F.s2Title}

${F.s2Text}

\`\`\`lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
\`\`\`

## 3. ${F.s3Title}

${F.s3Text}

{: .note }
${F.next}`;
}

// ---------- side menu: three parts ----------
function navGroups(lang, s) {
  const { S, T } = s;
  const it = (key, file, extra) => ({ title: T[key], url: link(lang, '/' + file.replace(/\.md$/, '.html')), icon: NAV_ICONS[key], ...extra });
  const families = FAMILIES.map(f => ({ title: P.familyTitle(lang, f), url: link(lang, `/interiors/${f.id}.html`) }));
  return [
    { title: S.nav.start, items: [it('home', 'index.md'), it('install', 'installation.md'), it('menu', 'menu.md'), it('first', 'first-change.md')].map(x => (x.url === link(lang, '/index.html') ? { ...x, url: link(lang, '/') } : x)) },
    { title: S.nav.places, url: link(lang, '/interiors/'), items: families },
    { title: S.nav.more, items: [it('config', 'configuration.md'), it('command', 'console-command.md'), it('api', 'api.md'), it('debug', 'debug-tool.md'), it('migrate', 'migrate-from-bob74.md'), it('faq', 'faq.md')] },
  ];
}
const PAGES = [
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
  home: 'home', install: 'package', menu: 'layout-grid', first: 'target', config: 'tool', command: 'list-details',
  api: 'code', debug: 'target', migrate: 'truck-delivery', faq: 'book',
};

module.exports = function buildPages(lang, s) {
  const { T, S, md, nav } = s;
  const vars = {
    COUNT: interiors.length, FAMILIES: FAMILIES.length, WHY: whySection(S.why), BOB74_TABLE: bob74Table(S.migrate),
    HERO: hero(lang, s),
    MENUSHOT: `<figure class="dd-shot"><img src="{{ '/assets/images/menu-${lang === 'fr' ? 'fr' : 'en'}.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>${esc(S.words.menuCaption)}</figcaption></figure>`,
    NOTES: `<p class="dd-note-small">${S.words.aiNote} ${S.words.picturesNote}</p>`,
  };
  page(lang, 'index.md', { title: T.home, icon: NAV_ICONS.home, nav_order: nav.home, permalink: link(lang, '/'), cards_families: familyCards(lang, s) }, fill(homeBody(lang, s), vars));
  page(lang, 'first-change.md', { title: T.first, icon: NAV_ICONS.first, nav_order: nav.first }, firstBody(s));
  for (const [key, rel] of PAGES) page(lang, rel, { title: T[key], icon: NAV_ICONS[key], nav_order: nav[key] }, fill(md(rel), vars));
  page(lang, 'interiors/index.md', { title: T.places, icon: 'building-store', nav_order: nav.places, has_children: true, has_toc: false, cards_families: familyCards(lang, s), old_anchors: JSON.stringify(Object.fromEntries(CATEGORIES.map(c => [c.id, `/interiors/${c.families[0]}.html`]))) },
    `# ${T.places}\n\n${S.home.kindsText}\n\n{% include cards.html items=page.cards_families %}`);
  writeNav(lang, navGroups(lang, s));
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
