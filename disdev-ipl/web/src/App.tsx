/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { LocaleContext, makeTranslator } from './lib/locale';
import { fetchNui, useNuiEvent } from './lib/nui';
import { clearPictures } from './lib/pictures';
import { useReadyMarker } from './lib/ready';
import { acceptChanged, newRevisionLog, raiseRevision } from './lib/revision';
import { Menu } from './screens/Menu';
import type { ChangedMessage, ChangedItem, OpenMessage } from './types';

/** Root: listens to the Lua messages (open / changed / close). Hidden = nothing mounted, nothing running. */
export default function App() {
  const [snapshot, setSnapshot] = useState<OpenMessage | null>(null);
  const [changed, setChanged] = useState<{ seq: number; items: ChangedItem[]; by?: string | null } | null>(null);
  const [opening, setOpening] = useState(0);
  const seq = useRef(0);
  const revisions = useRef(newRevisionLog());
  const modalClose = useRef<(() => void) | null>(null);
  const t = useMemo(() => makeTranslator(snapshot?.strings ?? {}), [snapshot]);
  useReadyMarker(snapshot !== null);

  useNuiEvent<OpenMessage>('open', (data) => {
    clearPictures();
    setChanged(null);
    revisions.current = newRevisionLog(data.revision);
    document.documentElement.lang = data.lang || 'en';
    setOpening((n) => n + 1); // a new opening mounts a fresh menu: nothing of the previous one survives
    setSnapshot(data);
  });
  useNuiEvent<ChangedMessage>('changed', (data) => {
    if (!Array.isArray(data?.items)) return;
    // a latent (big) message may arrive after a newer answer: never put an older state back (docs/NUI.md 2.3)
    if (!acceptChanged(revisions.current, data.revision)) return;
    seq.current += 1;
    setChanged({ seq: seq.current, items: data.items, by: data.by });
  });
  useNuiEvent('close', () => {
    clearPictures();
    setSnapshot(null);
  });

  const close = useCallback(() => {
    clearPictures();
    setSnapshot(null);
    void fetchNui('close');
  }, []);
  const onRevision = useCallback((revision: unknown) => raiseRevision(revisions.current, revision), []);
  const onModal = useCallback((fn: (() => void) | null) => {
    modalClose.current = fn;
  }, []);

  // Escape closes the confirmation window when one is open, else the menu (and gives the focus back to the game)
  useEffect(() => {
    if (!snapshot) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key !== 'Escape') return;
      e.preventDefault();
      if (modalClose.current) modalClose.current();
      else close();
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [snapshot, close]);

  if (!snapshot) return null;
  return (
    <LocaleContext.Provider value={t}>
      <Menu key={opening} snapshot={snapshot} changed={changed} onRevision={onRevision} onClose={close} onModal={onModal} />
    </LocaleContext.Provider>
  );
}

