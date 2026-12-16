/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
// Pure model of server/menu*.lua for the browser mock (dev only): summaries, detail, apply / enable / reset / undo
// with the same refusals. Built from the real catalogue files of the resource.
import type { ChangedItem, Choices, FamilyInfo, InteriorDetail, InteriorSummary, OpenMessage, Patch, Pictures } from '../types';
import en from '../../../locales/en.json';
import fr from '../../../locales/fr.json';
import previews from '../../../data/previews.json';
import index from '../../../data/index.json';
// places without a switch and rooms that stay: the list the Lua tests compare with Choices.switchable
import switches from '../../../../tests/fixtures/switches.json';

interface Tint {
  default: number;
  max: number;
  min?: number;
}
interface Entry {
  id: string;
  name: string;
  family: string;
  group: string;
  dlc: string;
  minBuild: number;
  enhancedOnly: boolean;
  default: boolean;
  styles: { default: string; values: string[] } | null;
  tint: Tint | null;
  tints?: Record<string, Tint>;
  variants?: Record<string, { default: string | null; values: Record<string, unknown> }>;
  options?: Record<string, { default?: boolean; sets?: string[] }>;
  signage?: string | null;
  partOf?: string;
  coords?: number[];
  ipls?: { base?: string[]; byStyle?: Record<string, string[]> };
  exclusiveWith?: string[];
}

const files = import.meta.glob('../../../data/*.json', { eager: true, import: 'default' }) as Record<string, unknown>;
let BUILD = 3889;
const SIGN_MAX = 32;
const BASE_FAMILIES = ['world', 'story', 'northyankton', 'gtao'];
const LONG = ' with a much longer name to check wrapping in every column of the menu';

function catalogue(): Entry[] {
  const out: Entry[] = [];
  for (const file of (index as { files: string[] }).files) {
    const raw = files[`../../../data/${file}`] as Entry[] | { interiors: Entry[] } | undefined;
    if (!raw) continue;
    out.push(...(Array.isArray(raw) ? raw : raw.interiors));
  }
  return out.sort((a, b) => (a.id < b.id ? -1 : 1));
}

const keys = <V>(m: Record<string, V> | undefined | null) => Object.keys(m ?? {}).sort();

function defaults(e: Entry): Choices {
  const options: Record<string, boolean> = {};
  for (const k of keys(e.options)) options[k] = e.options![k].default === true;
  const tints: Record<string, number> = {};
  for (const k of keys(e.tints)) tints[k] = e.tints![k].default;
  const variants: Record<string, string | false> = {};
  for (const k of keys(e.variants)) variants[k] = e.variants![k].default ?? false;
  return { style: e.styles?.default, tint: e.tint?.default, tints, variants, options };
}

function series(names: string[]) {
  const groups = new Map<string, { name: string; n: number }[]>();
  for (const name of names) {
    const m = /^(.*?)_?(\d+)$/.exec(name);
    if (!m || !m[1]) continue;
    const list = groups.get(m[1]) ?? [];
    list.push({ name, n: Number(m[2]) });
    groups.set(m[1], list);
  }
  const out: { name: string; items: string[] }[] = [];
  const inSeries = new Set<string>();
  for (const [name, list] of groups) {
    if (list.length < 3) continue;
    list.sort((a, b) => a.n - b.n || (a.name < b.name ? -1 : 1));
    out.push({ name, items: list.map((i) => i.name) });
    list.forEach((i) => inSeries.add(i.name));
  }
  return { out, inSeries };
}

const same = (a: unknown, b: unknown) => JSON.stringify(a) === JSON.stringify(b);
const clone = <T>(v: T): T => JSON.parse(JSON.stringify(v)) as T;

interface State {
  enabled: boolean;
  choices: Choices;
}

export interface MockOptions {
  lang: string;
  persist: boolean;
  teleport: boolean;
  modified: boolean;
  long: boolean;
  noPictures: boolean;
  broken: boolean;
  mlo: boolean;
  build?: number;
}

const FIXED = new Set(switches.fixed);
const ROOM_STAYS = new Set(switches.roomStays);

/** IPL names of a place (base and styles), to find the places that share one. */
const iplsOf = (e: Entry) => [...(e.ipls?.base ?? []), ...Object.values(e.ipls?.byStyle ?? {}).flat()];

export class MockServer {
  entries: Entry[];
  byId: Map<string, Entry>;
  state = new Map<string, State>();
  pictures: Record<string, Pictures>;
  canTeleport: boolean;
  mlo: boolean;
  undoItems: { at: number; items: { id: string; before: State; after: State }[] } | null = null;
  hits: number[] = [];

