---
title: "Hibakereső eszköz"
icon: "target"
nav_order: 9
permalink: "/hu/debug-tool.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Hibakereső eszköz

Egy kis játékbeli eszköz a belső terek ellenőrzéséhez: melyik belső térben vagy, mely entity setek aktívak, és egy teleport a katalógus egyik belső teréből a következőbe. Alapból ki van kapcsolva, és kikapcsolva semmibe sem kerül: a parancs csak azt válaszolja, hogy ki van kapcsolva, és egyetlen szál sem fut.

## Bekapcsolás

A `server.cfg`-ben, vagy a szerverkonzolban (a `setr` elküldi az értéket a játékosoknak):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Kikapcsolás: `setr disdev_ipl_debug false`. Éles szerveren tartsd kikapcsolva: bármelyik játékos használhatná a teleportot.

## Parancsok

| Parancs | Mit csinál |
|---|---|
| `/ipldebug` | Megjeleníti vagy elrejti a panelt. |
| `/ipldebug next` | A katalógus következő, a buildeden elérhető belső terébe teleportál. |
| `/ipldebug prev` | Az előzőbe teleportál. |
| `/ipldebug tp <id>` | Egy adott belső térbe teleportál, például `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Kiírja annak a helyszínnek az `entry` sorát, ahol állsz, a pozícióddal és irányoddal, hogy rögzíthesd a belépési pontját. |
| `/ipldebug find <model> [radius]` | Az F8 konzolba kiírja az adott modell legközelebbi térképobjektumának `hideModel:` és `object:` címkéit (alapértelmezett sugár 30 m, legfeljebb 200 m). Csak objektumok (ajtók, propok), nem rögzített épületek. |
| `/ipldebug dump` | A szerverkonzolra küldi a körülötted lévő minden helyszín állapotát úgy, ahogy a játék látja: belsők, entity setek, IPL-ek, timecycle-ök, objektumok. |
| `/ipldebug pictures [family]` | Ellenőrzi a menü minden képét, majd megnyit egy nézegetőt. Újra beírva: bezárja. |

A teleport a helyszín mért belépési pontjára visz; ha nincs, a játék fájljaiból vett jelölt pontra, ha alatta padló van; egyébként a koordinátáinál talált padlóra.

## A panel

- játék build és platform (Legacy vagy Enhanced);
- `outside` a pozíciódal, vagy a belső tér handle-je és névhash-e;
- a katalógus azonosítója és neve, vagy `not in the catalogue`;
- a várt archetype, `DIFFERENT (custom MLO?)` jelzéssel, ha az itt talált belső tér nem a játék eredetije;
- a belső tér most aktív entity setjei;
- a jelenlegi stílus és árnyalat, és hogy a belső tér készen áll-e.

## Hiba jelentése

Lyukat találtál a padlón, üres vagy sötét belső teret, vagy hibás alapstílust? Nyiss egy issue-t a [GitHubon](https://github.com/Skyrise-Off/disdev-ipl/issues) az azonosítóval, a játék buildeddel és azzal, amit a panel mutat.
