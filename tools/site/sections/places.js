// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// The pages of the places: places/<name>.md (one place, or one series of identical places), kinds/<kind>.md (the
// places of one kind, with the small ones written in full) and places/index.md (the seven kinds).
// Every page has the same order: where it is, what you can change, a complete example, technical details.
const { interiors, FAMILIES, CATEGORIES, updateOf, bob74Of, esc, anchor, num, wikiImg, wikiPage, placePicture, familyPicture } = require('../lib/data.js');
const { code, codes, copyCode, copyBtn, fill, fact, luaStr } = require('../lib/html.js');
const { page, link } = require('../lib/writer.js');
const { familyGlyph } = require('../lib/glyphs.js');
const { photosOf, coverOf } = require('../lib/photos.js');
const P = require('../lib/places.js');
const T = require('./tech.js');

const wikiSearch = name => 'https://gta.fandom.com/wiki/Special:Search?query=' + encodeURIComponent(name.replace(/\s*\(.*\)\s*/g, ' ').trim());
const v3 = e => { const c = e.coords || [0, 0, 0]; return `vector3(${num(c[0])}, ${num(c[1])}, ${num(c[2])})`; };
const v4 = e => (e.entry ? `vector4(${e.entry.map(num).join(', ')})` : v3(e).replace('vector3', 'vector4').replace(/\)$/, ', 0.0)'));
const has = o => !!o && Object.keys(o).length > 0;
const hasStyles = e => !!(e.styles && e.styles.values && e.styles.values.length);
const folded = (title, body, count) => (count <= 10 ? body : `<details markdown="1">\n<summary>${esc(title)} (${count})</summary>\n\n${body}\n\n</details>`);
const tag = C => ` <span class="dd-tag">${esc(C.defaultMark)}</span>`;

