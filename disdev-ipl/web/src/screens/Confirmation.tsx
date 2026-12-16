/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { ConfirmModal } from '../ui';
import { useT } from '../lib/locale';

/** What the menu asks before doing it. */
export type Confirm =
  | { kind: 'reset'; id: string; name: string }
  | { kind: 'resetAll'; count: number }
  | { kind: 'exclusive'; id: string; name: string; others: string };

/** Short title of a confirmation (empty when the texts do not have it: the sentence becomes the title). */
function confirmTitle(t: ReturnType<typeof useT>, c: Confirm): string {
  return c.kind === 'reset' ? t.opt('reset_title') : c.kind === 'resetAll' ? t.opt('reset_all_title') : t.opt('exclusive_title');
}

/** The sentence of a confirmation: what will happen. */
function confirmText(t: ReturnType<typeof useT>, c: Confirm): string {
  if (c.kind === 'reset') return t('reset_confirm', c.name);
  if (c.kind === 'resetAll') return (c.count === 1 && t.opt('reset_all_confirm_one')) || t('reset_all_confirm', c.count);
  return t('exclusive_confirm', c.name, c.others);
}

export function Confirmation({ confirm, onConfirm, onCancel }: { confirm: Confirm; onConfirm: () => void; onCancel: () => void }) {
  const t = useT();
  const title = confirmTitle(t, confirm);
  const text = confirmText(t, confirm);
  return (
    <ConfirmModal
      title={title || text}
      body={title ? text : undefined}
      confirmLabel={confirm.kind === 'reset' ? t('reset') : confirm.kind === 'resetAll' ? t('reset_all') : t('confirm_enable')}
      cancelLabel={t('cancel')}
      danger={confirm.kind !== 'exclusive'}
      onConfirm={onConfirm}
      onCancel={onCancel}
    />
  );
}
