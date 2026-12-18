---
title: "Compound storage 1 (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/cayoperico.html"
permalink: "/ro/places/compound-storage-1-cayo-perico.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Compound storage 1 (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.storage.north/1-full.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), captură de ecran din joc" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.storage.north/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.storage.north/2-card.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), vedere 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.storage.north/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.storage.north/3-card.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), vedere 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturi din joc realizate de DisDev. Conținutul jocului © Rockstar Games / Take-Two Interactive. Aceste imagini nu sunt sub licența MIT.</figcaption></figure>

<p class="dd-place-sentence">Face parte din „The Cayo Perico Heist” (Cayo Perico).</p>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt> <dd><span class="dd-code"><code>vector3(5027.08, -5736.02, 16.87)</code><button type="button" class="vcopy" data-copy="vector3(5027.08, -5736.02, 16.87)" data-done="Copiat" aria-label="Copiază vector3(5027.08, -5736.02, 16.87)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punct de intrare</dt> <dd><span class="dd-code"><code>vector4(5027.08, -5736.02, 16.87, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5027.08, -5736.02, 16.87, 0.0)" data-done="Copiat" aria-label="Copiază vector4(5027.08, -5736.02, 16.87, 0.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">neînregistrat încă: acest vector4 folosește heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.storage.north</code><button type="button" class="vcopy" data-copy="cayoperico.storage.north" data-done="Copiat" aria-label="Copiază cayoperico.storage.north" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce poți schimba {#change}

Aici nu e nimic de reglat, în afară de pornire sau oprire.

### Pornește-l sau oprește-l

Acest loc face mereu parte din hartă: nu există un comutator pentru a-l opri.

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['cayoperico.storage.north'] = {
    -- nu e nimic de ales aici, doar pornit sau oprit
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
local interior = exports['disdev-ipl']:GetInterior('cayoperico.storage.north')
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>cayoperico</code></dd> </div><div><dt>Pachet DLC</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Build minim</dt> <dd><code>2189</code></dd> </div><div><dt>Încărcat implicit</dt> <dd>Da</dd> </div><div><dt>Poate fi dezactivat</dt> <dd>Nu <span class="muted">(ține de {ID})</span></dd> </div><div><dt>Archetype</dt> <dd><code>h4_dlc_island_store_2</code></dd> </div><div><dt>Rază</dt> <dd><code>60</code></dd> </div><div><dt>Verificat în joc</dt> <dd><span class="muted">Netestat încă în joc</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nu este în bob74_ipl</span></dd> </div></dl>

- Note: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. Listing only: no entity set.
- Surse: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20storage%201" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
