/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useCallback, useEffect, useLayoutEffect, useMemo, useRef, useState, type RefObject } from 'react';
import { Banner, Button, Icon, IconButton, Spinner, Switch } from '../ui';
import { useT } from '../lib/locale';
import { familyName, interiorName, reasonText } from '../lib/labels';
import { hasActions, switchNote } from '../lib/switchNote';
import { SCREEN_MARGIN, useDraggable } from '../lib/position';
import type { Shown } from '../lib/pictureChoices';
import { Controls } from './Controls';
import type { PictureHooks } from './parts';
import { HOVER_MS, type SheetActions } from './Sheet';
import { CodeSection } from './Code';
import { PanelGallery } from './Gallery';
import { GamePicture } from './Picture';
import { ModifiedDot, StateChips, subtitle } from './Catalogue';
import { Toast, type ToastData } from './Toast';
import type { InteriorDetail } from '../types';

/** Gap between the panel and the larger thumbnail shown beside it (px). */
const PEEK_GAP = 12;

export interface PanelPlace {
  id: string;
  name: string;
}

/**
 * Small panel on the right (docs/NUI.md 7.1): the place where the player stands only, the same live controls as the
 * detail in a compact layout, the code, « Regarder autour ». No backdrop: the room stays in view. Movable by its title
 * bar; the « Catalogue » tab above it opens the big menu on this place.
 */
