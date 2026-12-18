---
title: "Maze Bank Arena interior"
parent: "Base game world"
grand_parent: "Plekken"
nav_exclude: true
nav_url: "/nl/interiors/world.html"
permalink: "/nl/places/maze-bank-arena-interior.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Maze Bank Arena interior

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.stadium/1-full.webp' | relative_url }}" alt="Maze Bank Arena interior, schermafbeelding uit het spel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.stadium/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.stadium/2-card.webp' | relative_url }}" alt="Maze Bank Arena interior, beeld 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.stadium/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.stadium/3-card.webp' | relative_url }}" alt="Maze Bank Arena interior, beeld 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermafbeeldingen van het spel door DisDev. Spelinhoud © Rockstar Games / Take-Two Interactive. Deze afbeeldingen vallen niet onder de MIT-licentie.</figcaption></figure>

<p class="dd-place-sentence">Onderdeel van &quot;Base game&quot; (Base game world).</p>

<p class="dd-warn-small">Nog niet getest in het spel. De gegevens komen uit de spelbestanden en uit bob74_ipl: probeer het eerst op een testserver.</p>

## Waar het is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coördinaten</dt> <dd><span class="dd-code"><code>vector3(-257.98, -2024.03, 29.15)</code><button type="button" class="vcopy" data-copy="vector3(-257.98, -2024.03, 29.15)" data-done="Gekopieerd" aria-label="Kopiëren vector3(-257.98, -2024.03, 29.15)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingangspunt</dt> <dd><span class="dd-code"><code>vector4(-248.49, -2010.51, 34.57, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-248.49, -2010.51, 34.57, 0.0)" data-done="Gekopieerd" aria-label="Kopiëren vector4(-248.49, -2010.51, 34.57, 0.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidaatpunt uit de spelbestanden, nog niet in het spel gemeten</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.stadium</code><button type="button" class="vcopy" data-copy="world.fix.stadium" data-done="Gekopieerd" aria-label="Kopiëren world.fix.stadium" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Wat je kunt wijzigen {#change}

Hier valt niets in te stellen, behalve aan of uit zetten.

### Aan of uit zetten

Standaard geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.stadium', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.stadium', false)" data-done="Gekopieerd" aria-label="Kopiëren exports['disdev-ipl']:SetEnabled('world.fix.stadium', false)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Volledig voorbeeld {#example}

```lua
-- config.lua: jouw keuzes, bij elke start toegepast
Config.Interiors['world.fix.stadium'] = {
    -- hier valt niets te kiezen, alleen aan of uit
}

-- server: dezelfde keuzes voor elke speler, bewaard na een herstart
exports['disdev-ipl']:SetEnabled('world.fix.stadium', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groep</dt> <dd><code>world</code></dd> </div><div><dt>DLC-pakket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimale build</dt> <dd><code>1</code></dd> </div><div><dt>Standaard geladen</dt> <dd>Ja</dd> </div><div><dt>Kan worden uitgezet</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>v_stadium</code></dd> </div><div><dt>Straal</dt> <dd><code>150</code></dd> </div><div><dt>In de game gecontroleerd</dt> <dd><span class="muted">Nog niet getest in de game</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">door bob74_ipl geladen zonder export (gtav/base.lua)</span></dd> </div></dl>

**IPLs**

- Altijd geladen: <code>sp1_10_real_interior</code> <code>sp1_10_real_interior_lod</code>

- Bronnen: <code>S1</code> <code>S2</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Maze%20Bank%20Arena%20interior" target="_blank" rel="noopener">Afbeeldingen op de GTA Wiki</a>

</details>