  constructor(opt: MockOptions) {
    BUILD = opt.build ?? 3889;
    this.entries = catalogue();
    if (opt.long) for (const e of this.entries) e.name += LONG;
    this.byId = new Map(this.entries.map((e) => [e.id, e]));
    for (const e of this.entries) this.state.set(e.id, { enabled: e.default, choices: defaults(e) });
    this.canTeleport = opt.teleport;
    this.mlo = opt.mlo;
    this.pictures = {};
    if (!opt.noPictures) {
      for (const [id, p] of Object.entries(previews as Record<string, Pictures & { source?: string }>)) {
        const { source: _source, ...refs } = p;
        this.pictures[id] = refs;
      }
      // ?broken=1: the main picture of the first office points to a texture that does not exist
      if (opt.broken && this.pictures['executive.office.arcadius']) this.pictures['executive.office.arcadius'].main = 'NOT_A_DICT/missing';
      // ?broken=1: the second picture of the bunker gallery is missing too (skipped by the arrows, no dot once known)
      const bunker = this.pictures['gunrunning.bunker.main'];
      if (opt.broken && bunker?.gallery) bunker.gallery = [bunker.gallery[0], 'NOT_A_DICT/gallery', ...bunker.gallery.slice(1)];
    }
    if (opt.modified) {
      this.change('executive.office.arcadius', { style: 'ice', options: { cash_01: true, cash_02: true, cash_03: true } });
      this.change('biker.clubhouse.1', { tint: 6 });
      const off = this.entries.find((e) => e.family === 'world' && e.default);
      if (off) this.state.get(off.id)!.enabled = false;
    }
  }

  private change(id: string, patch: Patch) {
    const s = this.state.get(id);
    if (s) s.choices = this.merge(s.choices, patch);
  }

  private merge(c: Choices, p: Patch): Choices {
    const out = clone(c);
    if (p.style !== undefined) out.style = p.style;
    if (p.tint !== undefined) out.tint = p.tint;
    if (p.sign !== undefined) out.sign = p.sign === '' ? undefined : p.sign;
    if (p.options) out.options = { ...out.options, ...p.options };
    if (p.tints) out.tints = { ...out.tints, ...p.tints };
    if (p.variants) out.variants = { ...out.variants, ...p.variants };
    return out;
  }

  usable(e: Entry): { ok: boolean; reason: string | null; build: number | null } {
    if (e.minBuild > BUILD) return { ok: false, reason: 'needs_build', build: e.minBuild };
    if (e.enhancedOnly) return { ok: false, reason: 'enhanced_only', build: null };
    return { ok: true, reason: null, build: null };
  }

  enabled(e: Entry): boolean {
    if (!FIXED.has(e.id)) return this.state.get(e.id)!.enabled;
    const parent = e.partOf ? this.byId.get(e.partOf) : undefined;
    return !parent || this.enabled(parent);
  }

  keptBy(e: Entry) {
    const mine = new Set(iplsOf(e));
    const sharing = this.entries.filter((o) => o.id !== e.id && iplsOf(o).some((n) => mine.has(n)));
    if (!sharing.length) return undefined;
    return this.enabled(e) ? [] : sharing.filter((o) => this.enabled(o)).map((o) => ({ id: o.id, name: o.name }));
  }

  modified(e: Entry): boolean {
    const s = this.state.get(e.id)!;
    return s.enabled !== e.default || !same(s.choices, defaults(e));
  }

  summary(e: Entry): InteriorSummary {
    const u = this.usable(e);
    const s = this.state.get(e.id)!;
    return {
      id: e.id,
      name: e.name,
      family: e.family,
      dlc: e.dlc,
      available: u.ok,
      reason: u.reason,
      needBuild: u.build,
      enabled: u.ok && this.enabled(e),
      modified: this.modified(e),
      style: s.choices.style ?? null,
      keptBy: this.keptBy(e),
      picture: this.pictures[e.id]?.main ?? null,
    };
  }

