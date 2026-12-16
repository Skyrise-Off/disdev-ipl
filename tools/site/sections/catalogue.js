// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Catalogue pages: interiors/index.md (families) and one page per family (interiors/<family>.md), one section per
// interior. Everything comes from disdev-ipl/data/*.json; names of the game stay in English in every language.
const { interiors, byId, FAMILIES, CATEGORIES, updateOf, bob74Of, esc, anchor, num, wikiImg, wikiPage, familyPicture, placePicture } = require('../lib/data.js');
const { page, link } = require('../lib/writer.js');

const COPY_ICON = '<svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg>';
const copyBtn = (value, W) => `<button type="button" class="vcopy" data-copy="${esc(value)}" data-done="${esc(W.copied)}" aria-label="${esc(W.copy)} ${esc(value)}" title="${esc(W.copy)}">${COPY_ICON}</button>`;
const code = v => `<code>${esc(v)}</code>`;
const codes = list => (list && list.length ? list.map(code).join(' ') : '—');
const copyCode = (v, W) => `<span class="dd-code"><code>${esc(v)}</code>${copyBtn(v, W)}</span>`;
const fill = (s, vars) => s.replace(/@@(\w+)@@/g, (m, k) => (k in vars ? vars[k] : m));
const fact = (label, html) => `<div><dt>${label}</dt><dd>${html}</dd></div>`;
const wikiSearch = name => 'https://gta.fandom.com/wiki/Special:Search?query=' + encodeURIComponent(name.replace(/\s*\(.*\)\s*/g, ' ').trim());
const familyOf = id => FAMILIES.find(f => f.id === id);
const interiorLink = (e, fromDir) => `${fromDir}${e.family}.md#${anchor(e.id)}`;

// Cards of the families of one kind of place (cards.html items); the picture is the update artwork of the GTA Wiki.
const familyCards = (list, lang, link, W) => list.map(f => {
  const pic = familyPicture(f.id);
  return {
    title: f.title,
    url: link(lang, `/interiors/${f.id}.html`),
    image: pic ? wikiImg(pic.file, 480) : '',
    text: f.packs.map(updateOf).filter((u, i, a) => a.indexOf(u) === i).join(', '),
    badge: `${f.list.length} ${f.list.length === 1 ? W.interior : W.interiors}`,
  };
});
const credit = (pic, C) => fill(C.pictureCredit, { PAGE: `<a href="${wikiPage(pic.page)}" target="_blank" rel="noopener">${esc(pic.page)}</a>` });

// ---------- switch ----------
// places that are always part of the map: the list the Lua tests compare with Choices.switchable
const FIXED = new Set(require('../../../tests/fixtures/switches.json').fixed);
function switchFact(e, C, W) {
  if (!FIXED.has(e.id)) return W.yes;
  const why = e.partOf ? fill(C.partOfPlace, { ID: code(e.partOf) }) : esc(C.alwaysOnMap);
  return `${W.no} <span class="muted">(${why})</span>`;
}

// ---------- Lua example of an interior ----------
const luaStr = v => `'${String(v).replace(/\\/g, '\\\\').replace(/'/g, "\\'")}'`;
function example(e, C) {
  const parts = [];
  if (e.styles && e.styles.values && e.styles.values.length) parts.push(`style = ${luaStr(e.styles.default || e.styles.values[0])}`);
  if (e.tint) parts.push(`tint = ${e.tint.default ?? 0}`);
  const vg = Object.entries(e.variants || {})[0];
  if (vg) {
    const [g, def] = vg;
    const v = def.default || Object.keys(def.values || {})[0];
    if (v) parts.push(`variants = { ${g} = ${luaStr(v)} }`);
  }
  const op = Object.entries(e.options || {})[0];
  if (op) parts.push(`options = { ${op[0]} = ${!op[1].default} }`);
  const lines = [`-- ${C.exampleServer}`];
  if (parts.length) lines.push(`exports['disdev-ipl']:SetStyle(${luaStr(e.id)}, { ${parts.join(', ')} })`);
  else if (FIXED.has(e.id)) lines.push(`local interior = exports['disdev-ipl']:GetInterior(${luaStr(e.id)})`);
  else lines.push(`exports['disdev-ipl']:SetEnabled(${luaStr(e.id)}, ${!e.default})`);
  if (hasSets(e)) lines.push('', `-- ${C.exampleClient}`, `exports['disdev-ipl']:OnReady(${luaStr(e.id)}, function(interior)`, 'end)');
  return '```lua\n' + lines.join('\n') + '\n```';
}
const hasSets = e => !!(e.tint || (e.tints && Object.keys(e.tints).length) || (e.styleSets && Object.keys(e.styleSets).length) || (e.variants && Object.keys(e.variants).length) || (e.options && Object.keys(e.options).length));

