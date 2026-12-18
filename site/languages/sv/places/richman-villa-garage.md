---
title: "Richman Villa garage"
parent: "A Safehouse in the Hills"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/mansions.html"
permalink: "/sv/places/richman-villa-garage.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Richman Villa garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/mansions.garage.richman/1-full.webp' | relative_url }}" alt="Richman Villa garage, skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/mansions.garage.richman/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.richman/2-card.webp' | relative_url }}" alt="Richman Villa garage, vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/mansions.garage.richman/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.richman/3-card.webp' | relative_url }}" alt="Richman Villa garage, vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”A Safehouse in the Hills” (A Safehouse in the Hills).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(-1678.04, 498.81, 117.1)</code><button type="button" class="vcopy" data-copy="vector3(-1678.04, 498.81, 117.1)" data-done="Kopierat" aria-label="Kopiera vector3(-1678.04, 498.81, 117.1)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(-1678.04, 498.81, 117.1, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1678.04, 498.81, 117.1, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(-1678.04, 498.81, 117.1, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">inte registrerad ännu: denna vector4 använder heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>mansions.garage.richman</code><button type="button" class="vcopy" data-copy="mansions.garage.richman" data-done="Kopierat" aria-label="Kopiera mansions.garage.richman" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

Här finns inget att ställa in, förutom att slå på eller av.

### Slå på eller av

Den här platsen är alltid en del av kartan: det finns ingen strömbrytare för att stänga av den.

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['mansions.garage.richman'] = {
    -- inget att välja här, bara på eller av
}

-- server: samma val för alla spelare, behålls efter en omstart
local interior = exports['disdev-ipl']:GetInterior('mansions.garage.richman')
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>online</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mp2025_02</code> <span class="muted">A Safehouse in the Hills</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>3751</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Nej <span class="muted">(hör till {ID})</span></dd> </div><div><dt>Archetype</dt> <dd><code>m25_2_int_mansion_garage</code></dd> </div><div><dt>Radie</dt> <dd><code>60</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">finns inte i bob74_ipl</span></dd> </div></dl>

- Anteckningar: Not in bob74. Garage of mansions.villa.richman: its IPL is loaded by the villa entry. Listing only: no entity set.
- Källor: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Richman%20Villa%20garage" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