  families(): FamilyInfo[] {
    const order = (index as { files: string[] }).files.map((f) => f.replace('.json', ''));
    const map = new Map<string, FamilyInfo & { rank: number }>();
    for (const e of this.entries) {
      let f = map.get(e.family);
      if (!f) {
        const base = BASE_FAMILIES.indexOf(e.family);
        f = { id: e.family, count: 0, usable: 0, rank: base >= 0 ? base - 100 : 0 };
        map.set(e.family, f);
      }
      f.count += 1;
      if (this.usable(e).ok) f.usable += 1;
      if (!BASE_FAMILIES.includes(e.family)) f.rank = Math.max(f.rank, order.indexOf(e.dlc) + 1 || 999);
    }
    return [...map.values()]
      .sort((a, b) => ((a.usable > 0) !== (b.usable > 0) ? (a.usable > 0 ? -1 : 1) : a.rank - b.rank || (a.id < b.id ? -1 : 1)))
      .map(({ rank: _rank, ...f }) => f);
  }

  hasPicture(ref: string): boolean {
    if (ref.startsWith('NOT_A_DICT/')) return false;
    for (const p of Object.values(this.pictures)) if (JSON.stringify(p).includes(`"${ref}"`)) return true;
    return false;
  }

  private hit(): boolean {
    const now = Date.now();
    this.hits = this.hits.filter((t) => now - t < 2000);
    this.hits.push(now);
    return this.hits.length <= 8;
  }

  get(id: string) {
    const e = this.byId.get(id);
    if (!e) return { ok: false, reason: 'unknown_interior' };
    const s = this.state.get(id)!;
    const names = keys(e.options);
    const { out, inSeries } = series(names);
    const detail: InteriorDetail = {
      ...this.summary(e),
      default: e.default,
      switchable: !FIXED.has(e.id),
      roomStays: ROOM_STAYS.has(e.id),
      partOf: e.partOf ? { id: e.partOf, name: this.byId.get(e.partOf)!.name } : null,
      styles: e.styles ? clone(e.styles) : null,
      tint: e.tint ? { min: e.tint.min, max: e.tint.max, default: e.tint.default } : null,
      tints: keys(e.tints).map((name) => ({ name, ...e.tints![name] })),
      variants: keys(e.variants).map((name) => ({
        name,
        default: e.variants![name].default ?? false,
        values: keys(e.variants![name].values),
        allowNone: e.variants![name].default == null,
      })),
      series: out,
      options: names.filter((n) => !inSeries.has(n)).map((name) => ({ name, default: e.options![name].default === true })),
      signage: !!e.signage,
      signMax: SIGN_MAX,
      exclusiveWith: (e.exclusiveWith ?? []).flatMap((o) => {
        const x = this.byId.get(o);
        return x ? [{ id: x.id, name: x.name, enabled: this.state.get(x.id)!.enabled }] : [];
      }),
      choices: clone(s.choices),
      canTeleport: this.canTeleport,
      mlo: this.mlo && id === 'executive.office.arcadius',
      pictures: this.pictures[id] ?? null,
    };
    return { ok: true, interior: detail };
  }

  private refuse(reason: string, detail?: string | number) {
    return { ok: false, reason, detail };
  }

  private check(e: Entry, p: Patch): string | null {
    if (!p || typeof p !== 'object') return 'patch must be a table';
    if (p.style !== undefined && !e.styles?.values.includes(String(p.style))) return `unknown style (${e.styles?.values.join(', ')})`;
    if (p.tint !== undefined && (!e.tint || Number(p.tint) < (e.tint.min ?? 0) || Number(p.tint) > e.tint.max)) return 'tint out of range';
    if (p.sign !== undefined && (typeof p.sign !== 'string' || [...p.sign].length > SIGN_MAX || /[\u0000-\u001f~<>]/.test(p.sign)))
      return `sign must be a text of at most ${SIGN_MAX} characters, without line break, ~, < or >`;
    for (const k of Object.keys(p.options ?? {})) if (!e.options?.[k]) return `unknown option ${k}`;
    return null;
  }

  private keep(items: { id: string; before: State }[]) {
    const changed = items
      .map((i) => ({ ...i, after: clone(this.state.get(i.id)!) }))
      .filter((i) => !same(i.before, i.after));
    if (changed.length) this.undoItems = { at: Date.now(), items: changed };
    return changed.length > 0;
  }

  private snap(id: string) {
    return clone(this.state.get(id)!);
  }

  apply(id: string, patch: Patch) {
    if (!this.hit()) return this.refuse('too_fast');
    const e = this.byId.get(id);
    if (!e) return this.refuse('unknown_interior');
    const u = this.usable(e);
    if (!u.ok) return this.refuse(u.reason!, u.build ?? undefined);
    const bad = this.check(e, patch);
    if (bad) return this.refuse('invalid_choice', bad);
    const items = [{ id, before: this.snap(id) }];
    this.change(id, patch);
    const undo = this.keep(items);
    return { ok: true, choices: clone(this.state.get(id)!.choices), summary: this.summary(e), undo };
  }

