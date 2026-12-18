---
title: "FIB building lobby"
parent: "Base game world"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/world.html"
permalink: "/de/places/fib-building-lobby.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FIB building lobby

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.fiblobby/1-full.webp' | relative_url }}" alt="FIB building lobby, Bildschirmfoto aus dem Spiel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.fiblobby/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.fiblobby/2-card.webp' | relative_url }}" alt="FIB building lobby, Ansicht 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.fiblobby/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.fiblobby/3-card.webp' | relative_url }}" alt="FIB building lobby, Ansicht 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Spiel-Screenshots von DisDev. Spielinhalte © Rockstar Games / Take-Two Interactive. Diese Bilder stehen nicht unter der MIT-Lizenz.</figcaption></figure>

<p class="dd-place-sentence">Teil von „Base game“ (Base game world).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(130.85, -750.06, 48.28)</code><button type="button" class="vcopy" data-copy="vector3(130.85, -750.06, 48.28)" data-done="Kopiert" aria-label="Kopieren vector3(130.85, -750.06, 48.28)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(136.13, -761.63, 45.75, 168.2)</code><button type="button" class="vcopy" data-copy="vector4(136.13, -761.63, 45.75, 168.2)" data-done="Kopiert" aria-label="Kopieren vector4(136.13, -761.63, 45.75, 168.2)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">Kandidatenpunkt aus den Spieldateien, noch nicht im Spiel gemessen</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.fiblobby</code><button type="button" class="vcopy" data-copy="world.fix.fiblobby" data-done="Kopiert" aria-label="Kopieren world.fix.fiblobby" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

Hier gibt es nichts einzustellen außer An und Aus.

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.fiblobby', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.fiblobby', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('world.fix.fiblobby', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['world.fix.fiblobby'] = {
    -- hier ist nichts auszuwählen, nur An oder Aus
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('world.fix.fiblobby', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>world</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>1</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Ja</dd> </div><div><dt>Abschaltbar</dt> <dd>Ja</dd> </div><div><dt>Archetyp</dt> <dd><code>v_office_lobby</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">von bob74_ipl ohne Export geladen (gtav/base.lua)</span></dd> </div></dl>

**IPLs**

- Immer geladen: <code>FIBlobby</code>

- Quellen: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=FIB%20building%20lobby" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
