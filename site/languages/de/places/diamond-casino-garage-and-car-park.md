---
title: "Diamond Casino garage and car park"
parent: "Diamond Casino"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/casino.html"
permalink: "/de/places/diamond-casino-garage-and-car-park.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Diamond Casino garage and car park

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casino.garage.main/1-full.webp' | relative_url }}" alt="Diamond Casino garage and car park, Bildschirmfoto aus dem Spiel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casino.garage.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casino.garage.main/2-card.webp' | relative_url }}" alt="Diamond Casino garage and car park, Ansicht 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/casino.garage.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casino.garage.main/3-card.webp' | relative_url }}" alt="Diamond Casino garage and car park, Ansicht 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Spiel-Screenshots von DisDev. Spielinhalte © Rockstar Games / Take-Two Interactive. Diese Bilder stehen nicht unter der MIT-Lizenz.</figcaption></figure>

<p class="dd-place-sentence">Teil von „The Diamond Casino &amp; Resort“ (Diamond Casino).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(1100.0, 220.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(1100.0, 220.0, -50.0)" data-done="Kopiert" aria-label="Kopieren vector3(1100.0, 220.0, -50.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(1100.0, 220.0, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1100.0, 220.0, -50.0, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(1100.0, 220.0, -50.0, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">noch nicht erfasst: dieser vector4 nutzt Heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casino.garage.main</code><button type="button" class="vcopy" data-copy="casino.garage.main" data-done="Kopiert" aria-label="Kopieren casino.garage.main" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

Hier gibt es nichts einzustellen außer An und Aus.

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casino.garage.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casino.garage.main', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('casino.garage.main', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['casino.garage.main'] = {
    -- hier ist nichts auszuwählen, nur An oder Aus
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('casino.garage.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>mpvinewood</code> <span class="muted">The Diamond Casino &amp; Resort</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>2060</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Ja</dd> </div><div><dt>Abschaltbar</dt> <dd>Ja</dd> </div><div><dt>Archetyp</dt> <dd><span class="muted">nicht erfasst (keine MLO-Prüfung für dieses Interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>120</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDiamondCasinoObject</code></dd> </div></dl>

**IPLs**

- Immer geladen: <code>vw_casino_garage</code> <code>vw_casino_carpark</code>

- Quellen: <code>S1</code> <code>S6:bob74_ipl/dlc_casino/casino</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20garage%20and%20car%20park" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