// ---------- what you can change ----------
// One fragment per choice, to put inside the braces of Config.Interiors['<id>'] = { ... }.
const frag = {
  style: v => `style = ${luaStr(v)}`,
  tint: n => `tint = ${n}`,
  tints: (g, n) => `tints = { ${g} = ${n} }`,
  variant: (g, v) => `variants = { ${g} = ${v === false ? 'false' : luaStr(v)} }`,
  option: (n, b) => `options = { ${n} = ${b} }`,
};
// A value as a small pill with its copy button (the button copies the line of that value).
const valueItem = (label, isDefault, fragment, W, C) => `<span class="dd-value${isDefault ? ' is-default' : ''}">${esc(label)}${isDefault ? tag(C) : ''}${copyBtn(fragment, W)}</span>`;
const values = items => `<div class="dd-values">${items.join('')}</div>`;
// Every copy button gives a whole line that works alone (server script, same choices as config.lua).
const line = (e, fragment) => `exports['disdev-ipl']:SetStyle(${luaStr(e.id)}, { ${fragment} })`;
const fragRow = (label, fragment, W) => `| ${label} | ${copyCode(fragment, W)} |`;
function changes(e, ctx) {
  const { lang, C, W, pl } = ctx, L = k => P.labelOf(lang, k);
  const out = [];
  if (hasStyles(e)) {
    const photos = photosOf(e.id);
    const cardFor = v => photos.styles[v] || (v === e.styles.default && photos.angles[0]) || null; // the default style shows the first angle
    if (e.styles.values.some(cardFor)) {
      const cards = e.styles.values.map(v => { const ph = cardFor(v); const isDef = !ctx.varies && v === e.styles.default; return `<div class="dd-style-card">${ph ? `<img src="{{ '${ph.card}' | relative_url }}" alt="${esc(fill(ctx.pl.photoAltStyle, { PLACE: P.nameOf(lang, e), STYLE: L(v) }))}" width="640" height="360" loading="lazy" decoding="async">` : `<span class="dd-style-none">${familyGlyph(e.family)}</span>`}<span class="dd-style-foot"><span>${esc(L(v))}${isDef ? tag(C) : ''}</span>${copyBtn(line(e, frag.style(v)), W)}</span></div>`; });
      out.push(`### ${C.style}\n\n<div class="dd-style-cards">${cards.join('')}</div>`);
    } else out.push(`### ${C.style}\n\n${values(e.styles.values.map(v => valueItem(L(v), !ctx.varies && v === e.styles.default, line(e, frag.style(v)), W, C)))}`);
  }
  if (e.tint) {
    const t = e.tint;
    out.push(`### ${C.tint}\n\n${fill(C.tintRange, { MIN: t.min ?? 0, MAX: t.max, DEFAULT: t.default ?? 0 })}\n\n${copyCode(line(e, frag.tint(t.default ?? 0)), W)}`);
  }
  if (has(e.tints)) {
    const rows = Object.entries(e.tints).map(([g, t]) => `| ${esc(L(g))} | ${fill(C.tintRange, { MIN: t.min ?? 0, MAX: t.max, DEFAULT: t.default ?? 0 })} | ${copyCode(line(e, frag.tints(g, t.default ?? 0)), W)} |`);
    out.push(`### ${C.tints}\n\n| ${C.variantGroup} | ${pl.values} | ${pl.copyLine} |\n|---|---|---|\n${rows.join('\n')}`);
  }
  if (has(e.variants)) {
    const groups = Object.entries(e.variants).map(([g, d]) => {
      const items = Object.keys(d.values || {}).map(v => valueItem(L(v), !ctx.varies && v === d.default, line(e, frag.variant(g, v)), W, C));
      if (!d.default) items.push(valueItem(pl.none, !ctx.varies, line(e, frag.variant(g, false)), W, C));
      return `**${esc(L(g))}**\n\n${values(items)}`;
    });
    out.push(`### ${C.variants}\n\n${groups.join('\n\n')}`);
  }
  if (has(e.options)) {
    const rows = Object.entries(e.options).map(([n, o]) => `| ${esc(L(n))} | ${o.default ? W.yes : W.no} | ${copyCode(line(e, frag.option(n, !o.default)), W)} |`);
    out.push(`### ${C.options}\n\n${folded(C.options, `| ${C.option} | ${C.default} | ${pl.copyLine} |\n|---|---|---|\n${rows.join('\n')}`, rows.length)}`);
  }
  if (e.signage) out.push(`### ${C.signage}\n\n${esc(pl.signText)}\n\n${copyCode(line(e, "sign = 'My Company'"), W)}`);
  return out;
}
function onOff(e, ctx) {
  const { C, W, pl } = ctx;
  if (T.FIXED.has(e.id)) return `${pl.always}`;
  const off = `exports['disdev-ipl']:SetEnabled(${luaStr(e.id)}, ${!e.default})`;
  return `${fill(pl.onOffText, { STATE: e.default ? W.yes : W.no })}\n\n${copyCode(off, W)}`;
}

// ---------- complete example (commented, ready to copy) ----------
function example(e, ctx) {
  const { lang, C, pl } = ctx, L = k => P.labelOf(lang, k);
  const list = values => (values.length > 6 ? `${values.length} ${pl.values.toLowerCase()}` : values.map(L).join(' / '));
  const lines = [`-- ${pl.exCfg}`, `Config.Interiors[${luaStr(e.id)}] = {`];
  if (hasStyles(e)) lines.push(`    style = ${luaStr(e.styles.default || e.styles.values[0])}, -- ${C.style}: ${list(e.styles.values)}`);
  if (e.tint) lines.push(`    tint = ${e.tint.default ?? 0}, -- ${C.tint}: ${e.tint.min ?? 0}-${e.tint.max}`);
  if (has(e.tints)) lines.push('    tints = {', ...Object.entries(e.tints).map(([g, t]) => `        ${g} = ${t.default ?? 0}, -- ${L(g)}: ${t.min ?? 0}-${t.max}`), '    },');
  if (has(e.variants)) {
    lines.push('    variants = {');
    for (const [g, d] of Object.entries(e.variants)) {
      const vals = Object.keys(d.values || {});
      lines.push(`        ${g} = ${d.default ? luaStr(d.default) : 'false'}, -- ${L(g)}: ${vals.length > 6 ? `${vals.length} ${pl.values.toLowerCase()}` : list(vals)}`);
    }
    lines.push('    },');
  }
  if (has(e.options)) lines.push('    options = {', ...Object.entries(e.options).map(([n, o]) => `        ${n} = ${!!o.default}, -- ${L(n)}`), '    },');
  if (e.signage) lines.push("    sign = 'My Company', -- " + C.signage);
  if (lines.length === 2) lines.push(`    -- ${pl.exNone}`);
  lines.push('}', '', `-- ${C.exampleServer}`);
  const parts = [];
  if (hasStyles(e)) parts.push(frag.style(e.styles.default || e.styles.values[0]));
  if (parts.length) lines.push(`exports['disdev-ipl']:SetStyle(${luaStr(e.id)}, { ${parts.join(', ')} })`);
  else if (T.FIXED.has(e.id)) lines.push(`local interior = exports['disdev-ipl']:GetInterior(${luaStr(e.id)})`);
  else lines.push(`exports['disdev-ipl']:SetEnabled(${luaStr(e.id)}, ${!e.default})`);
  if (T.hasSets(e)) lines.push('', `-- ${C.exampleClient}`, `exports['disdev-ipl']:OnReady(${luaStr(e.id)}, function(interior)`, 'end)');
  const block = '```lua\n' + lines.join('\n') + '\n```';
  return block;
}

