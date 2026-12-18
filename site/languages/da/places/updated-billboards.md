---
title: "Updated billboards"
parent: "Base game world"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/world.html"
permalink: "/da/places/updated-billboards.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Updated billboards

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.billboards/1-full.webp' | relative_url }}" alt="Updated billboards, skærmbillede fra spillet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.billboards/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.billboards/2-card.webp' | relative_url }}" alt="Updated billboards, visning 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.billboards/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.billboards/3-card.webp' | relative_url }}" alt="Updated billboards, visning 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skærmbilleder fra spillet af DisDev. Spilindhold © Rockstar Games / Take-Two Interactive. Disse billeder er ikke under MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del af »Base game« (Base game world).</p>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(-1328.7, -258.01, 56.06)</code><button type="button" class="vcopy" data-copy="vector3(-1328.7, -258.01, 56.06)" data-done="Kopieret" aria-label="Kopiér vector3(-1328.7, -258.01, 56.06)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Indgangspunkt</dt> <dd><span class="dd-code"><code>vector4(-1328.7, -258.01, 56.06, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1328.7, -258.01, 56.06, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(-1328.7, -258.01, 56.06, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ikke registreret endnu: denne vector4 bruger heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.billboards</code><button type="button" class="vcopy" data-copy="world.fix.billboards" data-done="Kopieret" aria-label="Kopiér world.fix.billboards" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Hvad du kan ændre {#change}

Her er intet at indstille, bortset fra at slå det til eller fra.

### Slå til eller fra

Indlæses som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.billboards', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.billboards', false)" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetEnabled('world.fix.billboards', false)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
Config.Interiors['world.fix.billboards'] = {
    -- intet at vælge her, kun til eller fra
}

-- server: samme valg for alle spillere, beholdes efter en genstart
exports['disdev-ipl']:SetEnabled('world.fix.billboards', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>world</code></dd> </div><div><dt>DLC-pakke</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Laveste build</dt> <dd><code>1</code></dd> </div><div><dt>Indlæses som standard</dt> <dd>Ja</dd> </div><div><dt>Kan slås fra</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">ikke registreret (ingen MLO-kontrol for denne interiør)</span></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Kontrolleret i spillet</dt> <dd><span class="muted">Ikke testet i spillet endnu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">indlæses af bob74_ipl uden export (gtav/base.lua)</span></dd> </div></dl>

**IPL'er**

- Altid indlæst: <code>FruitBB</code> <code>sc1_01_newbill</code> <code>hw1_02_newbill</code> <code>hw1_emissive_newbill</code> <code>sc1_14_newbill</code> <code>dt1_17_newbill</code>

- Noter: IPLs spread over the map; coords = FruitBB position (site and debug only).
- Kilder: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Updated%20billboards" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
