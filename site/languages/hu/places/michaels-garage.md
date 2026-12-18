---
title: "Michael’s garage"
parent: "Story mode"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/story.html"
permalink: "/hu/places/michaels-garage.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Michael’s garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.garage.michael/1-full.webp' | relative_url }}" alt="Michael’s garage, képernyőkép a játékból" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.garage.michael/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.garage.michael/2-card.webp' | relative_url }}" alt="Michael’s garage, nézet 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.garage.michael/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.garage.michael/3-card.webp' | relative_url }}" alt="Michael’s garage, nézet 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>A DisDev játékképei. A játék tartalma © Rockstar Games / Take-Two Interactive. Ezekre a képekre nem vonatkozik az MIT-licenc.</figcaption></figure>

<p class="dd-place-sentence">A(z) „Base game” része (Story mode).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(-811.33, 187.51, 71.47)</code><button type="button" class="vcopy" data-copy="vector3(-811.33, 187.51, 71.47)" data-done="Másolva" aria-label="Másolás vector3(-811.33, 187.51, 71.47)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(-811.33, 187.51, 71.47, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-811.33, 187.51, 71.47, 0.0)" data-done="Másolva" aria-label="Másolás vector4(-811.33, 187.51, 71.47, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">még nincs rögzítve: ez a vector4 0.0 heading értéket használ</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>story.garage.michael</code><button type="button" class="vcopy" data-copy="story.garage.michael" data-done="Másolva" aria-label="Másolás story.garage.michael" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

### Be- vagy kikapcsolás

Ez a hely mindig a térkép része: nincs kapcsoló a kikapcsolásához.

Minden gomb egy teljes, önmagában működő sort másol (szerverszkript, ugyanazok a választások, mint a config.lua-ban). Az alábbi teljes példa mindent összefog.

### Opciók

| Opció | Alapból betöltve | Másolható sor |
|---|---|---|
| Scuba gear | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['story.garage.michael'] = {
    options = {
        scuba = false, -- Scuba gear
    },
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
local interior = exports['disdev-ipl']:GetInterior('story.garage.michael')

-- kliens: helyezd el a saját objektumaidat, amint a belső tér kész
exports['disdev-ipl']:OnReady('story.garage.michael', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>world</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimális build</dt> <dd><code>1</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Igen</dd> </div><div><dt>Kikapcsolható</dt> <dd>Nem <span class="muted">(mindig a térkép része)</span></dd> </div><div><dt>Archetype</dt> <dd><code>v_michael_garage</code></dd> </div><div><dt>Sugár</dt> <dd><code>60</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetMichaelObject</code></dd> </div></dl>

**Opciók**

| Opció | Alapból betöltve | Entity setek |
|---|---|---|
| <code>scuba</code> | Nem | <code>V_Michael_Scuba</code> |

- Források: <code>S2</code> <code>S6:bob74_ipl/gtav/michael</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Michael's%20garage" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