// ---------- technical details (one folded block) ----------
function technicalOne(e, ctx) {
  const { lang, C, W, pl } = ctx;
  const b = bob74Of(e);
  const bob = !b ? `<span class="muted">${esc(C.bob74None)}</span>` : b.kind === 'export' ? code(b.name) + (b.pr ? ` <span class="muted">(PR #${b.pr})</span>` : '') : `<span class="muted">${esc(fill(C.bob74Default, { FILE: b.file }))}</span>`;
  const arch = e.archetype == null ? `<span class="muted">${esc(C.archetypeNull)}</span>` : codes([].concat(e.archetype));
  const en = P.nameOf('en', e);
  const english = P.updateName('en', e.dlc);
  const facts = [
    fact(C.group, code(e.group)),
    fact(C.pack, `${code(e.dlc)} <span class="muted">${esc(P.updateName(lang, e.dlc))}${english !== P.updateName(lang, e.dlc) ? ` / ${esc(english)}` : ''}</span>`),
    fact(C.minBuild, code(e.minBuild)),
    fact(C.default, e.default ? W.yes : W.no),
    fact(C.switchOff, T.switchFact(e, C, W)),
    e.enhancedOnly ? fact(C.enhancedOnly, W.yes) : '',
    fact(C.archetype, arch),
    fact(C.radius, code(e.radius)),
    fact(C.verified, e.verified ? code(e.verified) : `<span class="muted">${esc(C.notVerified)}</span>`),
    fact(C.bob74, bob),
    en !== P.nameOf(lang, e) ? fact(pl.nameEn, esc(en)) : '',
  ].filter(Boolean).join('');
  const ipls = e.ipls || {};
  const iplLines = [];
  if ((ipls.base || []).length) iplLines.push(`- ${C.iplsBase}: ${codes(ipls.base)}`);
  if ((ipls.room || []).length) iplLines.push(`- ${C.iplsRoom}: ${codes(ipls.room)}`);
  if ((ipls.remove || []).length) iplLines.push(`- ${C.iplsRemove}: ${codes(ipls.remove)}`);
  const extra = [];
  if ((e.exclusiveWith || []).length) extra.push(`- ${C.exclusive}: ${e.exclusiveWith.map(x => (P.unitOf[x] ? `<a href="{{ '${link(lang, P.pathOfId(x))}' | relative_url }}">${code(x)}</a>` : code(x))).join(', ')}`);
  if (e.signage) extra.push(`- ${C.signage}: ${code(typeof e.signage === 'string' ? e.signage : JSON.stringify(e.signage))}`);
  if ((e.special || []).length) extra.push(`- ${C.special}: ${codes(e.special)}`);
  if ((e.timecycles || []).length) extra.push(`- Timecycles: ${codes(e.timecycles.map(t => (typeof t === 'string' ? t : t.name || JSON.stringify(t))))}`);
  if (e.notes) extra.push(`- ${C.notes}: ${esc(e.notes)}`);
  extra.push(`- ${C.sources}: ${codes(e.sources || [])}`);
  extra.push(`- <a href="${wikiSearch(e.name)}" target="_blank" rel="noopener">${esc(C.pictures)}</a>`);
  return [
    `<dl class="dd-facts dd-facts--interior">${facts}</dl>`,
    iplLines.length ? `**${C.ipls}**\n\n${iplLines.join('\n')}` : '',
    T.stylesTable(e, C), T.tintsTable(e, C), T.variantsTable(e, C), T.optionsTable(e, C, W),
    extra.join('\n'),
  ].filter(Boolean).join('\n\n');
}
function technical(u, ctx) {
  const { C, W, pl } = ctx;
  let body;
  if (u.entries.length === 1) body = technicalOne(u.entries[0], ctx);
  else {
    const rows = u.entries.map(e => {
      const b = bob74Of(e);
      return `| ${code(e.id)} | ${e.archetype == null ? '—' : codes([].concat(e.archetype))} | ${code(e.radius)} | ${e.verified ? code(e.verified) : '—'} | ${b && b.kind === 'export' ? code(b.name) : '—'} |`;
    });
    body = `| ${C.id} | ${C.archetype} | ${C.radius} | ${C.verified} | ${C.bob74} |\n|---|---|---|---|---|\n${rows.join('\n')}\n\n${technicalOne(u.entries[0], ctx)}`;
  }
  return `<details class="dd-tech" markdown="1">\n<summary>${esc(pl.details)}</summary>\n\n${body}\n\n</details>`;
}

