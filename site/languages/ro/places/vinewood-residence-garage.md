---
title: "Vinewood Residence garage"
parent: "A Safehouse in the Hills"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/mansions.html"
permalink: "/ro/places/vinewood-residence-garage.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vinewood Residence garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/mansions.garage.vinewood/1-full.webp' | relative_url }}" alt="Vinewood Residence garage, captură de ecran din joc" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/mansions.garage.vinewood/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/2-card.webp' | relative_url }}" alt="Vinewood Residence garage, vedere 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/mansions.garage.vinewood/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/3-card.webp' | relative_url }}" alt="Vinewood Residence garage, vedere 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturi din joc realizate de DisDev. Conținutul jocului © Rockstar Games / Take-Two Interactive. Aceste imagini nu sunt sub licența MIT.</figcaption></figure>

<p class="dd-place-sentence">Face parte din „A Safehouse in the Hills” (A Safehouse in the Hills).</p>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt> <dd><span class="dd-code"><code>vector3(554.22, 767.0, 190.24)</code><button type="button" class="vcopy" data-copy="vector3(554.22, 767.0, 190.24)" data-done="Copiat" aria-label="Copiază vector3(554.22, 767.0, 190.24)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punct de intrare</dt> <dd><span class="dd-code"><code>vector4(554.22, 767.0, 190.24, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(554.22, 767.0, 190.24, 0.0)" data-done="Copiat" aria-label="Copiază vector4(554.22, 767.0, 190.24, 0.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">neînregistrat încă: acest vector4 folosește heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>mansions.garage.vinewood</code><button type="button" class="vcopy" data-copy="mansions.garage.vinewood" data-done="Copiat" aria-label="Copiază mansions.garage.vinewood" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce poți schimba {#change}

Aici nu e nimic de reglat, în afară de pornire sau oprire.

### Pornește-l sau oprește-l

Acest loc face mereu parte din hartă: nu există un comutator pentru a-l opri.

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['mansions.garage.vinewood'] = {
    -- nu e nimic de ales aici, doar pornit sau oprit
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
local interior = exports['disdev-ipl']:GetInterior('mansions.garage.vinewood')
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>online</code></dd> </div><div><dt>Pachet DLC</dt> <dd><code>mp2025_02</code> <span class="muted">A Safehouse in the Hills</span></dd> </div><div><dt>Build minim</dt> <dd><code>3751</code></dd> </div><div><dt>Încărcat implicit</dt> <dd>Da</dd> </div><div><dt>Poate fi dezactivat</dt> <dd>Nu <span class="muted">(ține de {ID})</span></dd> </div><div><dt>Archetype</dt> <dd><code>m25_2_int_mansion_garage</code></dd> </div><div><dt>Rază</dt> <dd><code>60</code></dd> </div><div><dt>Verificat în joc</dt> <dd><span class="muted">Netestat încă în joc</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nu este în bob74_ipl</span></dd> </div></dl>

- Note: Not in bob74. Garage of mansions.villa.vinewood: its IPL is loaded by the villa entry. Listing only: no entity set.
- Surse: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vinewood%20Residence%20garage" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
