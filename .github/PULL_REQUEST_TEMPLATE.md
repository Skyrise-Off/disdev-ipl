## What this changes

## Checks

- [ ] `node tools/check.mjs` passes (catalogue, entity sets, offline tests)
- [ ] Catalogue changes: facts only (names, coordinates), with their source in `sources`; no file of the game added
- [ ] Site changes: `node tools/site/build.js` then `node tools/site/check-links.js` gives 0 problem
- [ ] Tested in game (say on which build), or "not tested in game"
