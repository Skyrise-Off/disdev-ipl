/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */

import { createContext, useContext } from 'react';

export type Locales = Record<string, string>;

/** Same format as string.format: %s, %d, %i in order, %% = %. */
export function formatLocale(template: string, args: (string | number)[]): string {
  let i = 0;
  return template.replace(/%%|%[sdi]/g, (m) => {
    if (m === '%%') return '%';
    const value = args[i++];
    if (value === undefined) return '';
    if (m !== '%s' && typeof value === 'number') return String(Math.trunc(value));
    return String(value);
  });
}

export interface Translator {
  /** Text of key, or the key itself when the locales do not have it (shows the gap while developing). */
  (key: string, ...args: (string | number)[]): string;
  /** Text of key, or '' when absent (labels with a fallback). */
  opt: (key: string, ...args: (string | number)[]) => string;
}

export function makeTranslator(locales: Locales): Translator {
  const t = ((key: string, ...args: (string | number)[]) => {
    const text = locales[key];
    return text === undefined ? key : formatLocale(text, args);
  }) as Translator;
  t.opt = (key, ...args) => {
    const text = locales[key];
    return text === undefined ? '' : formatLocale(text, args);
  };
  return t;
}

export const LocaleContext = createContext<Translator>(makeTranslator({}));
export const useT = (): Translator => useContext(LocaleContext);