// ---------- tables of one interior ----------
function stylesTable(e, C) {
  if (!e.styles || !e.styles.values || !e.styles.values.length) return '';
  const byStyle = (e.ipls && e.ipls.byStyle) || {};
  const sets = e.styleSets || {};
  const withIpls = e.styles.values.some(s => (byStyle[s] || []).length);
  const withSets = e.styles.values.some(s => (sets[s] || []).length);
  const head = [C.style, withIpls ? C.ipls : null, withSets ? C.sets : null].filter(Boolean);
  const rows = e.styles.values.map(s => {
    const name = code(s) + (s === e.styles.default ? ` <span class="dd-tag">${esc(C.defaultMark)}</span>` : '');
    return '| ' + [name, withIpls ? codes(byStyle[s]) : null, withSets ? codes(sets[s]) : null].filter(x => x !== null).join(' | ') + ' |';
  });
  return `**${C.styles}**\n\n| ${head.join(' | ')} |\n|${head.map(() => '---').join('|')}|\n${rows.join('\n')}`;
}
function tintText(t, C) {
  return `${codes(t.sets)} (${fill(C.tintRange, { MIN: t.min ?? 0, MAX: t.max, DEFAULT: t.default ?? 0 })})`;
}
function tintsTable(e, C) {
  const out = [];
  if (e.tint) out.push(`**${C.tint}**: ${tintText(e.tint, C)}`);
  const groups = Object.entries(e.tints || {});
  if (groups.length) out.push(`**${C.tints}**\n\n| ${C.variantGroup} | ${C.sets} |\n|---|---|\n${groups.map(([g, t]) => `| ${code(g)} | ${tintText(t, C)} |`).join('\n')}`);
  return out.join('\n\n');
}
// Models of `objects` (model@x,y,z,heading[,pitch,roll][~tint][#room]), each model once.
const objectModels = list => [...new Set((list || []).map(o => String(o).split('@')[0]))];
function choiceContent(d, C, styles) {
  return [
    d.sets && d.sets.length ? codes(d.sets) : '',
    d.ipls && d.ipls.length ? `${esc(C.ipls)}: ${codes(d.ipls)}` : '',
    d.objects && d.objects.length ? `${esc(C.objects)}: ${codes(objectModels(d.objects))}` : '',
    styles && styles.length ? `<span class="muted">${esc(C.onlyStyles)} ${codes(styles)}</span>` : '',
  ].filter(Boolean).join('<br>') || '—';
}
function variantsTable(e, C) {
  const groups = Object.entries(e.variants || {});
  if (!groups.length) return '';
  const rows = [];
  for (const [g, def] of groups) {
    const values = Object.entries(def.values || {});
    values.forEach(([v, d], i) => {
      const label = code(v) + (v === def.default ? ` <span class="dd-tag">${esc(C.defaultMark)}</span>` : '');
      const content = choiceContent(d, C, i === 0 ? def.styles : null);
      rows.push(`| ${i === 0 ? code(g) + (def.default ? '' : `<br><span class="muted">${esc(C.variantNone)}</span>`) : ''} | ${label} | ${content} |`);
    });
  }
  return wrap(`**${C.variants}**`, `| ${C.variantGroup} | ${C.variantValues} | ${C.sets} |\n|---|---|---|\n${rows.join('\n')}`, rows.length);
}
function optionsTable(e, C, W) {
  const opts = Object.entries(e.options || {});
  if (!opts.length) return '';
  const rows = opts.map(([n, o]) => {
    const content = choiceContent(o, C, o.styles);
    return `| ${code(n)} | ${o.default ? W.yes : W.no} | ${content} |`;
  });
  return wrap(`**${C.options}**`, `| ${C.option} | ${C.default} | ${C.sets} |\n|---|---|---|\n${rows.join('\n')}`, rows.length);
}
// Long tables fold (open by default under 13 rows).
function wrap(title, table, count) {
  if (count <= 12) return `${title}\n\n${table}`;
  return `<details markdown="1">\n<summary>${title.replace(/\*\*/g, '')} (${count})</summary>\n\n${table}\n\n</details>`;
}

