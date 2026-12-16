/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import type { SVGProps } from 'react';
import { GLYPHS } from './glyphs.generated';

/** One Phosphor glyph (MIT, regular weight), currentColor; size from CSS (.dd-icon). Decorative unless labelled. */
export function Icon({ name, className, ...props }: { name: string } & Omit<SVGProps<SVGSVGElement>, 'ref'>) {
  const paths = GLYPHS[name] ?? GLYPHS['house'] ?? [];
  return (
    <svg
      viewBox="0 0 256 256"
      fill="currentColor"
      focusable="false"
      aria-hidden="true"
      className={className ? `dd-icon ${className}` : 'dd-icon'}
      {...props}
    >
      {paths.map((d, i) => (
        <path key={i} d={d} />
      ))}
    </svg>
  );
}
