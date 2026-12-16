---
title: "Money Fronts map fixes and additions"
parent: "Money Fronts"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/moneyfronts.html"
permalink: "/de/places/money-fronts-map-fixes-and-additions.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Money Fronts map fixes and additions

<div class="dd-place-head"><p class="dd-place-sentence">Teil von „Money Fronts“ (Money Fronts).</p></div>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt><dd><span class="dd-code"><code>vector3(928.5667, 1634.6355, 34.8689)</code><button type="button" class="vcopy" data-copy="vector3(928.5667, 1634.6355, 34.8689)" data-done="Kopiert" aria-label="Kopieren vector3(928.5667, 1634.6355, 34.8689)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Eingangspunkt</dt><dd><span class="dd-code"><code>vector4(928.5667, 1634.6355, 34.8689, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(928.5667, 1634.6355, 34.8689, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(928.5667, 1634.6355, 34.8689, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">noch nicht erfasst: dieser vector4 nutzt Heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>moneyfronts.fix.base</code><button type="button" class="vcopy" data-copy="moneyfronts.fix.base" data-done="Kopiert" aria-label="Kopieren moneyfronts.fix.base" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Was Sie ändern können {#change}

Hier gibt es nichts einzustellen außer An und Aus.

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['moneyfronts.fix.base'] = {
    -- hier ist nichts auszuwählen, nur An oder Aus
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt><dd><code>world</code></dd></div><div><dt>DLC-Paket</dt><dd><code>mp2025_01</code> <span class="muted">Money Fronts</span></dd></div><div><dt>Minimaler Build</dt><dd><code>3570</code></dd></div><div><dt>Standardmäßig geladen</dt><dd>Ja</dd></div><div><dt>Abschaltbar</dt><dd>Ja</dd></div><div><dt>Archetyp</dt><dd><span class="muted">nicht erfasst (keine MLO-Prüfung für dieses Interior)</span></dd></div><div><dt>Radius</dt><dd><code>60</code></dd></div><div><dt>Im Spiel geprüft</dt><dd><span class="muted">Noch nicht im Spiel getestet</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">von bob74_ipl ohne Export geladen (dlc_money/base.lua)</span></dd></div></dl>

**IPLs**

- Immer geladen: <code>m25_1_legacy_fixes</code> <code>m25_1_bobcat</code> <code>m25_1_garage</code> <code>m25_1_quikpharma</code>

- Hinweise: IPLs spread over the map; coords = m25_1_legacy_fixes centre (site only). m25_1_mp2025_01_additions removed (in no dump and no game script): the other IPLs S5 building_controller loads with the legacy fixes (car wash, heli tours, Smoke on the Water) belong to moneyfronts.carwash.main and moneyfronts.office.main (option exteriors).
- Quellen: <code>S1</code> <code>S5:building_controller</code> <code>S6:bob74_ipl/dlc_money/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Money%20Fronts%20map%20fixes%20and%20additions" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
