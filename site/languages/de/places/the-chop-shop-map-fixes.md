---
title: "The Chop Shop map fixes"
parent: "The Chop Shop"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/chopshop.html"
permalink: "/de/places/the-chop-shop-map-fixes.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Chop Shop map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Teil von „The Chop Shop“ (The Chop Shop).</p></div>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt><dd><span class="dd-code"><code>vector3(-195.5238, -1514.6427, 25.2062)</code><button type="button" class="vcopy" data-copy="vector3(-195.5238, -1514.6427, 25.2062)" data-done="Kopiert" aria-label="Kopieren vector3(-195.5238, -1514.6427, 25.2062)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Eingangspunkt</dt><dd><span class="dd-code"><code>vector4(-195.5238, -1514.6427, 25.2062, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-195.5238, -1514.6427, 25.2062, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(-195.5238, -1514.6427, 25.2062, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">noch nicht erfasst: dieser vector4 nutzt Heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>chopshop.fix.base</code><button type="button" class="vcopy" data-copy="chopshop.fix.base" data-done="Kopiert" aria-label="Kopieren chopshop.fix.base" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Was Sie ändern können {#change}

Hier gibt es nichts einzustellen außer An und Aus.

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['chopshop.fix.base'] = {
    -- hier ist nichts auszuwählen, nur An oder Aus
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt><dd><code>world</code></dd></div><div><dt>DLC-Paket</dt><dd><code>mp2023_02</code> <span class="muted">The Chop Shop</span></dd></div><div><dt>Minimaler Build</dt><dd><code>3095</code></dd></div><div><dt>Standardmäßig geladen</dt><dd>Ja</dd></div><div><dt>Abschaltbar</dt><dd>Ja</dd></div><div><dt>Archetyp</dt><dd><span class="muted">nicht erfasst (keine MLO-Prüfung für dieses Interior)</span></dd></div><div><dt>Radius</dt><dd><code>60</code></dd></div><div><dt>Im Spiel geprüft</dt><dd><span class="muted">Noch nicht im Spiel getestet</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">von bob74_ipl ohne Export geladen (dlc_chopshop/base.lua)</span></dd></div></dl>

**IPLs**

- Immer geladen: <code>m23_2_acp_collision_fixes_01</code> <code>m23_2_acp_collision_fixes_02</code> <code>m23_2_tug_collision</code> <code>m23_2_hei_yacht_collision_fixes</code> <code>m23_2_vinewood_garage</code>

- Hinweise: IPLs spread over the map (m23_2_acp_collision_fixes_01 is on Cayo Perico); coords = m23_2_legacy_fixes position (site only). m23_2_legacy_fixes and m23_2_submarine_sand exist in S1 but are not loaded by bob74.
- Quellen: <code>S1</code> <code>S6:bob74_ipl/dlc_chopshop/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=The%20Chop%20Shop%20map%20fixes" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
