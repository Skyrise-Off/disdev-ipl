---
title: "Updated billboards"
parent: "Base game world"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/world.html"
permalink: "/ro/places/updated-billboards.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Updated billboards

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.billboards/1-full.webp' | relative_url }}" alt="Updated billboards, captură de ecran din joc" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.billboards/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.billboards/2-card.webp' | relative_url }}" alt="Updated billboards, vedere 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.billboards/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.billboards/3-card.webp' | relative_url }}" alt="Updated billboards, vedere 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturi din joc realizate de DisDev. Conținutul jocului © Rockstar Games / Take-Two Interactive. Aceste imagini nu sunt sub licența MIT.</figcaption></figure>

<p class="dd-place-sentence">Face parte din „Base game” (Base game world).</p>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt> <dd><span class="dd-code"><code>vector3(-1328.7, -258.01, 56.06)</code><button type="button" class="vcopy" data-copy="vector3(-1328.7, -258.01, 56.06)" data-done="Copiat" aria-label="Copiază vector3(-1328.7, -258.01, 56.06)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punct de intrare</dt> <dd><span class="dd-code"><code>vector4(-1328.7, -258.01, 56.06, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1328.7, -258.01, 56.06, 0.0)" data-done="Copiat" aria-label="Copiază vector4(-1328.7, -258.01, 56.06, 0.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">neînregistrat încă: acest vector4 folosește heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.billboards</code><button type="button" class="vcopy" data-copy="world.fix.billboards" data-done="Copiat" aria-label="Copiază world.fix.billboards" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce poți schimba {#change}

Aici nu e nimic de reglat, în afară de pornire sau oprire.

### Pornește-l sau oprește-l

Încărcat implicit: Da.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.billboards', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.billboards', false)" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetEnabled('world.fix.billboards', false)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['world.fix.billboards'] = {
    -- nu e nimic de ales aici, doar pornit sau oprit
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
exports['disdev-ipl']:SetEnabled('world.fix.billboards', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>world</code></dd> </div><div><dt>Pachet DLC</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Build minim</dt> <dd><code>1</code></dd> </div><div><dt>Încărcat implicit</dt> <dd>Da</dd> </div><div><dt>Poate fi dezactivat</dt> <dd>Da</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">neînregistrat (fără verificare MLO pentru acest interior)</span></dd> </div><div><dt>Rază</dt> <dd><code>60</code></dd> </div><div><dt>Verificat în joc</dt> <dd><span class="muted">Netestat încă în joc</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">încărcat de bob74_ipl fără export (gtav/base.lua)</span></dd> </div></dl>

**IPL-uri**

- Mereu încărcate: <code>FruitBB</code> <code>sc1_01_newbill</code> <code>hw1_02_newbill</code> <code>hw1_emissive_newbill</code> <code>sc1_14_newbill</code> <code>dt1_17_newbill</code>

- Note: IPLs spread over the map; coords = FruitBB position (site and debug only).
- Surse: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Updated%20billboards" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
