/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useEffect, useState } from 'react';
import { Icon } from '../ui';
import { useT } from '../lib/locale';

export interface ToastData {
  /** new number for each toast (restarts the timer) */
  key: number;
  kind: 'ok' | 'info' | 'error';
  text: string;
  /** offers « Annuler » (the server keeps the way back for a few seconds) */
  undo: boolean;
}

export const UNDO_MS = 6000;
const ERROR_MS = 5000;

/** One toast at a time, bottom centre of the panel; « Annuler » for 6 s after a change. */
export function Toast({ toast, onUndo, onDone }: { toast: ToastData | null; onUndo: () => void; onDone: () => void }) {
  const t = useT();
  const [busy, setBusy] = useState(false);
  useEffect(() => {
    if (!toast) return;
    setBusy(false);
    const id = window.setTimeout(onDone, toast.kind === 'error' ? ERROR_MS : UNDO_MS);
    return () => window.clearTimeout(id);
  }, [toast, onDone]);
  return (
    <div className="dd-toasts" aria-live="polite">
      {toast && (
        <div key={toast.key} className={`dd-toast${toast.kind === 'error' ? ' dd-toast--error' : toast.kind === 'info' ? ' dd-toast--info' : ''}${toast.undo ? ' dd-toast--undo' : ''}`} role={toast.kind === 'error' ? 'alert' : 'status'}>
          <Icon name={toast.kind === 'error' ? 'warning-circle' : toast.kind === 'info' ? 'info' : 'check'} />
          <span className="dd-toast__text">{toast.text}</span>
          {toast.undo && (
            <button
              type="button"
              className="dd-btn dd-btn--link"
              disabled={busy}
              onClick={() => {
                setBusy(true);
                onUndo();
              }}
            >
              {t('undo')}
            </button>
          )}
          {toast.undo && <span className="dd-toast__bar" style={{ animationDuration: `${UNDO_MS}ms` }} />}
        </div>
      )}
    </div>
  );
}
