---
title: "Del Perro pier Ferris wheel (finale)"
parent: "Base game world"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/world.html"
permalink: "/de/places/del-perro-pier-ferris-wheel-finale.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Del Perro pier Ferris wheel (finale)

<figure class="dd-place-photos"><a href="https://gta.fandom.com/wiki/Del_Perro_Pier" target="_blank" rel="noopener" title="Del Perro Pier (GTA Wiki)"><img class="dd-hero-photo" src="https://static.wikia.nocookie.net/gtawiki/images/5/5d/DelPerroPier-GTAV-SatelliteView.jpg/revision/latest/scale-to-width-down/960" alt="" width="960" height="540" decoding="async"></a><figcaption>Bild: GTA Wiki, Artikel Del Perro Pier (CC BY-SA 3.0)</figcaption></figure>

<p class="dd-place-sentence">Teil von „Base game“ (Base game world).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(-1663.97, -1126.74, 29.32)</code><button type="button" class="vcopy" data-copy="vector3(-1663.97, -1126.74, 29.32)" data-done="Kopiert" aria-label="Kopieren vector3(-1663.97, -1126.74, 29.32)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(-1663.97, -1126.74, 29.32, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1663.97, -1126.74, 29.32, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(-1663.97, -1126.74, 29.32, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">noch nicht erfasst: dieser vector4 nutzt Heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.event.ferriswheel</code><button type="button" class="vcopy" data-copy="world.event.ferriswheel" data-done="Kopiert" aria-label="Kopieren world.event.ferriswheel" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

Hier gibt es nichts einzustellen außer An und Aus.

### Ein- oder ausschalten

Standardmäßig geladen: Nein.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.event.ferriswheel', true)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.event.ferriswheel', true)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('world.event.ferriswheel', true)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['world.event.ferriswheel'] = {
    -- hier ist nichts auszuwählen, nur An oder Aus
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('world.event.ferriswheel', true)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>world</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>1</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Nein</dd> </div><div><dt>Abschaltbar</dt> <dd>Ja</dd> </div><div><dt>Archetyp</dt> <dd><span class="muted">nicht erfasst (keine MLO-Prüfung für dieses Interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">von bob74_ipl ohne Export geladen (gtav/base.lua)</span></dd> </div></dl>

**IPLs**

- Immer geladen: <code>ferris_finale_anim</code>

- Hinweise: bob74 loads it with the base fixes; off here (mission state, factory rule: missions and events start off).
- Quellen: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Del%20Perro%20pier%20Ferris%20wheel" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
