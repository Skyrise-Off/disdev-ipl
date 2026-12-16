// DisDev IPL - every GTA V interior and map state for FiveM (standalone)
// By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
// MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.

// Small HTML/Lua writers shared by the page builders.
const { esc } = require('./data.js');

const COPY_ICON = '<svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg>';
const copyBtn = (value, W) => `<button type="button" class="vcopy" data-copy="${esc(value)}" data-done="${esc(W.copied)}" aria-label="${esc(W.copy)} ${esc(value)}" title="${esc(W.copy)}">${COPY_ICON}</button>`;
const code = v => `<code>${esc(v)}</code>`;
const codes = list => (list && list.length ? list.map(code).join(' ') : '—');
const copyCode = (v, W) => `<span class="dd-code"><code>${esc(v)}</code>${copyBtn(v, W)}</span>`;
const fill = (s, vars) => s.replace(/@@(\w+)@@/g, (m, k) => (k in vars ? vars[k] : m));
const fact = (label, html) => `<div><dt>${label}</dt> <dd>${html}</dd> </div>`;
const luaStr = v => `'${String(v).replace(/\\/g, '\\\\').replace(/'/g, "\\'")}'`;

module.exports = { COPY_ICON, copyBtn, code, codes, copyCode, fill, fact, luaStr };
