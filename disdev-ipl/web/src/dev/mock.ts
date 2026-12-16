/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
// Browser mock of the Lua side (npm run dev only, never in the build). It reads the REAL catalogue (data/*.json),
// data/previews.json and locales/*.json of the resource and answers like server/menu.lua (docs/NUI.md): same
// summaries, same detail, same refusals, same undo. No text is written here: every sentence comes from locales.
// URL options: ?lang=en  ?persist=0  ?teleport=1  ?modified=1  ?nopic=1  ?long=1  ?slow=600  ?mlo=1  ?broken=1  ?build=2802  ?other=1
// ?here=<id>[,<id>]  (places at the player's position)  ?nokey=1 (no panel key bound)  ?leave=1 (the player walks
// out 1.5 s after the panel opens)  ?copyfail=1 (copy refused, see lib/code.ts)  F3 in look mode = the game key
import type { Choices, InteriorDetail, InteriorSummary, OpenMessage, Patch } from '../types';
import { buildSnapshot, MockServer } from './mockServer';

const q = new URLSearchParams(window.location.search);
let server: MockServer | null = null;
let cursor = true;
/** state revision, like State.revision of the server (docs/NUI.md 2.3) */
let revision = 1;
/** mode of the Lua side and places at the player's position */
let luaMode: 'menu' | 'panel' = 'menu';
let hereIds: string[] = (q.get('here') ?? '').split(',').filter(Boolean);
const KEY = q.get('nokey') === '1' ? '' : 'F3';
const post = (action: string, data: unknown) => window.postMessage({ action, data }, '*');
const MUTATING = new Set(['apply', 'setEnabled', 'reset', 'resetAll', 'undo']);

const wait = (ms: number) => new Promise((r) => window.setTimeout(r, ms));

/** Picture of the mock: a generated gradient that names the texture (no file of the game in the browser). */
const pictureCache = new Map<string, string>();
function fakePicture(ref: string): string {
  let url = pictureCache.get(ref);
  if (url) return url;
  let h = 0;
  for (const c of ref) h = (h * 31 + c.charCodeAt(0)) >>> 0;
  const canvas = document.createElement('canvas');
  canvas.width = 640;
  canvas.height = 360;
  const g = canvas.getContext('2d')!;
  const a = h % 360;
  const grad = g.createLinearGradient(0, 0, 640, 360);
  grad.addColorStop(0, `hsl(${a}, 35%, 34%)`);
  grad.addColorStop(1, `hsl(${(a + 50) % 360}, 30%, 16%)`);
  g.fillStyle = grad;
  g.fillRect(0, 0, 640, 360);
  // a few soft shapes so the picture reads as a "room"
  g.fillStyle = 'rgba(255,255,255,0.06)';
  g.fillRect(0, 250, 640, 110);
  g.fillRect(60 + (h % 200), 70, 180, 160);
  g.fillStyle = 'rgba(0,0,0,0.25)';
  g.fillRect(380 - (h % 120), 120, 220, 130);
  g.fillStyle = 'rgba(255,255,255,0.55)';
  g.font = '600 20px Inter, sans-serif';
  g.fillText(ref, 24, 340);
  url = canvas.toDataURL('image/png');
  pictureCache.set(ref, url);
  return url;
}

export function startMock(): void {
  const snapshotData = buildSnapshot({
    lang: q.get('lang') ?? 'fr',
    persist: q.get('persist') !== '0',
    teleport: q.get('teleport') === '1',
    modified: q.get('modified') === '1',
    long: q.get('long') === '1',
    noPictures: q.get('nopic') === '1',
    broken: q.get('broken') === '1',
    mlo: q.get('mlo') === '1',
    build: q.get('build') ? Number(q.get('build')) : undefined,
  });
  server = snapshotData.server;
  window.setTimeout(() => post('open', { ...snapshotData.snapshot, revision, here: { ids: hereIds }, key: KEY } satisfies OpenMessage), 50);
  // look mode: the key of the game command gives the mouse back to the panel
  window.addEventListener('keydown', (e) => {
    if (e.key === 'F3' && KEY && luaMode === 'panel' && !cursor) {
      cursor = true;
      post('focus', { cursor: true, key: KEY });
    }
  });
  // another admin changes something (?other=1): the open fiche shows the toast « Modifié par »
  if (q.get('other') === '1') {
    window.setTimeout(() => {
      const msg = server!.otherAdmin('executive.office.arcadius', { style: 'ice' });
      if (msg) window.postMessage({ action: 'changed', data: { ...msg, revision: ++revision } }, '*');
    }, 2500);
  }
}

