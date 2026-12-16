---
title: "Special cargo warehouse (small)"
parent: "Executive offices"
grand_parent: "Plekken"
nav_exclude: true
nav_url: "/nl/interiors/executive.html"
permalink: "/nl/places/special-cargo-warehouse-small.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Special cargo warehouse (small)

<div class="dd-place-head"><p class="dd-place-sentence">Onderdeel van &quot;Further Adventures in Finance and Felony&quot; (Executive offices).</p></div>

<p class="dd-warn-small">Nog niet getest in het spel. De gegevens komen uit de spelbestanden en uit bob74_ipl: probeer het eerst op een testserver.</p>

## Waar het is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coördinaten</dt><dd><span class="dd-code"><code>vector3(1095.0, -3100.0, -40.0)</code><button type="button" class="vcopy" data-copy="vector3(1095.0, -3100.0, -40.0)" data-done="Gekopieerd" aria-label="Kopiëren vector3(1095.0, -3100.0, -40.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Ingangspunt</dt><dd><span class="dd-code"><code>vector4(1094.99, -3101.78, -39.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1094.99, -3101.78, -39.0, 0.0)" data-done="Gekopieerd" aria-label="Kopiëren vector4(1094.99, -3101.78, -39.0, 0.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidaatpunt uit de spelbestanden, nog niet in het spel gemeten</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>executive.warehouse.small</code><button type="button" class="vcopy" data-copy="executive.warehouse.small" data-done="Gekopieerd" aria-label="Kopiëren executive.warehouse.small" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Wat je kunt wijzigen {#change}

Hier valt niets in te stellen, behalve aan of uit zetten.

### Aan of uit zetten

Standaard geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)" data-done="Gekopieerd" aria-label="Kopiëren exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Volledig voorbeeld {#example}

```lua
-- config.lua: jouw keuzes, bij elke start toegepast
Config.Interiors['executive.warehouse.small'] = {
    -- hier valt niets te kiezen, alleen aan of uit
}

-- server: dezelfde keuzes voor elke speler, bewaard na een herstart
exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groep</dt><dd><code>online</code></dd></div><div><dt>DLC-pakket</dt><dd><code>mpexecutive</code> <span class="muted">Further Adventures in Finance and Felony</span></dd></div><div><dt>Minimale build</dt><dd><code>1604</code></dd></div><div><dt>Standaard geladen</dt><dd>Ja</dd></div><div><dt>Kan worden uitgezet</dt><dd>Ja</dd></div><div><dt>Archetype</dt><dd><code>ex_int_warehouse_s_dlc</code></dd></div><div><dt>Straal</dt><dd><code>60</code></dd></div><div><dt>In de game gecontroleerd</dt><dd><span class="muted">Nog niet getest in de game</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">niet in bob74_ipl</span></dd></div></dl>

**IPLs**

- Ruimte geladen door het spel (verwijderd bij uitschakelen): <code>ex_exec_warehouse_placement_interior_1_int_warehouse_s_dlc_milo_</code>

- Opmerkingen: Not in bob74. Listed for the site and the conflict check; entity sets (crate levels) to extract from S5.
- Bronnen: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Special%20cargo%20warehouse" target="_blank" rel="noopener">Afbeeldingen op de GTA Wiki</a>

</details>
