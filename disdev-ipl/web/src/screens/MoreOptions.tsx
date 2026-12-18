/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useEffect, useRef, useState, type CSSProperties, type ReactNode } from 'react';
import { Button, Icon, Segmented, Switch } from '../ui';
import { useT } from '../lib/locale';
import { valueLabel } from '../lib/labels';
import { forStyle, offOnPair, quantityOf, quantityPatch, tintRange } from '../lib/choices';
import { groupTintShown, optionShown, seriesShown, variantShown } from '../lib/pictureChoices';
import { hasOptionPhotos } from '../lib/photos';
import { OptThumb, Section, Swatches, type PictureHooks } from './parts';
import { asMap, type Choices, type InteriorDetail, type OptionSeries, type Patch } from '../types';

/** a choice among more values than this (or long labels) is a grid of chips, never a segmented control that wraps */
const SEGMENTED_MAX = 5;
const SEGMENTED_MAX_CHARS = 36;

/** Names given in the « only in style X » note; more = an ellipsis (the arcade hides about twenty rows). */
const NOTE_NAMES = 4;

/** « Plus d'options », folded: options, numbered series, variants and tint groups of the current style. */
export function MoreOptions({
  detail,
  choices,
  open,
  onToggle,
  onApply,
  pics,
}: {
  detail: InteriorDetail;
  choices: Choices;
  open: boolean;
  onToggle: () => void;
  onApply: (patch: Patch) => void;
  pics: PictureHooks;
}) {
  const t = useT();
  const options = asMap(choices.options);
  const variants = asMap(choices.variants);
  const tints = asMap(choices.tints);
  // rows that exist only in another style (derelict arcade: no ceiling, murals, trophies) are left out, named below
  const style = choices.style ?? detail.styles?.default;
  const shownRows = forStyle(detail, style);
  const hasOptions = shownRows.options.length > 0 || shownRows.series.length > 0;
  if (!hasOptions && !shownRows.variants.length && !detail.tints.length && !shownRows.hidden.length) return null;
  // a thumbnail column when at least one row of the section has a picture (the others keep an empty box)
  const optionThumbs = shownRows.options.some((o) => optionShown(t, detail, o.name)) || shownRows.series.some((s) => seriesShown(t, detail, s));
  // the photo of a series follows its quantity (0 = the fullest one)
  const seriesNow = (s: OptionSeries) => seriesShown(t, detail, s, quantityOf(s, choices));
  const pairThumbs = shownRows.variants.some((g) => {
    const pair = offOnPair(g.values, g.allowNone);
    return pair && variantShown(t, detail, g.name, pair.on);
  });
  return (
    <div className={`ipl-more${open ? ' is-open' : ''}`}>
      <button type="button" className="ipl-more__toggle" aria-expanded={open} onClick={onToggle}>
        <Icon name={open ? 'caret-down' : 'caret-right'} />
        <span>{t('section_more')}</span>
      </button>
      {open && (
        <div className="ipl-more__body">
          {hasOptions && (
            <Section title={t('section_options')}>
              <div className="ipl-rows">
                {shownRows.series.map((s) => (
                  <SeriesRow
                    key={s.name}
                    interiorId={detail.id}
                    series={s}
                    choices={choices}
                    onApply={onApply}
                    thumb={optionThumbs ? <OptThumb shown={seriesNow(s)} family={detail.family} /> : null}
                    onPicked={(n) => pics.picked(n > 0 ? seriesShown(t, detail, s, n) : null)}
                    onHover={(el) => pics.hover(seriesNow(s), el)}
                    onLeave={() => pics.hover(null)}
                  />
                ))}
                {shownRows.options.map((o) => {
                  const shown = optionShown(t, detail, o.name);
                  const label = valueLabel(t, o.name, detail.id);
                  return (
                    <div key={o.name} className="ipl-line" onMouseEnter={(e) => pics.hover(shown, e.currentTarget)} onMouseLeave={() => pics.hover(null)}>
                      {optionThumbs && <OptThumb shown={shown} family={detail.family} />}
                      <span className="ipl-line__label">{label}</span>
                      <Switch
                        on={options[o.name] ?? o.default}
                        label={label}
                        hideLabel
                        onChange={(on) => {
                          pics.picked(on ? shown : null);
                          onApply({ options: { [o.name]: on } });
                        }}
                      />
                    </div>
                  );
                })}
              </div>
            </Section>
          )}
          {shownRows.variants.length > 0 && (
            <Section title={t('section_variants')}>
              <div className="ipl-rows">
                {shownRows.variants.map((g) => {
                  const opts: { value: string | false; label: string }[] = g.values.map((v) => ({ value: v, label: valueLabel(t, v, detail.id) }));
                  if (g.allowNone) opts.unshift({ value: false, label: t('none') });
                  const current = g.name in variants ? variants[g.name] : g.default;
                  const label = valueLabel(t, g.name, detail.id);
                  const shownOf = (v: string | false | null) => (v === null ? null : variantShown(t, detail, g.name, v));
                  const pick = (v: string | false) => {
                    pics.picked(shownOf(v));
                    onApply({ variants: { [g.name]: v } });
                  };
                  const pair = offOnPair(g.values, g.allowNone);
                  // off / on: a switch like the options
                  if (pair) {
                    const shown = shownOf(pair.on);
                    return (
                      <div key={g.name} className="ipl-line" onMouseEnter={(e) => pics.hover(shown, e.currentTarget)} onMouseLeave={() => pics.hover(null)}>
                        {pairThumbs && <OptThumb shown={shown} family={detail.family} />}
                        <span className="ipl-line__label">{label}</span>
                        <Switch
                          on={current === pair.on}
                          label={label}
                          hideLabel
                          onChange={(on) => {
                            pics.picked(on ? shown : null);
                            onApply({ variants: { [g.name]: on ? pair.on : pair.off } });
                          }}
                        />
                      </div>
                    );
                  }
                  const withThumbs = g.values.some((v) => shownOf(v));
                  const hoverValue = (v: string | false | null, el?: HTMLElement | null) => pics.hover(shownOf(v), el);
                  const asGrid = withThumbs || opts.length > SEGMENTED_MAX || opts.reduce((n, o) => n + o.label.length, 0) > SEGMENTED_MAX_CHARS;
                  return (
                    <div key={g.name} className="ipl-line is-stacked">
                      <span className="ipl-line__label">{label}</span>
                      {asGrid ? (
                        <ChoiceGrid
                          label={label}
                          options={opts}
                          value={current}
                          onChange={pick}
                          onHover={hoverValue}
                          thumbOf={withThumbs ? (v) => <OptThumb shown={shownOf(v)} family={detail.family} /> : undefined}
                        />
                      ) : (
                        <Segmented label={label} options={opts} value={current} onChange={pick} onHover={(v) => pics.hover(v === null ? null : shownOf(v), null, v !== null)} />
                      )}
                    </div>
                  );
                })}
              </div>
            </Section>
          )}
          {detail.tints.length > 0 && (
            <Section title={t('section_tints')}>
              <div className="ipl-rows">
                {detail.tints.map((g) => (
                  <div key={g.name} className="ipl-line is-stacked">
                    <span className="ipl-line__label">{valueLabel(t, g.name, detail.id)}</span>
                    <Swatches
                      label={valueLabel(t, g.name, detail.id)}
                      values={tintRange(g.min, g.max)}
                      value={tints[g.name] ?? g.default}
                      factory={g.default}
                      family={detail.family}
                      shownOf={hasOptionPhotos(detail.id, 'tint', g.name) ? (n) => groupTintShown(t, detail, g.name, n) : undefined}
                      onPick={(n) => {
                        onApply({ tints: { [g.name]: n } });
                      }}
                      pics={pics}
                    />
                  </div>
                ))}
              </div>
            </Section>
          )}
          {shownRows.hidden.map((h) => (
            <p key={h.styles.join(',')} className="ipl-more__note">
              {t(
                'only_in_style',
                h.styles.map((v) => valueLabel(t, v, detail.id)).join(', '),
                h.names.slice(0, NOTE_NAMES).map((n) => valueLabel(t, n, detail.id)).join(', ') + (h.names.length > NOTE_NAMES ? '…' : ''),
              )}
            </p>
          ))}
        </div>
      )}
    </div>
  );
}