// ---------- header of an interior: picture and pills of its key figures ----------
function pills(e, C) {
  const n = o => Object.keys(o || {}).length;
  const list = [
    `${code(e.dlc)} ${esc(updateOf(e.dlc))}`,
    `${esc(C.minBuild)} ${code(e.minBuild)}`,
    e.styles && e.styles.values && e.styles.values.length ? `${esc(C.styles)} ${e.styles.values.length}` : '',
    n(e.variants) ? `${esc(C.variants)} ${n(e.variants)}` : '',
    n(e.options) ? `${esc(C.options)} ${n(e.options)}` : '',
    e.enhancedOnly ? esc(C.enhancedOnly) : '',
  ].filter(Boolean).map(x => `<span class="dd-pill">${x}</span>`);
  list.push(e.verified ? `<span class="dd-pill">${esc(C.verified)}</span>` : `<span class="dd-pill dd-pill--warn">${esc(C.notVerified)}</span>`);
  return `<span class="dd-pills">${list.join('')}</span>`;
}
function placeHead(e, C) {
  const pic = placePicture(e.id);
  const img = pic ? `<a class="dd-place-pic" href="${wikiPage(pic.page)}" target="_blank" rel="noopener" title="${esc(pic.page)} (GTA Wiki)"><img src="${wikiImg(pic.file, 480)}" alt="" width="200" height="113" loading="lazy" decoding="async"></a>` : '';
  return `<div class="dd-place-head">${img}${pills(e, C)}</div>`;
}
function placeCard(e) {
  const pic = placePicture(e.id);
  const thumb = pic ? `<span class="dd-pcard-thumb"><img src="${wikiImg(pic.file, 160)}" alt="" width="64" height="44" loading="lazy" decoding="async"></span>` : '';
  return `<li><a class="dd-pcard" href="#${anchor(e.id)}">${thumb}<span class="dd-pcard-body"><span class="dd-pcard-name">${esc(e.name)}</span><span class="dd-pcard-id">${esc(e.id)}</span></span></a></li>`;
}

// ---------- one interior ----------
function section(e, s) {
  const { C, W } = s;
  const c = e.coords || [0, 0, 0];
  const v3 = `vector3(${num(c[0])}, ${num(c[1])}, ${num(c[2])})`;
  const v4 = e.entry ? `vector4(${e.entry.map(num).join(', ')})` : `vector4(${num(c[0])}, ${num(c[1])}, ${num(c[2])}, 0.0)`;
  const pack = `${code(e.dlc)} <span class="muted">${esc(updateOf(e.dlc))}</span>`;
  const arch = e.archetype == null ? `<span class="muted">${esc(C.archetypeNull)}</span>` : codes([].concat(e.archetype));
  const b = bob74Of(e);
  const bob = !b ? `<span class="muted">${esc(C.bob74None)}</span>` : b.kind === 'export' ? code(b.name) + (b.pr ? ` <span class="muted">(PR #${b.pr})</span>` : '') : `<span class="muted">${esc(fill(C.bob74Default, { FILE: b.file }))}</span>`;
  const facts = [
    fact(C.id, copyCode(e.id, W)),
    fact(C.group, code(e.group)),
    fact(C.pack, pack),
    fact(C.minBuild, code(e.minBuild)),
    fact(C.default, e.default ? W.yes : W.no),
    fact(C.switchOff, switchFact(e, C, W)),
    e.enhancedOnly ? fact(C.enhancedOnly, W.yes) : '',
    fact(C.coords, copyCode(v3, W)),
    fact(C.entry, copyCode(v4, W) + (!e.entry ? `<br><span class="muted">${esc(C.entryNull)}</span>` : e.entryVerified === false ? `<br><span class="muted">${esc(C.entryCandidate)}</span>` : '')),
    e.yacht && Array.isArray(e.yacht.at) ? fact(C.yacht, copyCode(`vector4(${e.yacht.at.map(num).join(', ')})`, W)) : '',
    fact(C.archetype, arch),
    fact(C.radius, code(e.radius)),
    fact(C.verified, e.verified ? code(e.verified) : `<span class="muted">${esc(C.notVerified)}</span>`),
    fact(C.bob74, bob),
  ].filter(Boolean).join('');

  const ipls = e.ipls || {};
  const iplLines = [];
  if ((ipls.base || []).length) iplLines.push(`- ${C.iplsBase}: ${codes(ipls.base)}`);
  if ((ipls.room || []).length) iplLines.push(`- ${C.iplsRoom}: ${codes(ipls.room)}`);
  if ((ipls.remove || []).length) iplLines.push(`- ${C.iplsRemove}: ${codes(ipls.remove)}`);
  const extra = [];
  if ((e.exclusiveWith || []).length) extra.push(`- ${C.exclusive}: ${e.exclusiveWith.map(x => (byId[x] ? `[${code(x)}](${interiorLink(byId[x], '')})` : code(x))).join(', ')}`);
  if (e.signage) extra.push(`- ${C.signage}: ${code(typeof e.signage === 'string' ? e.signage : JSON.stringify(e.signage))}`);
  if ((e.special || []).length) extra.push(`- ${C.special}: ${codes(e.special)}`);
  if ((e.timecycles || []).length) extra.push(`- Timecycles: ${codes(e.timecycles.map(t => (typeof t === 'string' ? t : t.name || JSON.stringify(t))))}`);
  if (e.notes) extra.push(`- ${C.notes}: ${esc(e.notes)}`);
  extra.push(`- ${C.sources}: ${codes(e.sources || [])}`);
  extra.push(`- [${C.pictures}](${wikiSearch(e.name)})`);

  return [
    `<h2 id="${anchor(e.id)}">${esc(e.name)}</h2>`,
    placeHead(e, C),
    `<dl class="dd-facts dd-facts--interior">${facts}</dl>`,
    iplLines.length ? `**${C.ipls}**\n\n${iplLines.join('\n')}` : '',
    stylesTable(e, C),
    tintsTable(e, C),
    variantsTable(e, C),
    optionsTable(e, C, W),
    extra.join('\n'),
    `**${C.example}**\n\n${example(e, C)}`,
  ].filter(Boolean).join('\n\n');
}

