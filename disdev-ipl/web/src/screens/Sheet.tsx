/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { memo, useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Banner, Button, Spinner, Switch } from '../ui';
import { useT } from '../lib/locale';
import { familyName, interiorName, reasonText } from '../lib/labels';
import { hasActions, switchNote } from '../lib/switchNote';
import { pictureDots, styleShown, type Shown } from '../lib/pictureChoices';
import { GamePicture } from './Picture';
import { GalleryArrows, GalleryDots, galleryKeyDown } from './Gallery';
import { galleryItems, useGallery } from '../lib/gallery';
import { CodeSection } from './Code';
import { Controls } from './Controls';
import { ModifiedDot, StateChips, subtitle } from './Catalogue';
import type { PictureHooks } from './parts';
import type { InteriorDetail, Patch } from '../types';

/** a picture follows the pointer only once it rests on a choice (no picture request per card crossed) */
export const HOVER_MS = 120;

export interface SheetActions {
  apply: (patch: Patch) => void;
  enable: (on: boolean) => void;
  reset: () => void;
  teleport: () => void;
  /** open the panel on this place (the player stands in it) */
  editHere: () => void;
}

/** Fiche of one interior: big picture, Active switch, style, tint, sign, folded options and code, footer. */
export const Sheet = memo(function Sheet({
  detail,
  busy,
  signError,
  here,
  actions,
}: {
  detail: InteriorDetail;
  /** a request of this interior is waiting for the server (shown after 150 ms) */
  busy: boolean;
  /** refusal of the last sign sent (kept under the field until it is corrected) */
  signError: string | null;
  /** the player stands in this place: « Modifier sur place » instead of « Y aller » */
  here: boolean;
  actions: SheetActions;
}) {
  const t = useT();
  const [preview, setPreview] = useState<Shown | null>(null);
  const [clicked, setClicked] = useState<Shown | null>(null);
  const [shownRef, setShownRef] = useState<string | null>(null);
  const [more, setMore] = useState(false);
  const name = interiorName(t, detail);
  const choices = detail.choices;
  const ro = !detail.available;
  const note = ro || detail.mlo ? '' : switchNote(t, detail);
  const usable = !ro && hasActions(detail);

  const hoverTimer = useRef(0);
  // a new interior: preview, last clicked choice and folded parts start again (the picture box is keyed by id)
  useEffect(() => {
    window.clearTimeout(hoverTimer.current);
    setPreview(null);
    setClicked(null);
    setMore(false);
  }, [detail.id]);
  useEffect(() => () => window.clearTimeout(hoverTimer.current), []);

  const pics = useMemo<PictureHooks>(
    () => ({
      hover: (shown) => {
        window.clearTimeout(hoverTimer.current);
        hoverTimer.current = window.setTimeout(() => setPreview(shown), HOVER_MS);
      },
      picked: (shown) => setClicked(shown),
    }),
    [],
  );

  // big picture: hovered choice -> last clicked choice -> active style -> main picture -> neutral card
  const active = detail.styles ? styleShown(t, detail, choices.style ?? detail.styles.default) : null;
  const main = detail.pictures?.main ?? detail.picture ?? null;
  const candidates = [preview, clicked, active, main ? { ref: main, label: '' } : null].filter((c): c is Shown => !!c);
  const caption = candidates.find((c) => c.ref === shownRef)?.label;
  // gallery: pictures of the current choices, main picture, pictures of the active style, other pictures (7.7)
  const gallery = useMemo(() => galleryItems(detail, pictureDots(t, detail)), [detail, t]);
  const g = useGallery(gallery, shownRef, setClicked);
  const onShown = useCallback((shown: boolean, ref: string | null) => setShownRef(shown ? ref : null), []);

  return (
    <section className="ipl-sheet" aria-label={name}>
      <figure className="ipl-hero">
        <div
          className="ipl-hero__frame ipl-gallery"
          tabIndex={g.items.length >= 2 ? 0 : undefined}
          aria-roledescription={g.items.length >= 2 ? t('gallery') : undefined}
          aria-label={g.items.length >= 2 ? t('gallery_help') : undefined}
          onKeyDown={galleryKeyDown(g.move)}
        >
          <GamePicture
            key={detail.id}
            refs={candidates.map((c) => c.ref)}
            family={detail.family}
            size="hero"
            title={name}
            noPictureText={t('picture_none')}
            onShown={onShown}
          />
          <figcaption className={`ipl-hero__caption${shownRef ? '' : ' is-hidden'}`}>{caption ? t('picture_game_of', caption) : t('picture_game')}</figcaption>
          <GalleryArrows count={g.items.length} waiting={g.waiting} onMove={g.move} />
        </div>
        <GalleryDots items={g.items} index={g.index} reserve={gallery.length >= 2} onPick={g.pick} />
      </figure>

      <div className="ipl-sheet__scroll">
        <header className="ipl-sheet__head">
          <div className="ipl-sheet__titles">
            <h2 className="ipl-sheet__title">
              {detail.modified && <ModifiedDot />}
              {name}
            </h2>
            <p className="ipl-sheet__meta">
              {familyName(t, detail.family)}
              {subtitle(t, detail) !== familyName(t, detail.family) && <> · {subtitle(t, detail)}</>}
            </p>
          </div>
          {busy && <Spinner />}
          {ro ? (
            <StateChips it={detail} />
          ) : (
            detail.switchable && (
              <Switch
                on={detail.enabled}
                label={t('enabled_label')}
                onChange={(on) => {
                  pics.picked(null);
                  actions.enable(on);
                }}
              />
            )
          )}
        </header>

        {ro && <Banner tone="warning">{reasonText(t, detail)}</Banner>}
        {!ro && detail.mlo && <Banner tone="warning">{t('reason_mlo')}</Banner>}
        {note && <Banner>{note}</Banner>}

        {usable && (
          <>
            <Controls detail={detail} signError={signError} actions={actions} pics={pics} more={more} onMore={() => setMore((v) => !v)} />
            <CodeSection key={detail.id} detail={detail} />
          </>
        )}
      </div>

      {(usable || here || (!ro && detail.canTeleport)) && (
        <footer className="ipl-sheet__foot">
          {usable && (
            <Button variant="secondary" icon="arrow-counter-clockwise" disabled={!detail.modified} onClick={actions.reset}>
              {t('reset')}
            </Button>
          )}
          {here ? (
            <Button variant="primary" icon="pencil-simple" onClick={actions.editHere}>
              {t('edit_here')}
            </Button>
          ) : (
            detail.canTeleport && (
              <Button variant="primary" icon="navigation-arrow" onClick={actions.teleport}>
                {t('teleport')}
              </Button>
            )
          )}
        </footer>
      )}
    </section>
  );
});
