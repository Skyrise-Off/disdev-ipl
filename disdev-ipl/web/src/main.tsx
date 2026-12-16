/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import App from './App';
import { watchTyping } from './lib/typing';
import './styles/fonts.css';
import './styles/tokens.css';
import './styles/components.css';
import './styles/menu.css';
import './styles/panel.css';

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>,
);
watchTyping();
// browser only (npm run dev): fake Lua side with the real catalogue and texts; never in the build
if (import.meta.env.DEV) void import('./dev/mock').then((m) => m.startMock());
