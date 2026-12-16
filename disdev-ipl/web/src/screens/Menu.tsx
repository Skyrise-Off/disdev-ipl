/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Banner, Icon, Spinner } from '../ui';
import { useT } from '../lib/locale';
import { fetchNui, useNuiEvent } from '../lib/nui';
import { failText } from '../lib/errors';
import { interiorName } from '../lib/labels';
import { withPatch } from '../lib/choices';
import { isPanelKey } from '../lib/keys';
import { useDraggable } from '../lib/position';
import { Confirmation, type Confirm } from './Confirmation';
import { MenuHeader } from './MenuHeader';
import { FamilyNav, InteriorList, useVisibleInteriors, type Filter } from './Catalogue';
import { Sheet } from './Sheet';
import { Panel, type PanelPlace } from './Panel';
import { Toast, type ToastData } from './Toast';
import {
  asList,
  type ApplyReply,
  type ChangedItem,
  type FocusMessage,
  type GetInteriorReply,
  type HereMessage,
  type HudMessage,
  type InteriorDetail,
  type InteriorSummary,
  type OpenMessage,
  type Patch,
  type Reply,
  type ResetAllReply,
  type SetEnabledReply,
  type SetModeReply,
  type TeleportFailedMessage,
  type UndoReply,
} from '../types';

/** menu = catalogue + detail; panel = small panel of the place; travel = « Y aller » sent, waiting for the new place */
type Mode = 'menu' | 'panel' | 'travel';

/** How long the row of the place is lit after a click on « Tu es ici » (ms). */
const FLASH_MS = 1400;

/** If the place never comes after a teleport (no `here`; the Lua side sends it within 10 s), the panel shows the target. */
const TRAVEL_MAX_MS = 12000;

const sameList = (a: string[], b: string[]) => a.length === b.length && a.every((v, i) => v === b[i]);

/**
 * The whole menu: catalogue, detail, the panel of the place where the player stands, toast, confirmations. Every
 * change is decided by the server. Details are kept by id, so the detail and the panel show the same state.
 */