/** « Quantité » of a numbered series: one slider (+ / −) that turns on the first N, « Détail » shows each switch. */
function SeriesRow({
  interiorId,
  series,
  choices,
  onApply,
  thumb,
  onPicked,
  onHover,
  onLeave,
}: {
  interiorId: string;
  series: OptionSeries;
  choices: Choices;
  onApply: (patch: Patch) => void;
  /** thumbnail box of the series (null = the section has no picture) */
  thumb: ReactNode;
  /** the quantity sent (0 = none) */
  onPicked: (quantity: number) => void;
  onHover: (anchor: HTMLElement) => void;
  onLeave: () => void;
}) {
  const t = useT();
  const total = series.items.length;
  const server = quantityOf(series, choices);
  const [draft, setDraft] = useState<number | null>(null);
  const [detail, setDetail] = useState(false);
  const timer = useRef<number>(0);
  const value = draft ?? server;
  const options = asMap(choices.options);

  useEffect(() => () => window.clearTimeout(timer.current), []);
  useEffect(() => {
    setDraft(null);
  }, [server]);

  const send = (n: number) => {
    window.clearTimeout(timer.current);
    if (n !== server) {
      onPicked(n);
      onApply(quantityPatch(series, n));
    } else setDraft(null);
  };
  // + / − : the value moves at once, one request once the clicks stop (the server allows 8 actions per 2 s)
  const step = (d: number) => {
    const n = Math.min(total, Math.max(0, value + d));
    setDraft(n);
    window.clearTimeout(timer.current);
    timer.current = window.setTimeout(() => send(n), 400);
  };
  const label = valueLabel(t, series.name, interiorId);
  return (
    <div className="ipl-series">
      <div className={`ipl-line is-stacked${thumb ? ' has-thumb' : ''}`} onMouseEnter={(e) => onHover(e.currentTarget)} onMouseLeave={onLeave}>
        {thumb}
        <span className="ipl-line__label">
          {label} · {t('quantity')}
        </span>
        <div className="ipl-qty">
          <Button variant="secondary" size="sm" className="dd-icon-btn" aria-label={`${label} −1`} disabled={value <= 0} onClick={() => step(-1)}>
            <Icon name="minus" />
          </Button>
          <input
            type="range"
            className="ipl-qty__range"
            min={0}
            max={total}
            step={1}
            value={value}
            aria-label={`${label} · ${t('quantity')}`}
            style={{ '--ipl-fill': `${(value / total) * 100}%` } as CSSProperties}
            onChange={(e) => setDraft(Number(e.target.value))}
            onPointerUp={(e) => send(Number((e.target as HTMLInputElement).value))}
            onKeyUp={(e) => send(Number((e.target as HTMLInputElement).value))}
          />
          <Button variant="secondary" size="sm" className="dd-icon-btn" aria-label={`${label} +1`} disabled={value >= total} onClick={() => step(1)}>
            <Icon name="plus" />
          </Button>
          <span className="ipl-qty__value">
            {value}/{total}
          </span>
        </div>
      </div>
      <button type="button" className="ipl-series__detail" aria-expanded={detail} onClick={() => setDetail((v) => !v)}>
        <Icon name={detail ? 'caret-down' : 'caret-right'} />
        {t('detail')}
      </button>
      {detail && (
        <div className="ipl-rows is-nested">
          {series.items.map((name) => (
            <div key={name} className="ipl-line">
              <span className="ipl-line__label">{valueLabel(t, name, interiorId)}</span>
              <Switch on={options[name] ?? false} label={valueLabel(t, name, interiorId)} hideLabel onChange={(on) => onApply({ options: { [name]: on } })} />
            </div>
          ))}
        </div>
      )}
    </div>
  );
}

/** One choice among many values: a grid of chips (never a segmented control that wraps), with thumbnails if any. */
function ChoiceGrid({
  label,
  options,
  value,
  onChange,
  onHover,
  thumbOf,
}: {
  label: string;
  options: { value: string | false; label: string }[];
  value: string | false;
  onChange: (value: string | false) => void;
  onHover: (value: string | false | null, anchor?: HTMLElement | null) => void;
  thumbOf?: (value: string | false) => ReactNode;
}) {
  return (
    <div className={`ipl-choices${thumbOf ? ' has-thumbs' : ''}`} role="radiogroup" aria-label={label} onMouseLeave={() => onHover(null)}>
      {options.map((o) => {
        const on = o.value === value;
        return (
          <button
            key={String(o.value)}
            type="button"
            role="radio"
            aria-checked={on}
            className={`ipl-choice${on ? ' is-active' : ''}`}
            onClick={() => !on && onChange(o.value)}
            onMouseEnter={(e) => onHover(o.value, e.currentTarget)}
          >
            {thumbOf?.(o.value)}
            <span className="ipl-choice__label" title={o.label}>
              {o.label}
            </span>
          </button>
        );
      })}
    </div>
  );
}
