/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useState, type HTMLAttributes, type RefObject } from 'react';
import { Icon, IconButton } from '../ui';
import { useT } from '../lib/locale';
import { interiorName } from '../lib/labels';
import type { InteriorSummary } from '../types';

/** Header of the menu (it moves the menu): title, « Tu es ici », search, close. */
export function MenuHeader({
  status,
  place,
  onPlace,
  query,
  onQuery,
  onClearSearch,
  searchRef,
  handle,
  onMoveReset,
  onClose,
}: {
  status: string;
  /** place where the player stands */
  place: InteriorSummary | null;
  onPlace: (id: string) => void;
  query: string;
  onQuery: (query: string) => void;
  onClearSearch: () => void;
  searchRef: RefObject<HTMLInputElement | null>;
  handle: HTMLAttributes<HTMLElement>;
  /** back to the usual position (null = the menu was not moved) */
  onMoveReset: (() => void) | null;
  onClose: () => void;
}) {
  const t = useT();
  const [searchFocus, setSearchFocus] = useState(true);
  return (
    <header className="ipl-head" title={t('move_hint')} {...handle}>
      <div className="ipl-head__titles">
        <h1 id="ipl-title" className="ipl-head__title">
          {t('title')}
        </h1>
        <p className="ipl-head__status">{status}</p>
      </div>
      {/* the free room of the header goes to « Tu es ici » (pushed right, cut only when it has to) */}
      <div className="ipl-here-slot">
        {place && (
          <button
            type="button"
            className="ipl-here"
            onMouseEnter={(e) => {
              // full name as tooltip only when the chip is cut
              const text = e.currentTarget.lastElementChild as HTMLElement | null;
              e.currentTarget.title = text && text.scrollWidth > text.clientWidth ? (text.textContent ?? '') : '';
            }}
            onClick={() => onPlace(place.id)}
          >
            <Icon name="map-pin" />
            <span className="ipl-here__text">{t('here_chip', interiorName(t, place))}</span>
          </button>
        )}
      </div>
      <label className={`dd-field ipl-search${searchFocus ? ' is-focus' : ''}`}>
        <Icon name="magnifying-glass" />
        <span className="dd-sr">{t('search_placeholder')}</span>
        <input
          ref={searchRef}
          type="search"
          autoFocus
          value={query}
          placeholder={t('search_placeholder')}
          spellCheck={false}
          onChange={(e) => onQuery(e.target.value)}
          onFocus={() => setSearchFocus(true)}
          onBlur={() => setSearchFocus(false)}
        />
        {query && <IconButton icon="x" label={t('search_clear')} className="ipl-search__clear" onClick={onClearSearch} />}
      </label>
      {onMoveReset && <IconButton icon="arrow-u-up-left" label={t('move_reset')} onClick={onMoveReset} />}
      <IconButton icon="x" label={t('close')} onClick={onClose} />
    </header>
  );
}
