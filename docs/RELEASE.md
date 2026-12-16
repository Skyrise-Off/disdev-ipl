# Release checklist

How a version of disdev-ipl is published on GitHub. The zip of a release is built by `tools/release.mjs`, never by
hand: the in-game menu page (`disdev-ipl/web/build`) is **git-ignored**, so a zip made from the repository files
(or GitHub's "Source code" archive) has no menu and `/ipl` opens a blank page.

1. Version: `version(...)` in `disdev-ipl/fxmanifest.lua` and the `CHANGELOG.md` entry (date, no "unreleased").
2. Factory settings: `disdev-ipl/config.lua` is the committed one (no in-game test value left). The tool refuses a
   working copy with uncommitted changes in `disdev-ipl/`.
3. Checks: `node tools/check.mjs` (catalogue, game scripts, offline Lua tests) and, in `disdev-ipl/web`,
   `npm test`.
4. Zip: `node tools/release.mjs`. It runs `npm ci` and `npm run build` in `disdev-ipl/web`, refuses a build with
   source maps, and writes `dist/disdev-ipl-<version>.zip` with one folder `disdev-ipl/`:
   - the resource (`fxmanifest.lua`, `config.lua`, `client/`, `server/`, `shared/`, `data/`, `locales/`,
     `README.md`, `CHANGELOG.md`, `LICENSE`);
   - **`web/build/`** (the menu page, minified: `index.html` + `assets/`);
   - `THIRD-PARTY-NOTICES.md` (Inter is shipped in the page: the SIL OFL 1.1 asks for its notice with the font).
   Not shipped: `web/src`, `web/node_modules`, the tests, the tools, the site.
5. Check the zip: it holds `disdev-ipl/web/build/index.html`; drop the folder on a clean server, `ensure disdev-ipl`,
   `/ipl` opens the menu, no error in the console.
6. Tag `vX.Y.Z`, GitHub release with the CHANGELOG entry, attach `dist/disdev-ipl-<version>.zip`.

## Release status of 1.0.0 (change here, once)

Until the first in-game check is done, the release is marked "Not tested in game yet" and "unreleased". When the check
is done and the release is ready, run **one command** with the release date:

```bash
node tools/release-status.mjs 2026-MM-DD     # add --dry-run to only list the files
node tools/site/build.js
node tools/check.mjs
```

It removes the notice from `README.md`, `README.fr.md` and the text of the release `dist/release-notes-1.0.0.md`
(between `release-status:start` and `release-status:end`),
removes the notice at the top of the home, installation and menu pages of the site in the 14 languages
(`tools/site/i18n/<lang>/`), and writes the date in the CHANGELOG. The line "Not tested in game yet" of each interior
page comes from `verified` in the catalogue and is changed place by place, only for what was really checked.
The "Known limits" section of the READMEs also holds a marked "Not tested in game yet" line (removed by the same
command) and a "Performance is not measured" line: reword that one by hand once the resource monitor figures are
measured in game.