export async function callMock<T>(name: string, payload: unknown): Promise<T> {
  const reply = (await answer(name, payload)) as { ok?: boolean; revision?: number };
  if (name === 'picture' || name === 'close' || !reply || typeof reply !== 'object') return reply as T;
  if (MUTATING.has(name) && reply.ok) revision += 1;
  return { ...reply, revision } as T;
}

async function answer<T>(name: string, payload: unknown): Promise<T> {
  const body = (payload ?? {}) as Record<string, unknown>;
  const slow = Number(q.get('slow') ?? 0);
  if (name === 'picture') {
    await wait(120);
    const ref = String(body.ref ?? '');
    return (server?.hasPicture(ref) ? { ok: true, url: fakePicture(ref) } : { ok: false }) as T;
  }
  if (slow) await wait(slow);
  else await wait(40);
  if (!server) return { ok: false, reason: 'not_open' } as T;
  const id = String(body.id ?? '');
  switch (name) {
    case 'close':
      return { ok: true } as T;
    case 'getInterior':
      // ?slowpanel=1: a place asked by the panel takes 4 s (loading state of the panel)
      if (q.get('slowpanel') === '1' && luaMode === 'panel') await wait(4000);
      return server.get(id) as T;
    case 'apply':
      return server.apply(id, body.patch as Patch) as T;
    case 'setEnabled': {
      const reply = server.enable(id, body.on === true);
      const items = reply.ok ? server.related(id) : [];
      if (items.length) window.setTimeout(() => post('changed', { items, revision: ++revision }), 150);
      return reply as T;
    }
    case 'reset':
      return server.reset(id) as T;
    case 'resetAll':
      return server.resetAll() as T;
    case 'undo':
      return server.undo() as T;
    case 'teleport':
      if (!server.canTeleport) return { ok: false, reason: 'no_debug' } as T;
      // the screen fades out, the player arrives: the Lua side switches to the panel and sends the place
      window.setTimeout(() => {
        luaMode = 'panel';
        cursor = true;
        hereIds = [id];
        post('here', { ids: [id], pinned: true });
        leaveLater();
      }, 900);
      return { ok: true } as T;
    case 'setMode':
      if (body.mode === 'panel') {
        // ?gone=1: the player has just walked out when « Modifier sur place » is clicked
        if (q.get('gone') === '1' || (body.id !== undefined && !hereIds.includes(String(body.id)))) return { ok: false, reason: 'not_here' } as T;
        luaMode = 'panel';
        cursor = true;
        leaveLater();
        return { ok: true, here: { ids: hereIds } } as T;
      }
      if (body.mode === 'menu') {
        luaMode = 'menu';
        cursor = true;
        return { ok: true, here: { ids: hereIds } } as T;
      }
      return { ok: false, reason: 'error' } as T;
    case 'look':
      if (luaMode !== 'panel' || typeof body.on !== 'boolean') return { ok: false, reason: 'error' } as T;
      cursor = !body.on;
      window.setTimeout(() => post('focus', { cursor, key: KEY }), 10);
      return { ok: true } as T;
    case 'typing':
      return (typeof body.on === 'boolean' ? { ok: true } : { ok: false, reason: 'error' }) as T;
    case 'snippet':
      return server.snippet(id, String(body.format ?? ''), body.choices as Choices, typeof body.enabled === 'boolean' ? body.enabled : undefined) as T;
    default:
      return { ok: false, reason: 'error' } as T;
  }
}

/** ?leave=1: the player walks out of the place 1.5 s after the panel opens (two equal reads, then the empty state). */
function leaveLater(): void {
  if (q.get('leave') !== '1') return;
  window.setTimeout(() => {
    if (luaMode !== 'panel') return;
    hereIds = [];
    post('here', { ids: [] });
  }, 1500);
}

export type { Choices, InteriorDetail, InteriorSummary };
