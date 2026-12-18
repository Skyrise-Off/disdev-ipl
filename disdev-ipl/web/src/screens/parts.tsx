/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useId, type ReactNode } from 'react';
import { useT } from '../lib/locale';
import type { Shown } from '../lib/pictureChoices';
import { GamePicture } from './Picture';

/* Pieces shared by the controls of a place (Controls.tsx, MoreOptions.tsx). */

/** How the controls tell the screen about pictures (big picture of the detail, larger thumbnail of the panel). */
export interface PictureHooks {
  /**
   * the pointer rests on a choice (null = it left); anchor = the element under the pointer. A choice without a
   * picture is told by shown = null with an anchor, or with `choice` = true (no anchor known)
   */
  hover: (shown: Shown | null, anchor?: HTMLElement | null, choice?: boolean) => void;
  /** a control was clicked: its picture (null = a control without one) */
  picked: (shown: Shown | null) => void;
}

export function Section({ title, children, aside }: { title: string; children: ReactNode; aside?: ReactNode }) {
  return (
    <section className="ipl-section">
      <div className="ipl-section__head">
        <h3 className="ipl-section__title">{title}</h3>
        {aside}
      </div>
      {children}
    </section>
  );
}

/** Small 16:9 game picture of a choice; an empty box of the same size when `shown` is null (rows stay aligned). */
export function OptThumb({ shown, family }: { shown: Shown | null; family: string }) {
  return <GamePicture refs={shown ? [shown.ref] : []} family={family} size="opt" lazy />;
}

/** One button per tint number, the factory one marked. */
export function Swatches({
  label,
  values,
  value,
  factory,
  family,
  shownOf,
  onPick,
  pics,
}: {
  label: string;
  values: number[];
  value: number;
  factory: number;
  family: string;
  /** picture of a tint (only when the tint has pictures: every swatch then has a thumbnail box) */
  shownOf?: (n: number) => Shown | null;
  onPick: (n: number) => void;
  pics: PictureHooks;
}) {
  const t = useT();
  const hintId = useId();
  return (
    <div className="ipl-swatchset">
      <div className={`ipl-swatches${shownOf ? ' has-thumbs' : ''}`} role="radiogroup" aria-label={label} aria-describedby={hintId} onMouseLeave={() => pics.hover(null)}>
        {values.map((n) => {
          const on = n === value;
          const shown = shownOf?.(n) ?? null;
          return (
            <button
              key={n}
              type="button"
              role="radio"
              aria-checked={on}
              className={`ipl-swatch${on ? ' is-active' : ''}${n === factory ? ' is-factory' : ''}`}
              title={n === factory ? t('default_badge') : undefined}
              onClick={() => {
                pics.picked(shown);
                if (!on) onPick(n);
              }}
              onMouseEnter={(e) => pics.hover(shown, e.currentTarget)}
            >
              {shownOf && <OptThumb shown={shown} family={family} />}
              <span className="ipl-swatch__n">{n}</span>
            </button>
          );
        })}
      </div>
      <p id={hintId} className="ipl-help">
        {t('tint_default_hint')}
      </p>
    </div>
  );
}
