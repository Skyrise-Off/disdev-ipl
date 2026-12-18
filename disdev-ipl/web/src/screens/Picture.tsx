/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useEffect, useRef } from 'react';
import { Icon } from '../ui';
import { usePictureRef } from '../lib/pictures';
import { useSeen } from '../lib/useInView';
import { familyIcon } from '../families';

/**
 * Game picture with its fallback: the first reference that loads, else a neutral card (family icon, and on the big
 * picture the name of the place + « no picture in the game »). Never a broken image, never the picture of another
 * place.
 */
export function GamePicture({
  refs,
  family,
  size,
  title,
  noPictureText,
  lazy = false,
  onShown,
}: {
  refs: (string | null | undefined)[];
  family: string;
  /** hero: big picture of the detail; thumb: list row; card: style card; row: style row of the panel; opt: option / variant / tint thumbnail; peek: hovered thumbnail shown larger beside the panel */
  size: 'hero' | 'thumb' | 'card' | 'row' | 'opt' | 'peek';
  title?: string;
  noPictureText?: string;
  lazy?: boolean;
  /** told whether a game picture is shown and which reference (caption of the big picture) */
  onShown?: (shown: boolean, ref: string | null) => void;
}) {
  const box = useRef<HTMLDivElement>(null);
  const seen = useSeen(box, lazy);
  const { url, ref } = usePictureRef(refs, { active: !lazy || seen, keepStale: size === 'hero' || size === 'peek', big: size === 'hero' || size === 'peek' });
  const shown = typeof url === 'string';
  const known = url !== undefined;
  useEffect(() => {
    if (known) onShown?.(shown, shown ? ref : null);
  }, [known, shown, ref, onShown]);
  return (
    <div ref={box} className={`ipl-pic ipl-pic--${size}${shown ? ' has-img' : ''}`}>
      {shown ? (
        <img src={url} alt="" draggable={false} />
      ) : (
        <div className="ipl-pic__none" aria-hidden={size !== 'hero'}>
          {url === undefined && (size === 'hero' || size === 'peek') ? (
            <span className="dd-spinner" />
          ) : (
            <>
              <Icon name={familyIcon(family)} className="ipl-pic__icon" />
              {size === 'hero' && (
                <>
                  {title && <span className="ipl-pic__title">{title}</span>}
                  {noPictureText && <span className="ipl-pic__text">{noPictureText}</span>}
                </>
              )}
            </>
          )}
        </div>
      )}
    </div>
  );
}
