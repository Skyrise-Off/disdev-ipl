/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */

import { useEffect, useRef } from 'react';

declare const GetParentResourceName: (() => string) | undefined;

const resourceName = (): string => (typeof GetParentResourceName === 'function' ? GetParentResourceName() : 'disdev-ipl');

/** True outside FiveM (npm run dev in a browser). */
export const isBrowser = (): boolean => !(window as unknown as { invokeNative?: unknown }).invokeNative;

/**
 * Calls a Lua RegisterNUICallback(name). In the browser (npm run dev) the dev mock answers (src/dev/mock.ts); in a
 * production build outside FiveM it resolves to undefined.
 */
export async function fetchNui<T>(name: string, payload: unknown = {}): Promise<T | undefined> {
  if (isBrowser()) {
    if (import.meta.env.DEV) {
      const mock = await import('../dev/mock');
      return mock.callMock<T>(name, payload);
    }
    return undefined;
  }
  try {
    const response = await fetch(`https://${resourceName()}/${name}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json; charset=UTF-8' },
      body: JSON.stringify(payload ?? {}),
    });
    return (await response.json()) as T;
  } catch {
    return undefined;
  }
}

interface NuiMessage<T> {
  action: string;
  data: T;
}

/** Listens to SendNUIMessage({ action, data }) of the Lua side. */
export function useNuiEvent<T>(action: string, handler: (data: T) => void): void {
  const saved = useRef(handler);
  useEffect(() => {
    saved.current = handler;
  }, [handler]);
  useEffect(() => {
    const listener = (event: MessageEvent<NuiMessage<T>>) => {
      const msg = event.data;
      if (msg && typeof msg === 'object' && msg.action === action) saved.current(msg.data);
    };
    window.addEventListener('message', listener);
    return () => window.removeEventListener('message', listener);
  }, [action]);
}