export function Panel({
  detail,
  places,
  shownId,
  cursor,
  keyLabel,
  hidden,
  busy,
  loading,
  signError,
  actions,
  toast,
  onPick,
  onLook,
  onCatalogue,
  onClose,
  onUndo,
  onDismiss,
}: {
  /** detail of the place shown (undefined while it loads) */
  detail: InteriorDetail | undefined;
  /** places of the catalogue where the player stands, first = shown by default */
  places: PanelPlace[];
  shownId: string | null;
  /** true = the mouse works the panel; false = look mode (focus given back to the game) */
  cursor: boolean;
  /** label of the panel key, "" = no key bound */
  keyLabel: string;
  /** the game pause menu is open */
  hidden: boolean;
  busy: boolean;
  loading: boolean;
  signError: string | null;
  actions: Pick<SheetActions, 'apply' | 'enable' | 'reset'>;
  toast: ToastData | null;
  onPick: (id: string) => void;
  onLook: () => void;
  onCatalogue: () => void;
  onClose: () => void;
  onUndo: () => void;
  onDismiss: () => void;
}) {
  const t = useT();
  const drag = useDraggable<HTMLDivElement>('disdev-ipl:pos:panel', !hidden);
  const [more, setMore] = useState(false);
  const [peek, setPeek] = useState<{ shown: Shown; anchor: DOMRect } | null>(null);
  const peekTimer = useRef(0);

  useEffect(() => {
    window.clearTimeout(peekTimer.current);
    setPeek(null);
    setMore(false);
  }, [shownId]);
  useEffect(() => {
    if (!cursor) setPeek(null);
  }, [cursor]);
  useEffect(() => () => window.clearTimeout(peekTimer.current), []);

  // no big picture here (the room is in view): a hovered choice with a game picture is shown larger beside the panel
  const pics = useMemo<PictureHooks>(
    () => ({
      hover: (shown, anchor) => {
        window.clearTimeout(peekTimer.current);
        if (!shown || !anchor) {
          setPeek(null);
          return;
        }
        const rect = anchor.getBoundingClientRect();
        peekTimer.current = window.setTimeout(() => setPeek({ shown, anchor: rect }), HOVER_MS);
      },
      picked: () => undefined,
    }),
    [],
  );

  // at the opening of a place, the active style is brought into view (a long list of styles never hides it)
  const body = useRef<HTMLDivElement>(null);
  const shownFor = useRef<string | null>(null);
  const detailId = detail?.id ?? null;
  const revealActive = useCallback(() => {
    const box = body.current;
    const active = box?.querySelector<HTMLElement>('.ipl-style.is-active');
    if (!box || !active) return;
    const b = box.getBoundingClientRect();
    const a = active.getBoundingClientRect();
    if (a.bottom > b.bottom) box.scrollTop += a.bottom - b.bottom + a.height;
    else if (a.top < b.top) box.scrollTop -= b.top - a.top + a.height;
  }, []);
  useLayoutEffect(() => {
    if (!detailId || detailId !== shownId || shownFor.current === detailId) return;
    shownFor.current = detailId;
    revealActive();
  }, [detailId, shownId, revealActive]);
  // the « Regarder autour » banner takes room above the list: the active style is brought back into view
  const banner = !cursor || !keyLabel;
  // height of the last place shown: a place that loads keeps it (the panel and its tab never jump)
  const lastBodyH = useRef(0);
  useLayoutEffect(() => {
    if (detail && body.current) lastBodyH.current = body.current.offsetHeight;
  });
  useLayoutEffect(() => {
    if (banner) revealActive();
  }, [banner, revealActive]);

  // while the detail loads, the name of the place is already known from the list
  const name = detail ? interiorName(t, detail) : (places.find((p) => p.id === shownId)?.name ?? t('title'));
  const ro = !!detail && !detail.available;
  const locked = !!detail && (ro || !!detail.mlo);
  const note = detail && !locked ? switchNote(t, detail) : '';
  const usable = !locked && (!detail || hasActions(detail));

  return (
    <>
      <div
        ref={drag.block}
        className={`ipl-dock${cursor ? '' : ' is-looking'}`}
        data-placed={drag.moved ? '' : undefined}
        hidden={hidden}
      >
        <button type="button" className="ipl-dock__tab" title={t('panel_catalogue_help')} aria-label={t('panel_catalogue_help')} disabled={!cursor} onClick={onCatalogue}>
          <Icon name="arrow-up" />
          <span>{t('panel_catalogue')}</span>
        </button>
        <section className="ipl-card" role="dialog" aria-labelledby="ipl-dock-title">
          <header className="ipl-dock__bar" title={t('move_hint')} {...drag.handle}>
            <div className="ipl-dock__titles">
              {/* the « modified » dot in its own column: both lines of the name stay aligned */}
              <div className="ipl-dock__name">
                {detail?.modified && <ModifiedDot />}
                <h2 id="ipl-dock-title" className="ipl-dock__title" title={name}>
                  {name}
                </h2>
              </div>
              {detail && (
                <p className="ipl-dock__meta">
                  {familyName(t, detail.family)}
                  {subtitle(t, detail) !== familyName(t, detail.family) && <> · {subtitle(t, detail)}</>}
                </p>
              )}
            </div>
            {busy && <Spinner />}
            <IconButton
              icon="eye"
              label={t('look')}
              title={keyLabel ? t('look_tip', keyLabel) : t('look_tip_no_key')}
              aria-pressed={!cursor}
              className={cursor ? undefined : 'is-on'}
              disabled={!cursor}
              onClick={onLook}
            />
            {drag.moved && <IconButton icon="arrow-u-up-left" label={t('move_reset')} onClick={drag.reset} />}
            <IconButton icon="x" label={t('close')} onClick={onClose} />
          </header>

          {/* several places here: a compact row under the title bar, outside the scrolled part (always in view) */}
          {places.length > 1 && <PlacePicker places={places} shownId={shownId} cursor={cursor} onPick={onPick} />}

          {/* no key bound: said before « Regarder autour » is used, not only once the mouse is gone */}
          {banner && (
            <div className="ipl-dock__look">
              <Banner>{keyLabel ? t('look_hint', keyLabel) : t('look_no_key')}</Banner>
            </div>
          )}

          <div ref={body} className="ipl-dock__body" inert={!cursor} style={!detail && places.length > 0 && lastBodyH.current ? { minHeight: lastBodyH.current } : undefined}>
            {places.length === 0 ? (
              <div className="ipl-dock__empty" role="status">
                <Icon name="map-pin" />
                <p className="ipl-dock__empty-title">{t('panel_none')}</p>
                <p className="ipl-help">{t('panel_none_help')}</p>
                <Button variant="primary" icon="arrow-up" onClick={onCatalogue}>
                  {t('panel_open_catalogue')}
                </Button>
              </div>
            ) : !detail ? (
              <div className="ipl-dock__loading">
                {loading && <Spinner />}
              </div>
            ) : (
              <>
                {locked ? (
                  <div className="ipl-dock__state">
                    <StateChips it={detail} />
                  </div>
                ) : (
                  detail.switchable && (
                    <div className="ipl-dock__switch">
                      <span>{t('enabled_label')}</span>
                      <Switch on={detail.enabled} label={t('enabled_label')} hideLabel onChange={actions.enable} />
                    </div>
                  )
                )}
                {ro && <Banner tone="warning">{reasonText(t, detail)}</Banner>}
                {!ro && detail.mlo && <Banner tone="warning">{t('reason_mlo_panel')}</Banner>}
                {note && <Banner>{note}</Banner>}
                {usable && (
                  <>
                    <Controls detail={detail} signError={signError} actions={actions} pics={pics} more={more} onMore={() => setMore((v) => !v)} compact />
                    <PanelGallery key={`gallery:${detail.id}`} detail={detail} />
                    <CodeSection key={detail.id} detail={detail} />
                  </>
                )}
              </>
            )}
          </div>

          {/* kept (greyed) while a place loads: the panel keeps its height */}
          {usable && places.length > 0 && (
            <footer className="ipl-dock__foot" inert={!cursor}>
              <Button variant="secondary" icon="arrow-counter-clockwise" disabled={!detail?.modified} onClick={actions.reset}>
                {t('reset')}
              </Button>
            </footer>
          )}
          <Toast toast={toast} onUndo={onUndo} onDone={onDismiss} />
        </section>
      </div>
      {peek && cursor && !hidden && detail && <Peek key={peek.shown.ref} peek={peek} dock={drag.block} family={detail.family} />}
    </>
  );
}

