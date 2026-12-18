---
title: "Low-end studio"
parent: "GTA Online apartments"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/gtao.html"
permalink: "/da/places/low-end-studio.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Low-end studio

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/gtao.apartment.lowend/1-full.webp' | relative_url }}" alt="Low-end studio, skærmbillede fra spillet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/gtao.apartment.lowend/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/gtao.apartment.lowend/2-card.webp' | relative_url }}" alt="Low-end studio, visning 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/gtao.apartment.lowend/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/gtao.apartment.lowend/3-card.webp' | relative_url }}" alt="Low-end studio, visning 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skærmbilleder fra spillet af DisDev. Spilindhold © Rockstar Games / Take-Two Interactive. Disse billeder er ikke under MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del af »Base game« (GTA Online apartments).</p>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(261.4586, -998.8196, -99.0086)</code><button type="button" class="vcopy" data-copy="vector3(261.4586, -998.8196, -99.0086)" data-done="Kopieret" aria-label="Kopiér vector3(261.4586, -998.8196, -99.0086)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Indgangspunkt</dt> <dd><span class="dd-code"><code>vector4(265.97, -1003.11, -99.01, 21.7)</code><button type="button" class="vcopy" data-copy="vector4(265.97, -1003.11, -99.01, 21.7)" data-done="Kopieret" aria-label="Kopiér vector4(265.97, -1003.11, -99.01, 21.7)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt fra spilfilerne, endnu ikke målt i spillet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>gtao.apartment.lowend</code><button type="button" class="vcopy" data-copy="gtao.apartment.lowend" data-done="Kopieret" aria-label="Kopiér gtao.apartment.lowend" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Hvad du kan ændre {#change}

### Slå til eller fra

Dette sted er altid en del af kortet: der er ingen kontakt til at slå det fra.

Hver knap kopierer en komplet linje, der virker for sig selv (serverscript, samme valg som i config.lua). Det komplette eksempel nedenfor samler det hele.

### Indstillinger

| Indstilling | Indlæses som standard | Linje til at kopiere |
|---|---|---|
| Stripper clothes A | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_a = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_a = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Stripper clothes B | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_b = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_b = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Stripper clothes C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drinks A | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_a = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_a = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drinks B | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_b = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_b = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drinks C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cigarettes A | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_a = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_a = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cigarettes B | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_b = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_b = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cigarettes C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
Config.Interiors['gtao.apartment.lowend'] = {
    options = {
        strip_a = false, -- Stripper clothes A
        strip_b = false, -- Stripper clothes B
        strip_c = false, -- Stripper clothes C
        booze_a = false, -- Drinks A
        booze_b = false, -- Drinks B
        booze_c = false, -- Drinks C
        smoke_a = false, -- Cigarettes A
        smoke_b = false, -- Cigarettes B
        smoke_c = false, -- Cigarettes C
    },
}

-- server: samme valg for alle spillere, beholdes efter en genstart
local interior = exports['disdev-ipl']:GetInterior('gtao.apartment.lowend')

-- klient: placér dine egne objekter, når interiøren er klar
exports['disdev-ipl']:OnReady('gtao.apartment.lowend', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-pakke</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Laveste build</dt> <dd><code>1</code></dd> </div><div><dt>Indlæses som standard</dt> <dd>Ja</dd> </div><div><dt>Kan slås fra</dt> <dd>Nej <span class="muted">(altid en del af kortet)</span></dd> </div><div><dt>Archetype</dt> <dd><span class="muted">ikke registreret (ingen MLO-kontrol for denne interiør)</span></dd> </div><div><dt>Radius</dt> <dd><code>40</code></dd> </div><div><dt>Kontrolleret i spillet</dt> <dd><span class="muted">Ikke testet i spillet endnu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetGTAOHouseLow1Object</code></dd> </div></dl>

**Indstillinger**

| Indstilling | Indlæses som standard | Entity sets |
|---|---|---|
| <code>strip_a</code> | Nej | <code>Studio_Lo_Strip_A</code> |
| <code>strip_b</code> | Nej | <code>Studio_Lo_Strip_B</code> |
| <code>strip_c</code> | Nej | <code>Studio_Lo_Strip_C</code> |
| <code>booze_a</code> | Nej | <code>Studio_Lo_Booze_A</code> |
| <code>booze_b</code> | Nej | <code>Studio_Lo_Booze_B</code> |
| <code>booze_c</code> | Nej | <code>Studio_Lo_Booze_C</code> |
| <code>smoke_a</code> | Nej | <code>Studio_Lo_Smoke_A</code> |
| <code>smoke_b</code> | Nej | <code>Studio_Lo_Smoke_B</code> |
| <code>smoke_c</code> | Nej | <code>Studio_Lo_Smoke_C</code> |

- Noter: Archetype v_studio_lo exists in S2 but its location was not matched to these coords; to check.
- Kilder: <code>S6:bob74_ipl/gta_online/house_low_1</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Low-end%20studio" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
