---
title: "Diamond Casino garage and car park"
parent: "Diamond Casino"
grand_parent: "Plekken"
nav_exclude: true
nav_url: "/nl/interiors/casino.html"
permalink: "/nl/places/diamond-casino-garage-and-car-park.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Diamond Casino garage and car park

<div class="dd-place-head"><p class="dd-place-sentence">Onderdeel van &quot;The Diamond Casino &amp; Resort&quot; (Diamond Casino).</p></div>

<p class="dd-warn-small">Nog niet getest in het spel. De gegevens komen uit de spelbestanden en uit bob74_ipl: probeer het eerst op een testserver.</p>

## Waar het is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coördinaten</dt><dd><span class="dd-code"><code>vector3(1100.0, 220.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(1100.0, 220.0, -50.0)" data-done="Gekopieerd" aria-label="Kopiëren vector3(1100.0, 220.0, -50.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Ingangspunt</dt><dd><span class="dd-code"><code>vector4(1100.0, 220.0, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1100.0, 220.0, -50.0, 0.0)" data-done="Gekopieerd" aria-label="Kopiëren vector4(1100.0, 220.0, -50.0, 0.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">nog niet vastgelegd: deze vector4 gebruikt heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>casino.garage.main</code><button type="button" class="vcopy" data-copy="casino.garage.main" data-done="Gekopieerd" aria-label="Kopiëren casino.garage.main" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Wat je kunt wijzigen {#change}

Hier valt niets in te stellen, behalve aan of uit zetten.

### Aan of uit zetten

Standaard geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casino.garage.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casino.garage.main', false)" data-done="Gekopieerd" aria-label="Kopiëren exports['disdev-ipl']:SetEnabled('casino.garage.main', false)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Volledig voorbeeld {#example}

```lua
-- config.lua: jouw keuzes, bij elke start toegepast
Config.Interiors['casino.garage.main'] = {
    -- hier valt niets te kiezen, alleen aan of uit
}

-- server: dezelfde keuzes voor elke speler, bewaard na een herstart
exports['disdev-ipl']:SetEnabled('casino.garage.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groep</dt><dd><code>online</code></dd></div><div><dt>DLC-pakket</dt><dd><code>mpvinewood</code> <span class="muted">The Diamond Casino &amp; Resort</span></dd></div><div><dt>Minimale build</dt><dd><code>2060</code></dd></div><div><dt>Standaard geladen</dt><dd>Ja</dd></div><div><dt>Kan worden uitgezet</dt><dd>Ja</dd></div><div><dt>Archetype</dt><dd><span class="muted">niet vastgelegd (geen MLO-controle voor deze interior)</span></dd></div><div><dt>Straal</dt><dd><code>120</code></dd></div><div><dt>In de game gecontroleerd</dt><dd><span class="muted">Nog niet getest in de game</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetDiamondCasinoObject</code></dd></div></dl>

**IPLs**

- Altijd geladen: <code>vw_casino_garage</code> <code>vw_casino_carpark</code>

- Bronnen: <code>S1</code> <code>S6:bob74_ipl/dlc_casino/casino</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20garage%20and%20car%20park" target="_blank" rel="noopener">Afbeeldingen op de GTA Wiki</a>

</details>
