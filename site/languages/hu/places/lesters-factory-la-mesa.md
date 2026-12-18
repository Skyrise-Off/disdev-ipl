---
title: "Lester’s factory (La Mesa)"
parent: "Story mode"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/story.html"
permalink: "/hu/places/lesters-factory-la-mesa.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Lester’s factory (La Mesa)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.factory.lester/1-full.webp' | relative_url }}" alt="Lester’s factory (La Mesa), képernyőkép a játékból" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.factory.lester/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.factory.lester/2-card.webp' | relative_url }}" alt="Lester’s factory (La Mesa), nézet 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.factory.lester/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.factory.lester/3-card.webp' | relative_url }}" alt="Lester’s factory (La Mesa), nézet 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>A DisDev játékképei. A játék tartalma © Rockstar Games / Take-Two Interactive. Ezekre a képekre nem vonatkozik az MIT-licenc.</figcaption></figure>

<p class="dd-place-sentence">A(z) „Base game” része (Story mode).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(716.84, -962.05, 31.59)</code><button type="button" class="vcopy" data-copy="vector3(716.84, -962.05, 31.59)" data-done="Másolva" aria-label="Másolás vector3(716.84, -962.05, 31.59)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(712.72, -962.91, 30.4, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(712.72, -962.91, 30.4, 0.0)" data-done="Másolva" aria-label="Másolás vector4(712.72, -962.91, 30.4, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">a játék fájljaiból vett jelölt pont, a játékban még nem mérték</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>story.factory.lester</code><button type="button" class="vcopy" data-copy="story.factory.lester" data-done="Másolva" aria-label="Másolás story.factory.lester" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

### Be- vagy kikapcsolás

Ez a hely mindig a térkép része: nincs kapcsoló a kikapcsolásához.

Minden gomb egy teljes, önmagában működő sort másol (szerverszkript, ugyanazok a választások, mint a config.lua-ban). Az alábbi teljes példa mindent összefog.

### Opciók

| Opció | Alapból betöltve | Másolható sor |
|---|---|---|
| Blueprint | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Kit bag | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Firefighter gear | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Body armor | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gas masks | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Overalls | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['story.factory.lester'] = {
    options = {
        blueprint = false, -- Blueprint
        kitbag = false, -- Kit bag
        fireman = false, -- Firefighter gear
        armor = false, -- Body armor
        gasmasks = false, -- Gas masks
        overalls = false, -- Overalls
    },
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
local interior = exports['disdev-ipl']:GetInterior('story.factory.lester')

-- kliens: helyezd el a saját objektumaidat, amint a belső tér kész
exports['disdev-ipl']:OnReady('story.factory.lester', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>world</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimális build</dt> <dd><code>1</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Igen</dd> </div><div><dt>Kikapcsolható</dt> <dd>Nem <span class="muted">(mindig a térkép része)</span></dd> </div><div><dt>Archetype</dt> <dd><span class="muted">nincs rögzítve (ehhez a belső térhez nincs MLO-ellenőrzés)</span></dd> </div><div><dt>Sugár</dt> <dd><code>60</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetLesterFactoryObject</code></dd> </div></dl>

**Opciók**

| Opció | Alapból betöltve | Entity setek |
|---|---|---|
| <code>blueprint</code> | Nem | <code>V_53_Agency_Blueprint</code> |
| <code>kitbag</code> | Nem | <code>V_35_KitBag</code> |
| <code>fireman</code> | Nem | <code>V_35_Fireman</code> |
| <code>armor</code> | Nem | <code>V_35_Body_Armour</code> |
| <code>gasmasks</code> | Nem | <code>Jewel_Gasmasks</code> |
| <code>overalls</code> | Nem | <code>v_53_agency _overalls</code> |

- Megjegyzések: S5: the space in 'V_53_Agency _Overalls' is the real name used by the game scripts (kept as is).
- Források: <code>S6:bob74_ipl/gtav/lester_factory</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Lester's%20factory" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