module.exports = function buildCatalogue(lang, s) {
  const { T, C, W, S, nav } = s;
  // Index: one section per kind of place, with the cards of its families (the cards come from front matter keys cards_<kind>).
  const front = { title: T.catalogue, icon: 'building-store', nav_order: nav.catalogue, has_children: true, has_toc: false };
  const sections = CATEGORIES.map(c => {
    const list = c.families.map(id => FAMILIES.find(f => f.id === id));
    front['cards_' + c.id] = familyCards(list, lang, link, W);
    const n = list.reduce((sum, f) => sum + f.list.length, 0);
    return `<h2 id="${c.id}">${esc(S.categories[c.id].name)} <span class="dd-count">${n}</span></h2>\n\n${esc(S.categories[c.id].text)}\n\n{% include cards.html items=page.cards_${c.id} %}`;
  });
  page(lang, 'interiors/index.md', front, `
# ${T.catalogue}

${fill(C.intro, { COUNT: interiors.length, FAMILIES: FAMILIES.length })}

{: .note }
${fill(C.notTested, { COUNT: interiors.length })}

${sections.join('\n\n')}

## ${C.allFamilies}

| ${T.catalogue} | # | DLC | Build |
|---|---|---|---|
${FAMILIES.map(f => `| [${esc(f.title)}](${f.id}.md) | ${f.list.length} | ${f.packs.map(code).join(' ')} | ${code(f.minBuild)} |`).join('\n')}

<p class="dd-note-small">${S.words.picturesNote}</p>
`);
  FAMILIES.forEach((f, i) => {
    const pic = familyPicture(f.id);
    const banner = pic ? `<figure class="dd-banner"><img src="${wikiImg(pic.file, 960)}" alt="" width="960" height="270" decoding="async"><figcaption>${credit(pic, C)}</figcaption></figure>` : '';
    page(lang, `interiors/${f.id}.md`, { title: f.title, parent: T.catalogue, nav_order: i + 1 }, `
# ${esc(f.title)}

${banner}

${fill(C.familyIntro, { COUNT: f.list.length, PACKS: f.packs.map(p => `${code(p)} (${esc(updateOf(p))})`).join(', '), BUILD: code(f.minBuild) })}

<ul class="dd-pcards">
${f.list.map(placeCard).join('\n')}
</ul>

${f.list.map(e => section(e, s)).join('\n\n<hr>\n\n')}
`);
  });
};
module.exports.familyCards = familyCards;
module.exports.familyOf = familyOf;
module.exports.interiorLink = interiorLink;
module.exports.code = code;
module.exports.fill = fill;
