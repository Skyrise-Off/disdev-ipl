---
title: "Sandy Shores trailer park"
parent: "Base game world"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/world.html"
permalink: "/da/places/sandy-shores-trailer-park.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Sandy Shores trailer park

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.state.trailerpark/1-full.webp' | relative_url }}" alt="Sandy Shores trailer park, skærmbillede fra spillet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.state.trailerpark/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.state.trailerpark/2-card.webp' | relative_url }}" alt="Sandy Shores trailer park, visning 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.state.trailerpark/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.state.trailerpark/3-card.webp' | relative_url }}" alt="Sandy Shores trailer park, visning 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skærmbilleder fra spillet af DisDev. Spilindhold © Rockstar Games / Take-Two Interactive. Disse billeder er ikke under MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del af »Base game« (Base game world).</p>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(50.2, 3743.9, 40.9)</code><button type="button" class="vcopy" data-copy="vector3(50.2, 3743.9, 40.9)" data-done="Kopieret" aria-label="Kopiér vector3(50.2, 3743.9, 40.9)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Indgangspunkt</dt> <dd><span class="dd-code"><code>vector4(50.2, 3743.9, 40.9, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(50.2, 3743.9, 40.9, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(50.2, 3743.9, 40.9, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ikke registreret endnu: denne vector4 bruger heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.state.trailerpark</code><button type="button" class="vcopy" data-copy="world.state.trailerpark" data-done="Kopieret" aria-label="Kopiér world.state.trailerpark" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Hvad du kan ændre {#change}

### Slå til eller fra

Indlæses som standard: Nej.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.state.trailerpark', true)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.state.trailerpark', true)" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetEnabled('world.state.trailerpark', true)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Hver knap kopierer en komplet linje, der virker for sig selv (serverscript, samme valg som i config.lua). Det komplette eksempel nedenfor samler det hele.

### Stil

<div class="dd-style-cards"><div class="dd-style-card"><img src="{{ '/assets/images/places/world.state.trailerpark/1-card.webp' | relative_url }}" alt="Sandy Shores trailer park, stil Normal, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Normal <span class="dd-tag">standard</span></span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.state.trailerpark', { style = 'normal' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('world.state.trailerpark', { style = 'normal' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/world.state.trailerpark/4-card.webp' | relative_url }}" alt="Sandy Shores trailer park, stil Destroyed, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Destroyed</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.state.trailerpark', { style = 'destroyed' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('world.state.trailerpark', { style = 'destroyed' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div></div>

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
Config.Interiors['world.state.trailerpark'] = {
    style = 'normal', -- Stil: Normal / Destroyed
}

-- server: samme valg for alle spillere, beholdes efter en genstart
exports['disdev-ipl']:SetStyle('world.state.trailerpark', { style = 'normal' })
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>world</code></dd> </div><div><dt>DLC-pakke</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Laveste build</dt> <dd><code>1</code></dd> </div><div><dt>Indlæses som standard</dt> <dd>Nej</dd> </div><div><dt>Kan slås fra</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">ikke registreret (ingen MLO-kontrol for denne interiør)</span></dd> </div><div><dt>Radius</dt> <dd><code>150</code></dd> </div><div><dt>Kontrolleret i spillet</dt> <dd><span class="muted">Ikke testet i spillet endnu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">findes ikke i bob74_ipl</span></dd> </div></dl>

**Stilarter**

| Stil | IPL'er |
|---|---|
| <code>normal</code> <span class="dd-tag">standard</span> | <code>trailerparkA_grp1</code> <code>trailerparkB_grp1</code> <code>trailerparkC_grp1</code> <code>trailerparkD_grp1</code> <code>trailerparkE_grp1</code> <code>occl_trailerA_grp1</code> <code>occl_trailerB_grp1</code> <code>occl_trailerC_grp1</code> <code>occl_trailerD_grp1</code> <code>occl_trailerE_grp1</code> |
| <code>destroyed</code> | <code>trailerparkA_grp2</code> <code>trailerparkB_grp2</code> <code>trailerparkC_grp2</code> <code>trailerparkD_grp2</code> <code>trailerparkE_grp2</code> |

- Noter: Not in bob74. S5 building_controller (the states the story missions set; state 0 = the map before the mission). Off by default: turn it on to show one state; the first style is the map as the game shows it before the mission. Buildings 38-47 of the table. The meth trailer of the same mission (methtrailer_grp1..3) is left to world.fix.misc, which loads methtrailer_grp1.
- Kilder: <code>S1</code> <code>S5:building_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Sandy%20Shores%20trailer%20park" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
