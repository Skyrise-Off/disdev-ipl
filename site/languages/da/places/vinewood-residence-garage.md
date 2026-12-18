---
title: "Vinewood Residence garage"
parent: "A Safehouse in the Hills"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/mansions.html"
permalink: "/da/places/vinewood-residence-garage.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vinewood Residence garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/mansions.garage.vinewood/1-full.webp' | relative_url }}" alt="Vinewood Residence garage, skærmbillede fra spillet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/mansions.garage.vinewood/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/2-card.webp' | relative_url }}" alt="Vinewood Residence garage, visning 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/mansions.garage.vinewood/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/3-card.webp' | relative_url }}" alt="Vinewood Residence garage, visning 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skærmbilleder fra spillet af DisDev. Spilindhold © Rockstar Games / Take-Two Interactive. Disse billeder er ikke under MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del af »A Safehouse in the Hills« (A Safehouse in the Hills).</p>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(554.22, 767.0, 190.24)</code><button type="button" class="vcopy" data-copy="vector3(554.22, 767.0, 190.24)" data-done="Kopieret" aria-label="Kopiér vector3(554.22, 767.0, 190.24)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Indgangspunkt</dt> <dd><span class="dd-code"><code>vector4(554.22, 767.0, 190.24, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(554.22, 767.0, 190.24, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(554.22, 767.0, 190.24, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ikke registreret endnu: denne vector4 bruger heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>mansions.garage.vinewood</code><button type="button" class="vcopy" data-copy="mansions.garage.vinewood" data-done="Kopieret" aria-label="Kopiér mansions.garage.vinewood" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Hvad du kan ændre {#change}

Her er intet at indstille, bortset fra at slå det til eller fra.

### Slå til eller fra

Dette sted er altid en del af kortet: der er ingen kontakt til at slå det fra.

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
Config.Interiors['mansions.garage.vinewood'] = {
    -- intet at vælge her, kun til eller fra
}

-- server: samme valg for alle spillere, beholdes efter en genstart
local interior = exports['disdev-ipl']:GetInterior('mansions.garage.vinewood')
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-pakke</dt> <dd><code>mp2025_02</code> <span class="muted">A Safehouse in the Hills</span></dd> </div><div><dt>Laveste build</dt> <dd><code>3751</code></dd> </div><div><dt>Indlæses som standard</dt> <dd>Ja</dd> </div><div><dt>Kan slås fra</dt> <dd>Nej <span class="muted">(hører til {ID})</span></dd> </div><div><dt>Archetype</dt> <dd><code>m25_2_int_mansion_garage</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Kontrolleret i spillet</dt> <dd><span class="muted">Ikke testet i spillet endnu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">findes ikke i bob74_ipl</span></dd> </div></dl>

- Noter: Not in bob74. Garage of mansions.villa.vinewood: its IPL is loaded by the villa entry. Listing only: no entity set.
- Kilder: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vinewood%20Residence%20garage" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