/** « 2 lieux ici »: the places of the catalogue at the same spot, in one compact row (the shown one lit). */
function PlacePicker({ places, shownId, cursor, onPick }: { places: PanelPlace[]; shownId: string | null; cursor: boolean; onPick: (id: string) => void }) {
  const t = useT();
  const label = t('panel_places', places.length);
  return (
    <div className="ipl-places" inert={!cursor}>
      <div className="ipl-places__list" role="radiogroup" aria-label={label}>
        {places.map((p) => {
          const on = p.id === shownId;
          return (
            <button key={p.id} type="button" role="radio" aria-checked={on} className={`ipl-places__opt${on ? ' is-active' : ''}`} onClick={() => !on && onPick(p.id)}>
              <span className="ipl-places__name" title={p.name}>
                {p.name}
              </span>
            </button>
          );
        })}
      </div>
    </div>
  );
}

/** Hovered thumbnail shown larger beside the panel (left of it, right when there is no room), never off screen. */
function Peek({ peek, dock, family }: { peek: { shown: Shown; anchor: DOMRect }; dock: RefObject<HTMLDivElement | null>; family: string }) {
  const box = useRef<HTMLDivElement>(null);
  const [failed, setFailed] = useState(false);
  const place = useCallback(() => {
    const el = box.current;
    const panel = dock.current;
    if (!el || !panel) return;
    const d = panel.getBoundingClientRect();
    const w = el.offsetWidth;
    const h = el.offsetHeight;
    const vw = window.innerWidth;
    const vh = window.innerHeight;
    let left = d.left - PEEK_GAP - w;
    if (left < SCREEN_MARGIN) left = d.right + PEEK_GAP;
    left = Math.min(Math.max(SCREEN_MARGIN, left), vw - w - SCREEN_MARGIN);
    const centre = peek.anchor.top + peek.anchor.height / 2;
    const top = Math.min(Math.max(SCREEN_MARGIN, centre - h / 2), vh - h - SCREEN_MARGIN);
    el.style.left = `${Math.round(left)}px`;
    el.style.top = `${Math.round(top)}px`;
  }, [dock, peek]);
  useLayoutEffect(place, [place]);
  const onShown = useCallback((shown: boolean) => setFailed(!shown), []);
  return (
    <div ref={box} className={`ipl-peek${failed ? ' is-hidden' : ''}`} aria-hidden="true">
      <GamePicture refs={[peek.shown.ref]} family={family} size="peek" onShown={onShown} />
      <p className="ipl-peek__label">{peek.shown.label}</p>
    </div>
  );
}
