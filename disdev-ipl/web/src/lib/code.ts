/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import type { CodeFormat } from '../types';

// Code section (docs/NUI.md 7.3 `snippet`, 7.4): format kept in localStorage, light colouring of the Lua text,
// copy done by the page (CEF 103 has no async clipboard without permission: hidden textarea + execCommand).

export const CODE_FORMATS: readonly CodeFormat[] = ['config', 'script', 'natives'];
const FORMAT_KEY = 'disdev-ipl:code';

/** Last format picked by the admin, `config` by default. */
export function readFormat(): CodeFormat {
  try {
    const v = window.localStorage.getItem(FORMAT_KEY);
    return CODE_FORMATS.includes(v as CodeFormat) ? (v as CodeFormat) : 'config';
  } catch {
    return 'config';
  }
}
export function writeFormat(format: CodeFormat): void {
  try {
    window.localStorage.setItem(FORMAT_KEY, format);
  } catch {
    // storage refused: config.lua again next time
  }
}

export interface LuaToken {
  kind: 'code' | 'comment' | 'string';
  text: string;
}

/** Splits Lua text into plain code, comments (-- to the end of the line) and quoted strings (escapes kept). */
export function luaTokens(src: string): LuaToken[] {
  const out: LuaToken[] = [];
  const push = (kind: LuaToken['kind'], from: number, to: number) => {
    if (to <= from) return;
    const last = out[out.length - 1];
    if (last && last.kind === kind) last.text += src.slice(from, to);
    else out.push({ kind, text: src.slice(from, to) });
  };
  let start = 0;
  let i = 0;
  while (i < src.length) {
    const c = src[i];
    if (c === '-' && src[i + 1] === '-') {
      push('code', start, i);
      const end = src.indexOf('\n', i);
      const j = end < 0 ? src.length : end;
      push('comment', i, j);
      i = start = j;
    } else if (c === "'" || c === '"') {
      push('code', start, i);
      let j = i + 1;
      while (j < src.length && src[j] !== c && src[j] !== '\n') j += src[j] === '\\' ? 2 : 1;
      j = Math.min(j + 1, src.length);
      push('string', i, j);
      i = start = j;
    } else i += 1;
  }
  push('code', start, src.length);
  return out;
}

export interface CodeLine {
  /** leading spaces of the line (a tab counts 4): the wrapped part of a long line goes 2 further */
  indent: number;
  tokens: LuaToken[];
}

/** One entry per line of the text (the frame draws a block per line, wrapped parts hang under it). */
export function codeLines(src: string): CodeLine[] {
  if (!src) return [];
  return src.split('\n').map((line) => {
    const lead = /^[ \t]*/.exec(line)?.[0] ?? '';
    let indent = 0;
    for (const c of lead) indent += c === '\t' ? 4 : 1;
    return { indent, tokens: luaTokens(line) };
  });
}

export interface CodePiece {
  /** space = run of spaces (a line may wrap there); word = drawn in one piece, never cut */
  kind: 'space' | 'word';
  text: string;
}

/** a quoted string up to this length is never cut (`'disdev-ipl'`, a style name) */
const SHORT_STRING = 24;
const IDENT = /[A-Za-z0-9_]/;
const IDENT_START = /[A-Za-z_]/;

/**
 * Cuts a token into pieces a long line may wrap between: at spaces, after `]` `:` `(` `,` `{` in code, and before a
 * `.` between two identifiers (code, comments and long strings). A line never wraps inside an identifier; two words that
 * follow each other are separated by a break opportunity (<wbr>) when drawn.
 */
export function codePieces(token: LuaToken): CodePiece[] {
  const out: CodePiece[] = [];
  const src = token.text;
  // a comment may hold code (the commented SetPlayerView line): same cuts as code
  const cutDots = token.kind !== 'string' || src.length > SHORT_STRING;
  const cutAfter = token.kind === 'string' ? '' : ']:(,{';
  let word = '';
  const flush = () => {
    if (word) out.push({ kind: 'word', text: word });
    word = '';
  };
  for (let i = 0; i < src.length; i++) {
    const c = src[i];
    if (c === ' ' || c === '\t') {
      flush();
      const last = out[out.length - 1];
      if (last?.kind === 'space') last.text += c;
      else out.push({ kind: 'space', text: c });
      continue;
    }
    if (cutDots && c === '.' && word && IDENT.test(src[i - 1]) && IDENT_START.test(src[i + 1] ?? '')) flush();
    word += c;
    // « (» opens a call only after a name (« SetStyle( »), never in a sentence (« (server script) »)
    if (cutAfter.includes(c) && (c !== '(' || IDENT.test(src[i - 1] ?? ''))) flush();
  }
  flush();
  return out;
}

/** Copies text to the clipboard through a hidden textarea (works in CEF 103 while the page has the focus). */
export function copyText(text: string): boolean {
  // browser mock only: ?copyfail=1 shows the refused copy (never in the build)
  if (import.meta.env.DEV && new URLSearchParams(window.location.search).get('copyfail') === '1') return false;
  const back = document.activeElement as HTMLElement | null;
  const area = document.createElement('textarea');
  area.value = text;
  area.setAttribute('readonly', '');
  area.setAttribute('aria-hidden', 'true');
  Object.assign(area.style, { position: 'fixed', top: '0', left: '0', opacity: '0', pointerEvents: 'none', userSelect: 'text' });
  document.body.appendChild(area);
  area.focus();
  area.select();
  let ok = false;
  try {
    ok = document.execCommand('copy');
  } catch {
    ok = false;
  }
  area.remove();
  back?.focus?.();
  return ok;
}