// ---------- header: picture and one sentence ----------
function head(u, ctx) {
  const { lang, C, pl } = ctx;
  const e = P.first(u);
  const shots = photosOf(e.id).angles;
  const pic = placePicture(e.id);
  let media = '';
  if (shots.length) {
    const hero = `<img class="dd-hero-photo" src="{{ '${shots[0].full}' | relative_url }}" alt="${esc(fill(pl.photoAlt, { PLACE: P.unitTitle(lang, u) }))}" width="1280" height="720" fetchpriority="high" decoding="async">`;
    const more = shots.slice(1).map((s, i) => `<a href="{{ '${s.full}' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '${s.card}' | relative_url }}" alt="${esc(fill(pl.photoAltAngle, { PLACE: P.unitTitle(lang, u), N: String(i + 2) }))}" width="640" height="360" loading="lazy" decoding="async"></a>`).join('');
    media = `<figure class="dd-place-photos">${hero}${more ? `<div class="dd-place-angles">${more}</div>` : ''}<figcaption>${esc(pl.photoCredit)}</figcaption></figure>`;
  } else if (pic) {
    media = `<figure class="dd-place-photos"><a href="${wikiPage(pic.page)}" target="_blank" rel="noopener" title="${esc(pic.page)} (GTA Wiki)"><img class="dd-hero-photo" src="${wikiImg(pic.file, 960)}" alt="" width="960" height="540" decoding="async"></a><figcaption>${fill(C.pictureCredit, { PAGE: esc(pic.page) })}</figcaption></figure>`;
  }
  const fam = FAMILIES.find(f => f.id === e.family);
  const sentence = fill(pl.sentence, { UPDATE: P.updateName(lang, e.dlc), FAMILY: P.familyTitle(lang, fam) });
  const warn = u.entries.some(x => !x.verified) ? `<p class="dd-warn-small">${esc(pl.warn)}</p>` : '';
  return `${media}\n\n<p class="dd-place-sentence">${esc(sentence)}</p>\n\n${warn}`;
}

// ---------- where it is ----------
function where(u, ctx) {
  const { lang, C, W, pl } = ctx;
  if (u.entries.length === 1) {
    const e = u.entries[0];
    const entry = copyCode(v4(e), W) + (!e.entry ? `<br><span class="muted">${esc(C.entryNull)}</span>` : e.entryVerified === false ? `<br><span class="muted">${esc(C.entryCandidate)}</span>` : '');
    const facts = [fact(pl.coords, copyCode(v3(e), W)), fact(C.entry, entry), fact(C.id, copyCode(e.id, W)),
      e.yacht && Array.isArray(e.yacht.at) ? fact(C.yacht, copyCode(`vector4(${e.yacht.at.map(num).join(', ')})`, W)) : ''].filter(Boolean).join('');
    return `<dl class="dd-facts dd-facts--interior">${facts}</dl>`;
  }
  const L = k => P.labelOf(lang, k);
  const defaults = e => defaultsText(lang, e);
  const showDefaults = new Set(u.entries.map(defaults)).size > 1;
  const head = [pl.name, C.id, pl.coords, showDefaults ? pl.colDefault : null].filter(Boolean);
  const rows = u.entries.map(e => `| ${esc(P.nameOf(lang, e))} | ${copyCode(e.id, W)} | ${copyCode(v3(e), W)} |${showDefaults ? ` ${esc(defaults(e))} |` : ''}`);
  return `${esc(pl.sameChoices)}\n\n| ${head.join(' | ')} |\n|${head.map(() => '---').join('|')}|\n${rows.join('\n')}`;
}

