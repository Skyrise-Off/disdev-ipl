---
title: "The Lost MC yacht"
parent: "Los Santos Summer Special"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/summer.html"
permalink: "/de/places/the-lost-mc-yacht.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Lost MC yacht

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/summer.yacht.lost/1-full.webp' | relative_url }}" alt="The Lost MC yacht, Bildschirmfoto aus dem Spiel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/summer.yacht.lost/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/summer.yacht.lost/2-card.webp' | relative_url }}" alt="The Lost MC yacht, Ansicht 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/summer.yacht.lost/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/summer.yacht.lost/3-card.webp' | relative_url }}" alt="The Lost MC yacht, Ansicht 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Spiel-Screenshots von DisDev. Spielinhalte © Rockstar Games / Take-Two Interactive. Diese Bilder stehen nicht unter der MIT-Lizenz.</figcaption></figure>

<p class="dd-place-sentence">Teil von „Los Santos Summer Special“ (Los Santos Summer Special).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(3622.4673, -4781.03, 9.7116)</code><button type="button" class="vcopy" data-copy="vector3(3622.4673, -4781.03, 9.7116)" data-done="Kopiert" aria-label="Kopieren vector3(3622.4673, -4781.03, 9.7116)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(3635.0, -4781.02, 10.71, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3635.0, -4781.02, 10.71, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(3635.0, -4781.02, 10.71, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">Kandidatenpunkt aus den Spieldateien, noch nicht im Spiel gemessen</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>summer.yacht.lost</code><button type="button" class="vcopy" data-copy="summer.yacht.lost" data-done="Kopiert" aria-label="Kopieren summer.yacht.lost" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

Hier gibt es nichts einzustellen außer An und Aus.

### Ein- oder ausschalten

Standardmäßig geladen: Nein.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('summer.yacht.lost', true)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('summer.yacht.lost', true)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('summer.yacht.lost', true)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['summer.yacht.lost'] = {
    -- hier ist nichts auszuwählen, nur An oder Aus
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('summer.yacht.lost', true)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>mpsum</code> <span class="muted">Los Santos Summer Special</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>2060</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Nein</dd> </div><div><dt>Abschaltbar</dt> <dd>Ja</dd> </div><div><dt>Archetyp</dt> <dd><span class="muted">nicht erfasst (keine MLO-Prüfung für dieses Interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>200</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nicht in bob74_ipl</span></dd> </div></dl>

**IPLs**

- Immer geladen: <code>sum_lost_yacht</code> <code>sum_lost_yacht_int</code>

- Hinweise: Not in bob74. Off by default (mission location). Archetype probably sum_mpapa_yacht (S2), not matched to these coords.
- Quellen: <code>S1</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=The%20Lost%20MC%20yacht" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
