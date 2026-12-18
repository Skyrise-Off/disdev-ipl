---
title: "Special cargo warehouse (small)"
parent: "Executive offices"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/executive.html"
permalink: "/de/places/special-cargo-warehouse-small.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Special cargo warehouse (small)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/executive.warehouse.small/1-full.webp' | relative_url }}" alt="Special cargo warehouse (small), Bildschirmfoto aus dem Spiel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/executive.warehouse.small/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/executive.warehouse.small/2-card.webp' | relative_url }}" alt="Special cargo warehouse (small), Ansicht 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/executive.warehouse.small/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/executive.warehouse.small/3-card.webp' | relative_url }}" alt="Special cargo warehouse (small), Ansicht 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Spiel-Screenshots von DisDev. Spielinhalte © Rockstar Games / Take-Two Interactive. Diese Bilder stehen nicht unter der MIT-Lizenz.</figcaption></figure>

<p class="dd-place-sentence">Teil von „Further Adventures in Finance and Felony“ (Executive offices).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(1095.0, -3100.0, -40.0)</code><button type="button" class="vcopy" data-copy="vector3(1095.0, -3100.0, -40.0)" data-done="Kopiert" aria-label="Kopieren vector3(1095.0, -3100.0, -40.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(1094.99, -3101.78, -39.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1094.99, -3101.78, -39.0, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(1094.99, -3101.78, -39.0, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">Kandidatenpunkt aus den Spieldateien, noch nicht im Spiel gemessen</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>executive.warehouse.small</code><button type="button" class="vcopy" data-copy="executive.warehouse.small" data-done="Kopiert" aria-label="Kopieren executive.warehouse.small" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

Hier gibt es nichts einzustellen außer An und Aus.

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['executive.warehouse.small'] = {
    -- hier ist nichts auszuwählen, nur An oder Aus
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>mpexecutive</code> <span class="muted">Further Adventures in Finance and Felony</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>1604</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Ja</dd> </div><div><dt>Abschaltbar</dt> <dd>Ja</dd> </div><div><dt>Archetyp</dt> <dd><code>ex_int_warehouse_s_dlc</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nicht in bob74_ipl</span></dd> </div></dl>

**IPLs**

- Vom Spiel geladener Raum (entfernt beim Ausschalten): <code>ex_exec_warehouse_placement_interior_1_int_warehouse_s_dlc_milo_</code>

- Hinweise: Not in bob74. Listed for the site and the conflict check; entity sets (crate levels) to extract from S5.
- Quellen: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Special%20cargo%20warehouse" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