// ---------- one place ----------
function placeBody(u, base) {
  const ctx = { ...base, varies: u.entries.length > 1 && new Set(u.entries.map(x => defaultsText(base.lang, x))).size > 1 };
  const { C, pl } = ctx;
  const e = P.first(u);
  const settings = P.hasSettings(e);
  const change = settings ? changes(e, ctx) : [];
  const nothing = !settings ? `${esc(pl.nothing)}` : '';
  const note = u.entries.length > 1 ? `\n\n${esc(pl.useId)}` : '';
  return [
    `# ${esc(P.unitTitle(ctx.lang, u))}`,
    head(u, ctx),
    `## ${pl.where} {#where}`,
    where(u, ctx),
    `## ${pl.canChange} {#change}`,
    nothing,
    `### ${esc(pl.onOff)}\n\n${onOff(e, ctx)}${note}`,
    settings ? `${esc(pl.oneAtATime)}` : '',
    ...change,
    `## ${pl.example} {#example}`,
    example(e, ctx),
    technical(u, ctx),
  ].filter(Boolean).join('\n\n');
}

// ---------- cards: image on top, name below (cards.html). Game photo, else the photo of the wiki, else the glyph of the family ----------
function placeCard(u, lang) {
  const e = P.first(u);
  const shots = [coverOf(e.id)].filter(Boolean), pic = placePicture(e.id);
  const card = { title: P.unitTitle(lang, u), url: link(lang, P.unitPath(u)), text: P.updateName(lang, e.dlc) };
  if (shots.length) card.image = shots[0].card;
  else if (pic) card.image = wikiImg(pic.file, 480);
  else card.glyph = familyGlyph(e.family);
  return card;
}

// ---------- build: one page per place and one page per family (the list of its places) ----------
module.exports = function buildPlaces(lang, s) {
  const { S, T: titles, C, W } = s;
  const ctx = { lang, C, W, pl: S.pl, S };
  for (const u of P.units) {
    const f = FAMILIES.find(x => x.id === u.family);
    page(lang, `places/${u.slug}.md`, { title: P.unitTitle(lang, u), parent: P.familyTitle(lang, f), grand_parent: titles.places, nav_exclude: true, nav_url: link(lang, `/interiors/${f.id}.html`) }, placeBody(u, ctx));
  }
  for (const f of FAMILIES) {
    const pic = familyPicture(f.id);
    const banner = pic ? `<figure class="dd-banner"><img src="${wikiImg(pic.file, 960)}" alt="" width="960" height="270" decoding="async"><figcaption>${fill(C.pictureCredit, { PAGE: `<a href="${wikiPage(pic.page)}" target="_blank" rel="noopener">${esc(pic.page)}</a>` })}</figcaption></figure>` : '';
    const updates = [...new Set(f.packs.map(p => P.updateName(lang, p)))].join(', ');
    const old = Object.fromEntries(f.list.map(e => [anchor(e.id), P.pathOfId(e.id)]));
    page(lang, `interiors/${f.id}.md`, { title: P.familyTitle(lang, f), parent: titles.places, has_children: true, has_toc: false, cards_places: f.list.map(e => placeCard(P.unitOf[e.id], lang)), nav_url: link(lang, `/interiors/${f.id}.html`), old_anchors: JSON.stringify(old) }, [
      `# ${esc(P.familyTitle(lang, f))}`, banner, `${esc(C.pack)}: ${esc(updates)}`,
      '{% include cards.html items=page.cards_places %}',
    ].filter(Boolean).join('\n\n'));
  }
};