export function Menu({
  snapshot,
  changed,
  onRevision,
  onClose,
  onModal,
}: {
  snapshot: OpenMessage;
  /** last `changed` message (another admin, the console or an API call) */
  changed: { seq: number; items: ChangedItem[]; by?: string | null } | null;
  /** an answer was applied: raises the revision kept by the page (docs/NUI.md 2.3) */
  onRevision: (revision: unknown) => void;
  onClose: () => void;
  onModal: (closeModal: (() => void) | null) => void;
}) {
  const t = useT();
  const [interiors, setInteriors] = useState<InteriorSummary[]>(snapshot.interiors);
  const [filter, setFilterState] = useState<Filter>({ kind: 'all' });
  const [query, setQueryState] = useState('');
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [details, setDetails] = useState<Record<string, InteriorDetail>>({});
  const [loads, setLoads] = useState(0);
  const [pending, setPending] = useState(0);
  const [slow, setSlow] = useState(false);
  const [signError, setSignError] = useState<{ id: string; text: string } | null>(null);
  const [toast, setToast] = useState<ToastData | null>(null);
  const [confirm, setConfirm] = useState<Confirm | null>(null);
  // mode, places at the player's position, mouse / look mode, game pause menu
  const [mode, setMode] = useState<Mode>('menu');
  const [here, setHere] = useState<string[]>(() => asList(snapshot.here?.ids));
  const [picked, setPicked] = useState<string | null>(null);
  const [cursor, setCursor] = useState(true);
  const [keyLabel, setKeyLabel] = useState(snapshot.key ?? '');
  const [hudHidden, setHudHidden] = useState(false);
  const [flashId, setFlashId] = useState<string | null>(null);

  const toastKey = useRef(0);
  const live = useRef(true);
  const searchRef = useRef<HTMLInputElement>(null);
  /** a detail opened from outside the list (chip, panel arrow) stays open until the filter or the search changes */
  const keepOutside = useRef<string | null>(null);
  const detailsRef = useRef(details);
  detailsRef.current = details;
  const modeRef = useRef(mode);
  modeRef.current = mode;
  const travelTimer = useRef(0);
  const flashTimer = useRef(0);

  useEffect(() => {
    live.current = true;
    return () => {
      live.current = false;
      window.clearTimeout(travelTimer.current);
      window.clearTimeout(flashTimer.current);
    };
  }, []);

  const byId = useMemo(() => new Map(interiors.map((it) => [it.id, it])), [interiors]);
  const visible = useVisibleInteriors(interiors, filter, query);
  const enabledCount = interiors.filter((it) => it.enabled).length;
  const drag = useDraggable<HTMLDivElement>('disdev-ipl:pos:menu', mode === 'menu');

  const say = useCallback((kind: ToastData['kind'], text: string, undo = false) => {
    toastKey.current += 1;
    setToast({ key: toastKey.current, kind, text, undo });
  }, []);
  const fail = useCallback((reply: Reply | undefined) => say('error', failText(t, reply)), [say, t]);

  /** Puts new summaries (and choices) of the server in the list and in every detail kept. */
  const merge = useCallback((items: { id: string; summary?: InteriorSummary; choices?: ChangedItem['choices'] }[]) => {
    if (!items.length) return;
    const map = new Map(items.map((i) => [i.id, i]));
    setInteriors((list) =>
      list.map((it) => {
        const s = map.get(it.id)?.summary;
        return s ? { ...it, ...s, picture: s.picture ?? it.picture } : it;
      }),
    );
    setDetails((ds) => {
      let next = ds;
      for (const [id, item] of map) {
        const d = ds[id];
        if (!d) continue;
        if (next === ds) next = { ...ds };
        next[id] = { ...d, ...(item.summary ?? {}), picture: d.picture, choices: item.choices ?? d.choices };
      }
      return next;
    });
  }, []);

  // pending request shown after 150 ms (never a frozen screen)
  useEffect(() => {
    if (!pending && !loads) {
      setSlow(false);
      return;
    }
    const id = window.setTimeout(() => setSlow(true), 150);
    return () => window.clearTimeout(id);
  }, [pending, loads]);

  /** Runs one request: counts it as pending, ignores the answer once the menu is closed. */
  const run = useCallback(
    async <R extends Reply>(name: string, payload: unknown): Promise<R | undefined> => {
      setPending((n) => n + 1);
      try {
        const reply = await fetchNui<R>(name, payload);
        if (live.current) onRevision(reply?.revision);
        return live.current ? (reply ?? ({ ok: false, reason: 'timeout' } as R)) : undefined;
      } finally {
        if (live.current) setPending((n) => n - 1);
      }
    },
    [onRevision],
  );

  /** Asks the detail of an interior (kept by id). quiet = no toast on failure (refresh after a refusal). */
  const load = useCallback(
    async (id: string, quiet = false) => {
      setLoads((n) => n + 1);
      try {
        const reply = await fetchNui<GetInteriorReply>('getInterior', { id });
        if (!live.current) return;
        onRevision(reply?.revision);
        if (reply?.ok && reply.interior) {
          const it = reply.interior;
          setDetails((ds) => ({ ...ds, [id]: it }));
          merge([{ id, summary: it }]);
        } else if (!quiet) fail(reply);
      } finally {
        if (live.current) setLoads((n) => n - 1);
      }
    },
    [fail, merge, onRevision],
  );

  const select = useCallback(
    (id: string, outside = false) => {
      keepOutside.current = outside ? id : null;
      setSelectedId(id);
      void load(id);
    },
    [load],
  );
  const setFilter = useCallback((f: Filter) => {
    keepOutside.current = null;
    setFilterState(f);
  }, []);
  const setQuery = useCallback((q: string) => {
    keepOutside.current = null;
    setQueryState(q);
  }, []);

  // the detail always shows an interior of the list: the first one at the opening, and again when the open one leaves
  // the list (filter, search); no result = empty detail. Opened from the chip or the panel: kept until they change.
  useEffect(() => {
    if (selectedId !== null && (keepOutside.current === selectedId || visible.some((it) => it.id === selectedId))) return;
    const first = visible[0];
    if (first) select(first.id);
    else if (selectedId !== null) setSelectedId(null);
  }, [visible, selectedId, select]);

  // changes made somewhere else
  useEffect(() => {
    if (!changed) return;
    merge(changed.items);
    // the place in view changed under the admin's eyes: say who did it
    const open = modeRef.current === 'panel' ? panelIdRef.current : selectedId;
    if (changed.by && open && changed.items.some((i) => i.id === open)) say('info', t('changed_by', changed.by));
  }, [changed]);

  const apply = useCallback(
    async (id: string, patch: Patch) => {
      const before = detailsRef.current[id]?.choices;
      if (!before) return;
      setDetails((ds) => (ds[id] ? { ...ds, [id]: { ...ds[id], choices: withPatch(ds[id].choices, patch) } } : ds));
      const reply = await run<ApplyReply>('apply', { id, patch });
      if (!reply) return;
      if (reply.ok) {
        if ('sign' in patch) setSignError((e) => (e?.id === id ? null : e));
        merge([{ id, summary: reply.summary, choices: reply.choices }]);
        if (reply.undo) say('ok', t('applied'), true);
      } else {
        setDetails((ds) => (ds[id] ? { ...ds, [id]: { ...ds[id], choices: before } } : ds));
        if ('sign' in patch && reply.reason === 'invalid_choice') setSignError({ id, text: failText(t, reply) });
        fail(reply);
        void load(id, true);
      }
    },
    [run, merge, say, t, fail, load],
  );

  const doEnable = useCallback(
    async (id: string, on: boolean) => {
      setDetails((ds) => (ds[id] ? { ...ds, [id]: { ...ds[id], enabled: on } } : ds));
      const reply = await run<SetEnabledReply>('setEnabled', { id, on });
      if (!reply) return;
      if (reply.ok) {
        merge([{ id, summary: reply.summary }, ...(reply.turnedOff ?? [])]);
        if (reply.undo) say('ok', t('applied'), true);
      } else {
        setDetails((ds) => (ds[id] ? { ...ds, [id]: { ...ds[id], enabled: !on } } : ds));
        fail(reply);
      }
    },
    [run, merge, say, t, fail],
  );

  const enable = useCallback(
    (id: string, on: boolean) => {
      const detail = detailsRef.current[id];
      if (!detail) return;
      if (on) {
        const others = detail.exclusiveWith.filter((e) => byId.get(e.id)?.enabled ?? e.enabled);
        if (others.length) {
          setConfirm({
            kind: 'exclusive',
            id,
            name: interiorName(t, detail),
            others: others.map((e) => interiorName(t, byId.get(e.id) ?? { id: e.id, name: e.name })).join(', '),
          });
          return;
        }
      }
      void doEnable(id, on);
    },
    [byId, t, doEnable],
  );

  const doReset = useCallback(
    async (id: string) => {
      const reply = await run<ApplyReply>('reset', { id });
      if (!reply) return;
      if (reply.ok) {
        setSignError((e) => (e?.id === id ? null : e));
        merge([{ id, summary: reply.summary, choices: reply.choices }]);
        if (reply.undo) say('ok', t('applied'), true);
      } else fail(reply);
    },
    [run, merge, say, t, fail],
  );

  const doResetAll = useCallback(async () => {
    const reply = await run<ResetAllReply>('resetAll', {});
    if (!reply) return;
    if (reply.ok) {
      const reset = reply.interiors ?? [];
      merge(reset.map((s) => ({ id: s.id, summary: s })));
      // the summaries carry no choices: details in view are asked again, the others are dropped (asked when shown)
      const inView = new Set([selectedId, panelIdRef.current]);
      setDetails((ds) => {
        const next = { ...ds };
        for (const s of reset) if (!inView.has(s.id)) delete next[s.id];
        return next;
      });
      for (const s of reset) if (inView.has(s.id)) void load(s.id, true);
      if (reply.undo) say('ok', t('applied'), true);
    } else fail(reply);
  }, [run, merge, selectedId, load, say, t, fail]);

  const undo = useCallback(async () => {
    const reply = await run<UndoReply>('undo', {});
    if (!reply) return;
    if (reply.ok) {
      merge(reply.items ?? []);
      say('ok', t('undone'));
    } else fail(reply);
  }, [run, merge, say, t, fail]);

  // ---------------------------------------------------------------- the panel of the place (docs/NUI.md 7)
  const places = useMemo<PanelPlace[]>(
    () => here.flatMap((id) => (byId.has(id) ? [{ id, name: interiorName(t, byId.get(id)!) }] : [])),
    [here, byId, t],
  );
  const panelId = picked && places.some((p) => p.id === picked) ? picked : (places[0]?.id ?? null);
  const panelIdRef = useRef(panelId);
  panelIdRef.current = panelId;

  /** New list of places at the player's position: a place picked by hand stays while the list does not change. */
  const hereRef = useRef(here);
  hereRef.current = here;
  const takeHere = useCallback((ids: string[], keep: string | null = null) => {
    if (!sameList(hereRef.current, ids)) {
      setHere(ids);
      setPicked(keep);
    } else if (keep) setPicked(keep);
  }, []);

  // the place shown by the panel: its detail asked when it changes
  useEffect(() => {
    if (mode === 'panel' && panelId) void load(panelId, true);
  }, [mode, panelId, load]);

  const showPanel = useCallback(() => {
    window.clearTimeout(travelTimer.current);
    setCursor(true);
    setHudHidden(false);
    setMode('panel');
  }, []);

  useNuiEvent<HereMessage>('here', (data) => {
    const ids = asList(data?.ids).filter((v): v is string => typeof v === 'string');
    if (modeRef.current === 'menu') return;
    takeHere(ids, data?.pinned && ids.length ? ids[0] : null);
    if (modeRef.current === 'travel') showPanel();
  });
  useNuiEvent<FocusMessage>('focus', (data) => {
    if (typeof data?.cursor === 'boolean') setCursor(data.cursor);
    if (typeof data?.key === 'string') setKeyLabel(data.key);
  });
  useNuiEvent<HudMessage>('hud', (data) => setHudHidden(data?.hidden === true));
  // « Y aller » found no floor (place without entry point): the big menu again, with the reason
  useNuiEvent<TeleportFailedMessage>('teleportFailed', (data) => {
    if (modeRef.current !== 'travel') return;
    window.clearTimeout(travelTimer.current);
    setMode('menu');
    setCursor(true);
    if (typeof data?.text === 'string') say('error', data.text);
  });

  /** « Modifier sur place »: the panel on this place (refused when the player has just left it). */
  const editHere = useCallback(
    async (id: string) => {
      const reply = await run<SetModeReply>('setMode', { mode: 'panel', id });
      if (!reply) return;
      if (reply.ok) {
        takeHere(asList(reply.here?.ids), id);
        setToast(null);
        showPanel();
      } else {
        if (reply.reason === 'not_here') setHere((ids) => ids.filter((x) => x !== id));
        fail(reply);
      }
    },
    [run, takeHere, showPanel, fail],
  );

  /** « Y aller »: the big menu goes at once; the panel comes with the new place (message `here`). */
  const teleport = useCallback(
    async (id: string) => {
      setMode('travel');
      setToast(null);
      const reply = await run<Reply>('teleport', { id });
      if (!reply) return;
      if (!reply.ok) {
        setMode('menu');
        fail(reply);
        return;
      }
      window.clearTimeout(travelTimer.current);
      travelTimer.current = window.setTimeout(() => {
        if (modeRef.current !== 'travel') return;
        takeHere([id], id);
        showPanel();
      }, TRAVEL_MAX_MS);
    },
    [run, fail, takeHere, showPanel],
  );

  /** Arrow above the panel: the big menu again, on the detail of the place shown (catalogue when there is none). */
  const backToMenu = useCallback(async () => {
    const id = panelIdRef.current;
    setMode('menu');
    setCursor(true);
    setToast(null);
    setHudHidden(false);
    if (id) select(id, true);
    const reply = await fetchNui<SetModeReply>('setMode', { mode: 'menu' });
    if (live.current && reply?.ok && reply.here) setHere(asList(reply.here.ids));
  }, [select]);

  const look = useCallback(async () => {
    const reply = await fetchNui<Reply>('look', { on: true });
    if (!live.current) return;
    if (reply?.ok) setCursor(false);
    else fail(reply);
  }, [fail]);

  // cursor mode: the panel key is read here too (a field may hold the keyboard); the Lua side switches once per press
  useEffect(() => {
    if (mode !== 'panel' || !cursor || confirm) return;
    const onKey = (e: KeyboardEvent) => {
      if (!isPanelKey(e, keyLabel)) return;
      e.preventDefault();
      void look();
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [mode, cursor, confirm, keyLabel, look]);

  const clearSearch = useCallback(() => {
    setQuery('');
    searchRef.current?.focus();
  }, [setQuery]);
  const closeConfirm = useCallback(() => setConfirm(null), []);
  const dismiss = useCallback(() => setToast(null), []);
  const onUndo = useCallback(() => void undo(), [undo]);
  useEffect(() => {
    onModal(confirm ? closeConfirm : null);
  }, [confirm, closeConfirm, onModal]);

  const onConfirm = () => {
    const c = confirm;
    setConfirm(null);
    if (!c) return;
    if (c.kind === 'reset') void doReset(c.id);
    else if (c.kind === 'resetAll') void doResetAll();
    else void doEnable(c.id, true);
  };

  const detail = selectedId ? details[selectedId] : undefined;
  const panelDetail = panelId ? details[panelId] : undefined;
  const busy = slow && pending > 0;
  const modifiedCount = interiors.filter((it) => it.modified).length;
  const askReset = useCallback((d: InteriorDetail | undefined) => d && setConfirm({ kind: 'reset', id: d.id, name: interiorName(t, d) }), [t]);
  // the actions of the detail read the open place from a ref: they do not change with it (the memoised detail is not
  // drawn again while the panel works, nor at each change of the list)
  const sheetOf = useRef({ selectedId, detail });
  sheetOf.current = { selectedId, detail };
  const sheetActions = useMemo(
    () => ({
      apply: (patch: Patch) => sheetOf.current.selectedId && void apply(sheetOf.current.selectedId, patch),
      enable: (on: boolean) => sheetOf.current.selectedId && enable(sheetOf.current.selectedId, on),
      reset: () => askReset(sheetOf.current.detail),
      teleport: () => sheetOf.current.selectedId && void teleport(sheetOf.current.selectedId),
      editHere: () => sheetOf.current.selectedId && void editHere(sheetOf.current.selectedId),
    }),
    [apply, enable, askReset, teleport, editHere],
  );
  const panelActions = useMemo(
    () => ({
      apply: (patch: Patch) => panelId && void apply(panelId, patch),
      enable: (on: boolean) => panelId && enable(panelId, on),
      reset: () => askReset(panelDetail),
    }),
    [apply, enable, askReset, panelDetail, panelId],
  );
  const chip = here.find((id) => byId.has(id));
  /** « Tu es ici »: the detail of the place, its row brought into view in the list and lit a moment. */
  const showHere = (id: string) => {
    if (!visible.some((it) => it.id === id)) {
      setFilterState({ kind: 'all' });
      setQueryState('');
    }
    select(id, true);
    setFlashId(id);
    window.clearTimeout(flashTimer.current);
    flashTimer.current = window.setTimeout(() => setFlashId(null), FLASH_MS);
  };

  return (
    <>
      <div className="ipl-overlay" hidden={mode !== 'menu'}>
        <div ref={drag.block} className="ipl-panel" role="dialog" aria-modal="true" aria-labelledby="ipl-title" data-placed={drag.moved ? '' : undefined}>
          <MenuHeader
            status={t('status_line', snapshot.build.number, snapshot.build.label, interiors.length, enabledCount)}
            place={chip ? byId.get(chip)! : null}
            onPlace={showHere}
            query={query}
            onQuery={setQuery}
            onClearSearch={clearSearch}
            searchRef={searchRef}
            handle={drag.handle}
            onMoveReset={drag.moved ? drag.reset : null}
            onClose={onClose}
          />

          {!snapshot.persist && (
            <div className="ipl-banner">
              <Banner tone="warning">{t('persist_off')}</Banner>
            </div>
          )}

          <div className="ipl-body">
            <FamilyNav
              families={snapshot.families}
              interiors={interiors}
              filter={filter}
              onFilter={setFilter}
              onResetAll={() => setConfirm({ kind: 'resetAll', count: modifiedCount })}
            />
            <div className="ipl-listcol">
              <InteriorList items={visible} selectedId={selectedId} flashId={flashId} query={query} filter={filter} onSelect={select} onClearSearch={clearSearch} />
            </div>
            <div className="ipl-sheetcol">
              {detail ? (
                <Sheet
                  detail={detail}
                  busy={mode === 'menu' && busy}
                  signError={signError?.id === detail.id ? signError.text : null}
                  here={here.includes(detail.id)}
                  actions={sheetActions}
                />
              ) : selectedId === null ? (
                <div className="ipl-sheet__empty" role="status">
                  <Icon name="buildings" />
                  <p>{t('sheet_empty')}</p>
                </div>
              ) : (
                <div className="ipl-sheet__loading">{slow && <Spinner />}</div>
              )}
              {mode === 'menu' && <Toast toast={toast} onUndo={onUndo} onDone={dismiss} />}
            </div>
          </div>
        </div>
      </div>

      {mode === 'panel' && (
        <Panel
          detail={panelDetail}
          places={places}
          shownId={panelId}
          cursor={cursor}
          keyLabel={keyLabel}
          hidden={hudHidden}
          busy={busy}
          loading={slow}
          signError={panelDetail && signError?.id === panelDetail.id ? signError.text : null}
          actions={panelActions}
          toast={toast}
          onPick={setPicked}
          onLook={() => void look()}
          onCatalogue={() => void backToMenu()}
          onClose={onClose}
          onUndo={onUndo}
          onDismiss={dismiss}
        />
      )}

      {confirm && (
        <Confirmation confirm={confirm} onConfirm={onConfirm} onCancel={closeConfirm} />
      )}
    </>
  );
}