  enable(id: string, on: boolean) {
    if (!this.hit()) return this.refuse('too_fast');
    const e = this.byId.get(id);
    if (!e) return this.refuse('unknown_interior');
    if (FIXED.has(id)) return this.refuse('not_switchable');
    const ids = [id, ...(on ? (e.exclusiveWith ?? []) : [])].filter((x) => this.byId.has(x));
    const items = ids.map((x) => ({ id: x, before: this.snap(x) }));
    this.state.get(id)!.enabled = on;
    const turnedOff: { id: string; summary: InteriorSummary }[] = [];
    if (on)
      for (const o of e.exclusiveWith ?? []) {
        const s = this.state.get(o);
        if (s?.enabled) {
          s.enabled = false;
          turnedOff.push({ id: o, summary: this.summary(this.byId.get(o)!) });
        }
      }
    const undo = this.keep(items);
    return { ok: true, summary: this.summary(e), turnedOff, undo };
  }

  reset(id: string) {
    if (!this.hit()) return this.refuse('too_fast');
    const e = this.byId.get(id);
    if (!e) return this.refuse('unknown_interior');
    const items = [{ id, before: this.snap(id) }];
    this.state.set(id, { enabled: e.default, choices: defaults(e) });
    const undo = this.keep(items);
    return { ok: true, choices: clone(this.state.get(id)!.choices), summary: this.summary(e), undo };
  }

  resetAll() {
    if (!this.hit()) return this.refuse('too_fast');
    const list = this.entries.filter((e) => this.modified(e));
    const items = list.map((e) => ({ id: e.id, before: this.snap(e.id) }));
    for (const e of list) this.state.set(e.id, { enabled: e.default, choices: defaults(e) });
    const undo = this.keep(items);
    return { ok: true, interiors: list.map((e) => this.summary(e)), undo };
  }

  undo() {
    const u = this.undoItems;
    this.undoItems = null;
    if (!u || Date.now() - u.at > 8000) return this.refuse('undo_expired');
    for (const i of u.items) if (!same(this.state.get(i.id), i.after)) return this.refuse('undo_changed');
    const items: ChangedItem[] = u.items.map((i) => {
      this.state.set(i.id, clone(i.before));
      return { id: i.id, summary: this.summary(this.byId.get(i.id)!), choices: clone(i.before.choices) };
    });
    return { ok: true, items };
  }

