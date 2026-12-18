/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useEffect, useId, useRef, useState } from 'react';
import { Icon } from '../ui';
import { useT } from '../lib/locale';
import { valueLabel } from '../lib/labels';
import { tintRange } from '../lib/choices';
import { hasAny, styleShown, tintShown } from '../lib/pictureChoices';
import { hasOptionPhotos } from '../lib/photos';
import { GamePicture } from './Picture';
import { MoreOptions } from './MoreOptions';
import { Section, Swatches, type PictureHooks } from './parts';
import type { Choices, InteriorDetail, Patch } from '../types';

const SIGN_FORBIDDEN = /[\u0000-\u001f\u007f~<>]/;

/** The live controls of a place (detail and panel): style, tint, sign, then « Plus d'options » folded. */
export function Controls({
  detail,
  signError,
  actions,
  pics,
  more,
  onMore,
  compact = false,
}: {
  detail: InteriorDetail;
  signError: string | null;
  actions: { apply: (patch: Patch) => void };
  pics: PictureHooks;
  more: boolean;
  onMore: () => void;
  /** panel: styles as compact rows (thumbnail + name), never a grid of cards */
  compact?: boolean;
}) {
  const t = useT();
  const choices = detail.choices;
  return (
    <>
      {detail.styles && detail.styles.values.length > 0 && <StyleSection detail={detail} choices={choices} rows={compact} onPick={(style) => actions.apply({ style })} pics={pics} />}
      {detail.tint && (
        <Section title={t('section_tint')}>
          <Swatches
            label={t('section_tint')}
            values={tintRange(detail.tint.min, detail.tint.max)}
            value={choices.tint ?? detail.tint.default}
            factory={detail.tint.default}
            family={detail.family}
            shownOf={hasAny(detail.pictures?.tints) || hasOptionPhotos(detail.id, 'tint', '') ? (n) => tintShown(t, detail, n) : undefined}
            onPick={(tint) => actions.apply({ tint })}
            pics={pics}
          />
        </Section>
      )}
      {detail.signage && (
        <SignField
          value={choices.sign ?? ''}
          max={detail.signMax ?? 32}
          serverError={signError}
          onCommit={(sign) => {
            pics.picked(null);
            actions.apply({ sign });
          }}
        />
      )}
      <MoreOptions detail={detail} choices={choices} open={more} onToggle={onMore} onApply={actions.apply} pics={pics} />
    </>
  );
}

function StyleSection({
  detail,
  choices,
  rows,
  onPick,
  pics,
}: {
  detail: InteriorDetail;
  choices: Choices;
  /** one compact row per style (panel) */
  rows: boolean;
  onPick: (style: string) => void;
  pics: PictureHooks;
}) {
  const t = useT();
  const styles = detail.styles!;
  const withThumbs = hasAny(detail.pictures?.styles);
  const active = choices.style ?? styles.default;
  return (
    <Section title={t('section_style')}>
      <div className={`ipl-styles${rows ? ' is-rows' : withThumbs ? '' : ' is-compact'}`} role="radiogroup" aria-label={t('section_style')} onMouseLeave={() => pics.hover(null)}>
        {styles.values.map((value) => {
          const on = value === active;
          const shown = styleShown(t, detail, value);
          return (
            <button
              key={value}
              type="button"
              role="radio"
              aria-checked={on}
              className={`ipl-style${on ? ' is-active' : ''}`}
              onClick={() => {
                pics.picked(shown);
                if (!on) onPick(value);
              }}
              onMouseEnter={(e) => pics.hover(shown, e.currentTarget)}
              onFocus={(e) => pics.hover(shown, e.currentTarget)}
            >
              {withThumbs && <GamePicture refs={shown ? [shown.ref] : []} family={detail.family} size={rows ? 'row' : 'card'} lazy />}
              <span className="ipl-style__label">
                <span className="ipl-style__name" title={valueLabel(t, value, detail.id)}>
                  {valueLabel(t, value, detail.id)}
                </span>
                {value === styles.default && <span className="ipl-style__badge">{t('default_badge')}</span>}
              </span>
              {on && (
                <span className="ipl-style__check">
                  <Icon name="check" />
                </span>
              )}
            </button>
          );
        })}
      </div>
    </Section>
  );
}

function SignField({ value, max, serverError, onCommit }: { value: string; max: number; serverError: string | null; onCommit: (sign: string) => void }) {
  const t = useT();
  const helpId = useId();
  const [text, setText] = useState(value);
  const [focus, setFocus] = useState(false);
  const sent = useRef(value);
  // the server state wins when the field is not being edited (another admin, undo, reset)
  useEffect(() => {
    if (!focus && !serverError) {
      setText(value);
      sent.current = value;
    }
  }, [value, focus, serverError]);
  const length = [...text].length;
  const badChars = SIGN_FORBIDDEN.test(text);
  const invalid = length > max || badChars;
  const commit = () => {
    if (invalid || text === sent.current) return;
    sent.current = text;
    onCommit(text);
  };
  // the refusal says what to change, not the rule again
  const error = badChars ? t('sign_fix_chars') : length > max ? t('sign_fix_long', max) : serverError;
  return (
    <Section title={t('section_sign')}>
      <div className="ipl-sign">
        <label className={`dd-field${focus ? ' is-focus' : ''}${error ? ' is-invalid' : ''}`}>
          <span className="dd-sr">{t('section_sign')}</span>
          <input
            value={text}
            placeholder={t('sign_placeholder')}
            spellCheck={false}
            aria-invalid={!!error}
            aria-describedby={helpId}
            onChange={(e) => setText(e.target.value)}
            onFocus={() => setFocus(true)}
            onBlur={() => {
              setFocus(false);
              commit();
            }}
            onKeyDown={(e) => {
              if (e.key === 'Enter') commit();
            }}
          />
          <span className="dd-field__count">{t('sign_counter', length, max)}</span>
        </label>
        <p id={helpId} className={`ipl-help${error ? ' is-error' : ''}`}>
          {error ?? t('sign_help')}
        </p>
      </div>
    </Section>
  );
}
