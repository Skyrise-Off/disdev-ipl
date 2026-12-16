/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */

import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

// base './': FiveM loads the page from nui://disdev-ipl/web/build/
export default defineConfig({
  plugins: [react()],
  base: './',
  // the browser mock (src/dev, npm run dev only) reads the real catalogue and texts of the resource
  server: { fs: { allow: ['..'] } },
  build: {
    outDir: 'build',
    emptyOutDir: true,
    sourcemap: false,
    // FiveM NUI = CEF 103 (Chrome 103): esbuild lowers the syntax it can, the CSS avoids the rest
    target: 'chrome103',
    cssTarget: 'chrome103',
  },
});
