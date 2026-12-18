/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { memo, useEffect, useMemo, useRef } from 'react';
import { Button, Icon } from '../ui';
import { useT } from '../lib/locale';
import { familyName, fold, interiorName, reasonText } from '../lib/labels';
import { photoCover } from '../lib/photos';
import { familyIcon } from '../families';
import { GamePicture } from './Picture';
import type { FamilyInfo, InteriorSummary } from '../types';

export type Filter = { kind: 'all' } | { kind: 'modified' } | { kind: 'family'; id: string };

const sameFilter = (a: Filter, b: Filter) => a.kind === b.kind && (a.kind !== 'family' || b.kind !== 'family' || a.id === b.id);

/** Left bar: Tous, Modifiés, then one entry per family (families with nothing usable at the bottom, greyed). */
export function FamilyNav({
  families,
  interiors,
  filter,
  onFilter,
  onResetAll,
}: {
  families: FamilyInfo[];
  interiors: InteriorSummary[];
  filter: Filter;
  onFilter: (f: Filter) => void;
  onResetAll: () => void;
}) {
  const t = useT();
  const modified = interiors.filter((it) => it.modified).length;
  const entry = (f: Filter, label: string, count: number, icon: string, dim = false) => {
    const active = sameFilter(f, filter);
    return (
      <button
        key={f.kind === 'family' ? f.id : f.kind}
        type="button"
        data-filter={f.kind === 'family' ? f.id : f.kind}
        className={`ipl-nav__item${active ? ' is-active' : ''}${dim ? ' is-dim' : ''}`}
        aria-current={active ? 'true' : undefined}
        onClick={() => onFilter(f)}
      >
        <Icon name={icon} />
        <span className="ipl-nav__label" title={label}>
          {label}
        </span>
        <span className="ipl-nav__count">{count}</span>
      </button>
    );
  };
  return (
    <nav className="ipl-nav" aria-label={t('title')}>
      <div className="ipl-nav__scroll">
        {entry({ kind: 'all' }, t('filter_all'), interiors.length, 'buildings')}
        {entry({ kind: 'modified' }, t('filter_modified'), modified, 'check')}
        <div className="ipl-nav__sep" role="separator" />
        {families.map((f) => entry({ kind: 'family', id: f.id }, familyName(t, f.id), f.count, familyIcon(f.id), f.usable === 0))}
      </div>
      <div className="ipl-nav__foot">
        <Button variant="ghost" size="sm" icon="arrow-counter-clockwise" disabled={modified === 0} onClick={onResetAll}>
          {t('reset_all')}
        </Button>
      </div>
    </nav>
  );
}

/** Interiors of the filter that match the search (name, id or family; accents and case ignored). */
export function useVisibleInteriors(interiors: InteriorSummary[], filter: Filter, query: string): InteriorSummary[] {
  const t = useT();
  // folded search text of each interior, built once per list and language (not on every key typed)
  const haystack = useMemo(
    () => new Map(interiors.map((it) => [it.id, fold(`${interiorName(t, it)} ${it.id} ${familyName(t, it.family)}`)])),
    [interiors, t],
  );
  return useMemo(() => {
    const q = fold(query.trim());
    return interiors.filter((it) => {
      if (filter.kind === 'modified' && !it.modified) return false;
      if (filter.kind === 'family' && it.family !== filter.id) return false;
      return !q || (haystack.get(it.id) ?? '').includes(q);
    });
  }, [interiors, haystack, filter, query]);
}

/** Accent dot of a modified interior, before its name (the word is read by screen readers and shown as a tooltip). */
export function ModifiedDot() {
  const t = useT();
  return (
    <span className="ipl-dot" title={t('state_modified')}>
      <span className="dd-sr">{t('state_modified')}</span>
    </span>
  );
}

/** One state pill: Indisponible (reason as tooltip) / Actif / Éteint. « Modifié » is the dot before the name. */
export function StateChips({ it }: { it: InteriorSummary }) {
  const t = useT();
  return (
    <span className="ipl-chips">
      {!it.available ? (
        <span className="dd-chip dd-chip--unavailable" title={reasonText(t, it)}>
          {t('state_unavailable')}
        </span>
      ) : it.enabled ? (
        <span className="dd-chip dd-chip--on">{t('state_on')}</span>
      ) : (
        <span className="dd-chip">{t('state_off')}</span>
      )}
    </span>
  );
}

/** Small line under a name: the update (dlc.<id>) when the texts have it, else the family. */
export function subtitle(t: ReturnType<typeof useT>, it: Pick<InteriorSummary, 'dlc' | 'family'>): string {
  return t.opt(`dlc.${it.dlc}`) || familyName(t, it.family);
}

const Row = memo(function Row({ it, selected, flash, onSelect }: { it: InteriorSummary; selected: boolean; flash: boolean; onSelect: (id: string) => void }) {
  const t = useT();
  const name = interiorName(t, it);
  return (
    <li className="ipl-list__item">
      <button
        type="button"
        data-id={it.id}
        className={`ipl-row${selected ? ' is-selected' : ''}${flash ? ' is-flash' : ''}${it.available ? '' : ' is-unavailable'}`}
        aria-current={selected ? 'true' : undefined}
        onClick={() => onSelect(it.id)}
      >
        <GamePicture refs={[photoCover(it.id), it.picture]} family={it.family} size="thumb" lazy />
        <span className="ipl-row__text">
          <span className="ipl-row__name">
            {it.modified && <ModifiedDot />}
            {name}
          </span>
          <span className="ipl-row__meta">{subtitle(t, it)}</span>
        </span>
        <StateChips it={it} />
      </button>
    </li>
  );
});

export function InteriorList({
  items,
  selectedId,
  flashId,
  query,
  filter,
  onSelect,
  onClearSearch,
}: {
  items: InteriorSummary[];
  selectedId: string | null;
  /** row brought into view and lit a moment (click on « Tu es ici ») */
  flashId: string | null;
  query: string;
  filter: Filter;
  onSelect: (id: string) => void;
  onClearSearch: () => void;
}) {
  const t = useT();
  const list = useRef<HTMLUListElement>(null);
  useEffect(() => {
    if (!flashId) return;
    const row = list.current?.querySelector<HTMLElement>(`[data-id="${CSS.escape(flashId)}"]`);
    row?.scrollIntoView({ block: 'center' });
  }, [flashId]);
  if (!items.length) {
    const text = query.trim() ? t('search_empty', query.trim()) : filter.kind === 'modified' ? t('modified_empty') : t('search_empty', '');
    return (
      <div className="ipl-list__empty" role="status">
        <Icon name="magnifying-glass" />
        <p>{text}</p>
        {query.trim() && (
          <Button variant="secondary" icon="x" onClick={onClearSearch}>
            {t('search_clear')}
          </Button>
        )}
      </div>
    );
  }
  return (
    <ul ref={list} className="ipl-list" aria-label={t('title')}>
      {items.map((it) => (
        <Row key={it.id} it={it} selected={it.id === selectedId} flash={it.id === flashId} onSelect={onSelect} />
      ))}
    </ul>
  );
}
