/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
// NUI contract of the menu (docs/NUI.md): messages sent by client/menu*.lua and answers of the NUI callbacks.
// The NUI decides nothing: it shows the state the server sends and asks for changes; the server checks everything.
// Lua writes an empty table as [] in JSON: every map below may arrive as [] (read through asMap).

/** One line of the catalogue (snapshot of open, replies, changed). */
export interface InteriorSummary {
  id: string;
  /** English name of the catalogue (fallback when the texts have no interior.<id>) */
  name: string;
  family: string;
  dlc: string;
  available: boolean;
  /** why it cannot be used: needs_build, enhanced_only, disabled */
  reason?: string | null;
  /** game build the interior needs (reason = needs_build) */
  needBuild?: number | null;
  enabled: boolean;
  /** changed by the menu, the console or the API (stronger than config.lua) */
  modified: boolean;
  style?: string | null;
  /** places still on that keep an IPL of this one loaded; absent when it shares none */
  keptBy?: PlaceRef[];
  /** main game picture "dict/texture" (added by the client), or absent */
  picture?: string | null;
}

/** Another place named in a sentence. */
export interface PlaceRef {
  id: string;
  name: string;
}

export interface FamilyInfo {
  id: string;
  count: number;
  /** number of interiors of the family usable on this build (0 = listed at the bottom, greyed) */
  usable: number;
}

export interface OpenMessage {
  build: { number: number; label: string };
  persist: boolean;
  canTeleport: boolean;
  families: FamilyInfo[];
  interiors: InteriorSummary[];
  /** game language picked by the Lua (en, fr...) */
  lang: string;
  /** texts of locales/en.json with locales/<lang>.json over them */
  strings: Record<string, string>;
  /** server state revision of this snapshot (docs/NUI.md 2.3) */
  revision?: number;
  /** places of the catalogue at the player's position when the menu opened, first = shown (docs/NUI.md 7.2) */
  here?: { ids: string[] | Record<string, never> };
  /** label of the panel key ("F3"), "" when the player has no key bound */
  key?: string;
}

/** Mode of the page (docs/NUI.md 7.1): catalogue + detail, or the small panel of the place where the player stands. */
export type MenuMode = 'menu' | 'panel';

/** `here`: places at the player's position (panel mode only, sent when the list changes). */
export interface HereMessage {
  ids: string[] | Record<string, never>;
  /** right after a teleport: the target is kept a few seconds */
  pinned?: boolean;
}
/** `focus`: cursor mode (true) or look mode (false). */
export interface FocusMessage {
  cursor: boolean;
  key?: string;
}
/** `teleportFailed`: no floor found at a place without entry point; the player stayed where he was. */
export interface TeleportFailedMessage {
  id: string;
  text: string;
}
/** `hud`: the game pause menu is open (hide the panel). */
export interface HudMessage {
  hidden: boolean;
}

/** Formats of the code section (docs/NUI.md 7.3 `snippet`). */
export type CodeFormat = 'config' | 'script' | 'natives';

/** Effective choices of an interior (server state). */
export interface Choices {
  style?: string | null;
  tint?: number | null;
  tints?: Record<string, number>;
  /** false = none */
  variants?: Record<string, string | false>;
  options?: Record<string, boolean>;
  sign?: string | null;
}

/** A change asked by the menu: only the given fields change. */
export type Patch = Partial<Choices>;

export interface TintGroup {
  name: string;
  min?: number;
  max: number;
  default: number;
}

export interface VariantGroup {
  name: string;
  default: string | false;
  values: string[];
  /** « none » is a valid value of the group */
  allowNone: boolean;
  /** styles where the group exists (absent = every style) */
  styles?: string[];
}

export interface OptionSeries {
  /** common name of the numbered options (cash) */
  name: string;
  /** option names in number order (cash_01 ... cash_24) */
  items: string[];
  /** styles where the series exists (absent = every style) */
  styles?: string[];
}

export interface Pictures {
  main?: string;
  styles?: Record<string, string>;
  tints?: Record<string, string>;
  options?: Record<string, string>;
  variants?: Record<string, Record<string, string>>;
  /** more pictures of the place, in order (main picture and duplicates already left out); [] when none */
  gallery?: string[];
  /** more pictures shown only while one style is chosen: style value -> list ([] when none) */
  styleGallery?: Record<string, string[]> | never[];
}

/** Full description of one interior (getInterior). Never the IPL or entity set names. */
export interface InteriorDetail extends InteriorSummary {
  /** active out of the box */
  default: boolean;
  /** false = switching it off would change nothing: no switch */
  switchable: boolean;
  /** the room itself stays on the map once switched off */
  roomStays: boolean;
  /** place it comes with (a room of the island), without a switch of its own */
  partOf?: PlaceRef | null;
  styles?: { default: string; values: string[] } | null;
  tint?: { min?: number; max: number; default: number } | null;
  tints: TintGroup[];
  variants: VariantGroup[];
  series: OptionSeries[];
  /** options outside the series */
  options: { name: string; default: boolean; styles?: string[] }[];
  signage: boolean;
  signMax?: number;
  exclusiveWith: { id: string; name: string; enabled: boolean }[];
  choices: Choices;
  canTeleport?: boolean;
  /** added by the client */
  pictures?: Pictures | null;
  /** a custom MLO is loaded at this place (seen by this client): the interior is left alone */
  mlo?: boolean;
}

/** State of one interior after a change. */
export interface ChangedItem {
  id: string;
  summary: InteriorSummary;
  choices?: Choices;
}

export interface ChangedMessage {
  /** FiveM name of the admin who made the change (absent = console or a resource) */
  by?: string | null;
  items: ChangedItem[];
  /** server state revision (docs/NUI.md 2.3): ignored when lower than or equal to the highest applied */
  revision?: number;
}

export interface CloseMessage {
  reason?: string;
}

export interface Reply {
  ok: boolean;
  /** server state revision after the call (docs/NUI.md 2.3; absent on picture / close) */
  revision?: number;
  /** invalid_choice, too_fast, no_access, no_debug, timeout, undo_expired, undo_changed... */
  reason?: string;
  detail?: string | number | null;
}
export interface GetInteriorReply extends Reply {
  interior?: InteriorDetail;
}
export interface ApplyReply extends Reply {
  choices?: Choices;
  summary?: InteriorSummary;
  /** the server keeps the way back for a few seconds (callback undo) */
  undo?: boolean;
}
export interface SetEnabledReply extends Reply {
  summary?: InteriorSummary;
  turnedOff?: { id: string; summary: InteriorSummary }[];
  undo?: boolean;
}
export interface ResetAllReply extends Reply {
  interiors?: InteriorSummary[];
  undo?: boolean;
}
export interface UndoReply extends Reply {
  items?: ChangedItem[];
}
export interface SetModeReply extends Reply {
  here?: { ids: string[] | Record<string, never> };
}
export interface SnippetReply extends Reply {
  text?: string;
  /** the place is at factory settings: nothing to copy */
  empty?: boolean;
}
export interface PictureReply {
  ok: boolean;
  url?: string;
}

/** A Lua table that may arrive as [] when empty. */
export function asMap<V>(value: Record<string, V> | unknown[] | null | undefined): Record<string, V> {
  return value && !Array.isArray(value) && typeof value === 'object' ? value : {};
}
export function asList<V>(value: V[] | Record<string, never> | null | undefined): V[] {
  return Array.isArray(value) ? value : [];
}
