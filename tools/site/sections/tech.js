// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// The tables of the "Technical details" block of a place: entity sets, IPLs, tints, variants and options with their
// raw names, as read from the catalogue.
const { byId, updateOf, bob74Of, esc, num } = require('../lib/data.js');
const { code, codes, copyCode, fill, fact, luaStr } = require('../lib/html.js');

const FIXED = new Set(require('../../../tests/fixtures/switches.json').fixed);
function switchFact(e, C, W) {
  if (!FIXED.has(e.id)) return W.yes;
  const why = e.partOf ? fill(C.partOfPlace, { ID: code(e.partOf) }) : esc(C.alwaysOnMap);
  return `${W.no} <span class="muted">(${why})</span>`;
}

// ---------- Lua example of an interior ----------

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


module.exports = { FIXED, switchFact, hasSets, stylesTable, tintsTable, variantsTable, optionsTable, wrap, choiceContent, objectModels };