  /**
   * Code of a place (callback snippet). A short model of client/snippet.lua for the browser only: same three formats,
   * only what differs from the factory values; the real text is written by the Lua client.
   */
  snippet(id: string, format: string, choices: Choices, enabled?: boolean) {
    const e = this.byId.get(id);
    if (!e || !['config', 'script', 'natives'].includes(format) || !choices || typeof choices !== 'object') return { ok: false, reason: 'error' };
    const d = defaults(e);
    const q = (v: string) => `'${v.replace(/[\\']/g, '\\$&')}'`;
    const fields: string[] = [];
    if (choices.style && choices.style !== d.style) fields.push(`style = ${q(choices.style)}`);
    if (typeof choices.tint === 'number' && choices.tint !== d.tint) fields.push(`tint = ${choices.tint}`);
    const sub = (name: string, cur: Record<string, unknown> | undefined, def: Record<string, unknown> | undefined) => {
      const parts = keys(cur).filter((k) => cur![k] !== def?.[k]).map((k) => `${k} = ${typeof cur![k] === 'string' ? q(cur![k] as string) : String(cur![k])}`);
      if (parts.length) fields.push(`${name} = { ${parts.join(', ')} }`);
    };
    sub('tints', choices.tints, d.tints);
    sub('variants', choices.variants, d.variants);
    sub('options', choices.options, d.options);
    if (choices.sign) fields.push(`sign = ${q(choices.sign)}`);
    const isOn = enabled ?? this.state.get(id)!.enabled;
    const enabledDiff = isOn !== e.default;
    if (!fields.length && !enabledDiff) return { ok: true, text: '-- factory settings: nothing to add', empty: true };
    const table = (indent: string) => {
      const one = `{ ${fields.join(', ')} }`;
      return one.length + indent.length <= 100 ? one : `{\n${fields.map((f) => `${indent}    ${f},`).join('\n')}\n${indent}}`;
    };
    // Snippet.title: English name of the menu, "A (B)" written "A, B", then the build (never two pairs of parentheses)
    const english = ((en as Record<string, string>)[`interior.${id}`] || e.name).replace(/[\u0000-\u001f]/g, ' ').replace(/^(.*?) \((.+)\)$/, '$1, $2');
    const title = e.minBuild > 1 ? `${english} (game build ${e.minBuild}+)` : english;
    const head = `-- ${title}`;
    let text = '';
    if (format === 'config') text = `${head}\n[${q(id)}] = ${table('')},`;
    else if (format === 'script') {
      text = `${head}: same decor for every player, kept after a restart (server script)\n`;
      if (fields.length) text += `exports['disdev-ipl']:SetStyle(${q(id)}, ${table('')})\n`;
      if (enabledDiff) text += `exports['disdev-ipl']:SetEnabled(${q(id)}, ${isOn})\n`;
      if (fields.length) text += `-- One player only (not saved, cleared when the player leaves):\n-- exports['disdev-ipl']:SetPlayerView(source, ${q(id)}, ${table('')})`;
    } else {
      const style = choices.style ?? d.style;
      const byStyle = e.ipls?.byStyle ?? {};
      const lines = [`${head}: client code without disdev-ipl`, '-- Stop any other IPL loader first.', 'CreateThread(function()'];
      const others = Object.entries(byStyle).flatMap(([s2, list]) => (s2 !== style ? list : []));
      if (others.length) lines.push('    -- other styles and states of this place');
      for (const ipl of others) lines.push(`    RemoveIpl(${q(ipl)})`);
      for (const ipl of [...(e.ipls?.base ?? []), ...(style ? (byStyle[style] ?? []) : [])]) lines.push(`    RequestIpl(${q(ipl)})`);
      const [x, y, z] = e.coords ?? [0, 0, 0];
      lines.push(`    local interior = GetInteriorAtCoords(${x.toFixed(3)}, ${y.toFixed(3)}, ${z.toFixed(3)})`, '    if interior == 0 then', '        return', '    end', '    PinInteriorInMemory(interior)');
      const opts = { ...d.options, ...choices.options };
      for (const k of keys(opts)) if (opts[k]) for (const set of e.options?.[k]?.sets ?? []) lines.push(`    ActivateInteriorEntitySet(interior, ${q(set)})`);
      lines.push('    RefreshInterior(interior)', 'end)');
      if (choices.sign) lines.splice(2, 0, '-- Not included: the sign text (needs disdev-ipl or your own render target).');
      text = lines.join('\n');
    }
    return { ok: true, text, empty: false };
  }

  /** A change made by another admin: the message `changed` the page receives. */
  /** rows that depend on `id`: same IPL, or come with it (Catalogue.related) */
  related(id: string) {
    const mine = new Set(iplsOf(this.byId.get(id)!));
    return this.entries
      .filter((o) => o.id !== id && (o.partOf === id || iplsOf(o).some((n) => mine.has(n))))
      .map((o) => ({ id: o.id, summary: this.summary(o) }));
  }

  otherAdmin(id: string, patch: Patch) {
    const e = this.byId.get(id);
    if (!e) return null;
    this.change(id, patch);
    return { by: 'Admin_2', items: [{ id, summary: this.summary(e), choices: clone(this.state.get(id)!.choices) }] };
  }
}

export function buildSnapshot(opt: MockOptions): { server: MockServer; snapshot: OpenMessage } {
  const server = new MockServer(opt);
  const strings: Record<string, string> = { ...(en as Record<string, string>), ...(opt.lang === 'fr' ? (fr as Record<string, string>) : {}) };
  // ?long=1: the translated names win over the catalogue names, so the long texts go into the texts too
  if (opt.long) {
    for (const k of Object.keys(strings)) if (k.startsWith('interior.')) strings[k] += LONG;
    for (const e of server.entries) {
      for (const v of e.styles?.values ?? []) {
        const key = `value.${e.id}.${v}`;
        strings[key] = (strings[key] || strings[`value.${v}`] || v) + LONG;
      }
    }
  }
  return {
    server,
    snapshot: {
      lang: opt.lang,
      strings,
      build: { number: BUILD, label: 'Legacy' },
      persist: opt.persist,
      canTeleport: opt.teleport,
      families: server.families(),
      interiors: server.entries.map((e) => server.summary(e)),
    },
  };
}
