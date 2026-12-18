/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useCallback, useEffect, useMemo, useState, type KeyboardEvent } from 'react';
import { loadPicture } from '../lib/pictures';
import { Icon, Spinner } from '../ui';
import { useT } from '../lib/locale';
import { GALLERY_DOTS_MAX, galleryItems, useGallery } from '../lib/gallery';
import { pictureDots, type Shown } from '../lib/pictureChoices';
import { pictureCaption } from '../lib/photos';
import { GamePicture } from './Picture';
import type { InteriorDetail } from '../types';

// Gallery controls (docs/NUI.md 7.7), shared by the big picture of the detail and the folded « Photos » of the panel:
// arrows on the picture, dots (or « 3 / 12 ») under it, ← → while the picture has the focus.

/** ← and → move in the gallery while its frame has the focus (never a key of the game: the page has the focus). */
export function galleryKeyDown(move: (dir: 1 | -1) => void) {
  return (e: KeyboardEvent<HTMLElement>) => {
    if (e.altKey || e.ctrlKey || e.metaKey || e.shiftKey) return;
    if (e.key === 'ArrowLeft' || e.key === 'ArrowRight') {
      e.preventDefault();
      move(e.key === 'ArrowLeft' ? -1 : 1);
    }
  };
}

/** Previous / next on the sides of the picture, the loading wheel in its corner after 150 ms. */
export function GalleryArrows({ count, waiting, onMove }: { count: number; waiting: boolean; onMove: (dir: 1 | -1) => void }) {
  const t = useT();
  return (
    <>
      {count >= 2 && (
        <>
          {/* tabIndex -1: the frame takes the focus once (← →), the arrows stay for the mouse */}
          <button type="button" tabIndex={-1} className="ipl-gallery__arrow is-prev" aria-label={t('gallery_prev')} title={t('gallery_prev')} onClick={() => onMove(-1)}>
            <Icon name="caret-left" />
          </button>
          <button type="button" tabIndex={-1} className="ipl-gallery__arrow is-next" aria-label={t('gallery_next')} title={t('gallery_next')} onClick={() => onMove(1)}>
            <Icon name="caret-right" />
          </button>
        </>
      )}
      {waiting && (
        <span className="ipl-gallery__wait">
          <Spinner />
        </span>
      )}
    </>
  );
}

/** One dot per picture (the shown one lit), or « 3 / 12 » above GALLERY_DOTS_MAX. `reserve` keeps an empty row. */
export function GalleryDots({ items, index, reserve, onPick }: { items: Shown[]; index: number; reserve: boolean; onPick: (ref: string) => void }) {
  const t = useT();
  // a gallery that lost its pictures (missing in this game) keeps its row: the page under it does not move
  if (items.length < 2) return reserve ? <div className="ipl-dots" aria-hidden="true" /> : null;
  if (items.length > GALLERY_DOTS_MAX) {
    return (
      <p className="ipl-gallery__count" aria-live="polite">
        {index >= 0 ? t('gallery_count', index + 1, items.length) : t('gallery_total', items.length)}
      </p>
    );
  }
  return (
    <div className="ipl-dots">
      {items.map((d, i) => {
        const label = d.label ? t('picture_dot', d.label) : t('gallery_dot', i + 1, items.length);
        return (
          <button
            key={d.ref}
            type="button"
            className={`ipl-dots__dot${i === index ? ' is-active' : ''}`}
            aria-label={label}
            aria-pressed={i === index}
            title={label}
            onClick={() => onPick(d.ref)}
          >
            <span />
          </button>
        );
      })}
    </div>
  );
}

/**
 * « Photos » of the panel (folded, like « Code »: the room itself is in view). Opened, a 16:9 picture with the same
 * arrows and dots as the detail; nothing is asked to the game while it is folded.
 */
export function PanelGallery({ detail }: { detail: InteriorDetail }) {
  const t = useT();
  const [open, setOpen] = useState(false);
  const [current, setCurrent] = useState<Shown | null>(null);
  const [shownRef, setShownRef] = useState<string | null>(null);
  const all = useMemo(() => galleryItems(detail, pictureDots(t, detail)), [detail, t]);
  const g = useGallery(all, shownRef, setCurrent);
  const head = current && g.items.some((s) => s.ref === current.ref) ? current : g.items[0];
  const onShown = useCallback((shown: boolean, ref: string | null) => setShownRef(shown ? ref : null), []);
  // the picture on screen is missing in this game: dropped, the next one takes its place (same cached request)
  const headRef = open ? (head?.ref ?? null) : null;
  const { drop } = g;
  useEffect(() => {
    if (!headRef) return;
    let on = true;
    void loadPicture(headRef, true).then((url) => {
      if (on && !url) drop(headRef);
    });
    return () => {
      on = false;
    };
  }, [headRef, drop]);
  if (all.length === 0) return null;
  const caption = pictureCaption(t, head?.ref, head?.label);
  return (
    <div className={`ipl-more ipl-gallery-fold${open ? ' is-open' : ''}`}>
      <button type="button" className="ipl-more__toggle" aria-expanded={open} onClick={() => setOpen((v) => !v)}>
        <Icon name={open ? 'caret-down' : 'caret-right'} />
        <span>{t('gallery')}</span>
        {g.items.length >= 2 && <span className="ipl-more__count">{g.items.length}</span>}
      </button>
      {open && (
        <div className="ipl-more__body">
          <figure className="ipl-gallery-fold__figure">
            <div
              className="ipl-hero__frame ipl-gallery"
              tabIndex={g.items.length >= 2 ? 0 : undefined}
              aria-roledescription={t('gallery')}
              aria-label={caption}
              onKeyDown={galleryKeyDown(g.move)}
            >
              <GamePicture refs={head ? [head.ref] : []} family={detail.family} size="hero" noPictureText={t('picture_none')} onShown={onShown} />
              <figcaption className={`ipl-hero__caption${shownRef ? '' : ' is-hidden'}`}>{caption}</figcaption>
              <GalleryArrows count={g.items.length} waiting={g.waiting} onMove={g.move} />
            </div>
            <GalleryDots items={g.items} index={g.index} reserve={all.length >= 2} onPick={g.pick} />
          </figure>
        </div>
      )}
    </div>
  );
}
