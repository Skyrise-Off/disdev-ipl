---
title: "San Andreas Mercenaries map fixes"
parent: "San Andreas Mercenaries"
grand_parent: "Plekken"
nav_exclude: true
nav_url: "/nl/interiors/mercenaries.html"
permalink: "/nl/places/san-andreas-mercenaries-map-fixes.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# San Andreas Mercenaries map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Onderdeel van &quot;San Andreas Mercenaries&quot; (San Andreas Mercenaries).</p></div>

<p class="dd-warn-small">Nog niet getest in het spel. De gegevens komen uit de spelbestanden en uit bob74_ipl: probeer het eerst op een testserver.</p>

## Waar het is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coördinaten</dt><dd><span class="dd-code"><code>vector3(1745.5986, 278.1843, 23.5098)</code><button type="button" class="vcopy" data-copy="vector3(1745.5986, 278.1843, 23.5098)" data-done="Gekopieerd" aria-label="Kopiëren vector3(1745.5986, 278.1843, 23.5098)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Ingangspunt</dt><dd><span class="dd-code"><code>vector4(1745.5986, 278.1843, 23.5098, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1745.5986, 278.1843, 23.5098, 0.0)" data-done="Gekopieerd" aria-label="Kopiëren vector4(1745.5986, 278.1843, 23.5098, 0.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">nog niet vastgelegd: deze vector4 gebruikt heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>mercenaries.fix.legacy</code><button type="button" class="vcopy" data-copy="mercenaries.fix.legacy" data-done="Gekopieerd" aria-label="Kopiëren mercenaries.fix.legacy" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Wat je kunt wijzigen {#change}

Hier valt niets in te stellen, behalve aan of uit zetten.

### Aan of uit zetten

Standaard geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)" data-done="Gekopieerd" aria-label="Kopiëren exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Volledig voorbeeld {#example}

```lua
-- config.lua: jouw keuzes, bij elke start toegepast
Config.Interiors['mercenaries.fix.legacy'] = {
    -- hier valt niets te kiezen, alleen aan of uit
}

-- server: dezelfde keuzes voor elke speler, bewaard na een herstart
exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groep</dt><dd><code>world</code></dd></div><div><dt>DLC-pakket</dt><dd><code>mp2023_01</code> <span class="muted">San Andreas Mercenaries</span></dd></div><div><dt>Minimale build</dt><dd><code>2944</code></dd></div><div><dt>Standaard geladen</dt><dd>Ja</dd></div><div><dt>Kan worden uitgezet</dt><dd>Ja</dd></div><div><dt>Archetype</dt><dd><span class="muted">niet vastgelegd (geen MLO-controle voor deze interior)</span></dd></div><div><dt>Straal</dt><dd><code>60</code></dd></div><div><dt>In de game gecontroleerd</dt><dd><span class="muted">Nog niet getest in de game</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetMercenariesFixesObject</code></dd></div></dl>

**IPLs**

- Altijd geladen: <code>m23_1_legacy_fixes</code>

- Opmerkingen: coords = S1 IPL centre (site and debug only).
- Bronnen: <code>S1</code> <code>S6:bob74_ipl/dlc_mercenaries/fixes</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=San%20Andreas%20Mercenaries%20map%20fixes" target="_blank" rel="noopener">Afbeeldingen op de GTA Wiki</a>

</details>
