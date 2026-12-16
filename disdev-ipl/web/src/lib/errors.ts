/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import type { Translator } from './locale';
import type { Reply } from '../types';

// Text of every refusal: a refusal is never silent. Literal keys only (texts check).
const KEYS: Record<string, string> = {
  invalid_choice: 'err_invalid',
  too_fast: 'err_too_fast',
  no_access: 'err_no_access',
  no_debug: 'err_no_debug',
  timeout: 'err_timeout',
  undo_expired: 'err_undo_expired',
  undo_changed: 'err_undo_changed',
  not_here: 'err_not_here',
  not_switchable: 'err_not_switchable',
  needs_build: 'reason_needs_build',
  enhanced_only: 'reason_enhanced_only',
  disabled: 'reason_disabled',
};

/** Sentence of a refused answer (no answer at all = timeout). */
export function failText(t: Translator, reply: Reply | undefined): string {
  const reason = reply?.reason ?? 'timeout';
  const key = KEYS[reason] ?? 'err_generic';
  const detail = reply?.detail;
  return t(key, detail === undefined || detail === null ? '' : String(detail));
}
