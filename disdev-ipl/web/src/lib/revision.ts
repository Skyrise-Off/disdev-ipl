/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */

/**
 * Order of the changes (docs/NUI.md 2.3). The server numbers its state (`revision`, +1 at each change). The page keeps
 * the highest revision it applied: `open` sets it, answers raise it, and a `changed` whose revision is lower than or
 * equal to it is old news (a big `changed` is latent and may arrive after a newer answer). No revision = applied.
 */
export interface RevisionLog {
  /** highest revision applied (null = none known yet) */
  last: number | null;
}

const isRevision = (v: unknown): v is number => typeof v === 'number' && Number.isFinite(v);

export function newRevisionLog(base?: unknown): RevisionLog {
  return { last: isRevision(base) ? base : null };
}

/** An answer was applied: raise the kept revision. */
export function raiseRevision(log: RevisionLog, revision: unknown): void {
  if (isRevision(revision) && (log.last === null || revision > log.last)) log.last = revision;
}

/** True when a `changed` must be applied (newer than the kept revision, or without revision); records it. */
export function acceptChanged(log: RevisionLog, revision: unknown): boolean {
  if (!isRevision(revision)) return true;
  if (log.last !== null && revision <= log.last) return false;
  log.last = revision;
  return true;
}
