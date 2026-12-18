---
title: "Arena Workshop (upper level)"
parent: "Arena War"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/arena.html"
permalink: "/hu/places/arena-workshop-upper-level.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Arena Workshop (upper level)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/arena.workshop.upper/1-full.webp' | relative_url }}" alt="Arena Workshop (upper level), képernyőkép a játékból" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/arena.workshop.upper/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/2-card.webp' | relative_url }}" alt="Arena Workshop (upper level), nézet 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/arena.workshop.upper/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/3-card.webp' | relative_url }}" alt="Arena Workshop (upper level), nézet 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>A DisDev játékképei. A játék tartalma © Rockstar Games / Take-Two Interactive. Ezekre a képekre nem vonatkozik az MIT-licenc.</figcaption></figure>

<p class="dd-place-sentence">A(z) „Arena War” része (Arena War).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(170.0, 5190.0, 10.0)</code><button type="button" class="vcopy" data-copy="vector3(170.0, 5190.0, 10.0)" data-done="Másolva" aria-label="Másolás vector3(170.0, 5190.0, 10.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(170.0, 5190.0, 10.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(170.0, 5190.0, 10.0, 0.0)" data-done="Másolva" aria-label="Másolás vector4(170.0, 5190.0, 10.0, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">még nincs rögzítve: ez a vector4 0.0 heading értéket használ</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>arena.workshop.upper</code><button type="button" class="vcopy" data-copy="arena.workshop.upper" data-done="Másolva" aria-label="Másolás arena.workshop.upper" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

### Be- vagy kikapcsolás

Alapból betöltve: Igen.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Minden gomb egy teljes, önmagában működő sort másol (szerverszkript, ugyanazok a választások, mint a config.lua-ban). Az alábbi teljes példa mindent összefog.

### Stílus

<div class="dd-style-cards"><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/1-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 1 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 1 <span class="dd-tag">alapértelmezett</span></span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/4-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 2 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 2</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/5-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 3 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 3</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/6-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 4 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 4</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/7-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 5 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 5</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/8-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 6 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 6</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/9-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 7 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 7</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/10-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 8 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 8</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/11-card.webp' | relative_url }}" alt="Arena Workshop (upper level), Style 9 stílus, képernyőkép a játékból" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 9</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div></div>

### Árnyalat

érték 1-tól 9-ig, alapértelmezett 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Változatok

**Floor**

<div class="dd-values"><span class="dd-value is-default">B1 <span class="dd-tag">alapértelmezett</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['arena.workshop.upper'] = {
    style = 'style01', -- Stílus: 9 értékek
    tint = 1, -- Árnyalat: 1-9
    variants = {
        floor = 'b1', -- Floor: B1 / B2
    },
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })

-- kliens: helyezd el a saját objektumaidat, amint a belső tér kész
exports['disdev-ipl']:OnReady('arena.workshop.upper', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>online</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>mpchristmas2018</code> <span class="muted">Arena War</span></dd> </div><div><dt>Minimális build</dt> <dd><code>1604</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Igen</dd> </div><div><dt>Kikapcsolható</dt> <dd>Igen</dd> </div><div><dt>Archetype</dt> <dd><code>xs_x18_int_mod2</code></dd> </div><div><dt>Sugár</dt> <dd><code>60</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nincs a bob74_ipl-ben</span></dd> </div></dl>

**IPL-ek**

- Mindig betöltve: <code>xs_arena_interior_mod_2</code>

**Stílusok**

| Stílus | Entity setek |
|---|---|
| <code>style01</code> <span class="dd-tag">alapértelmezett</span> | <code>Set_Mod2_Style_01</code> |
| <code>style02</code> | <code>Set_Mod2_Style_02</code> |
| <code>style03</code> | <code>Set_Mod2_Style_03</code> |
| <code>style04</code> | <code>Set_Mod2_Style_04</code> |
| <code>style05</code> | <code>Set_Mod2_Style_05</code> |
| <code>style06</code> | <code>Set_Mod2_Style_06</code> |
| <code>style07</code> | <code>Set_Mod2_Style_07</code> |
| <code>style08</code> | <code>Set_Mod2_Style_08</code> |
| <code>style09</code> | <code>Set_Mod2_Style_09</code> |

**Árnyalat**: <code>Set_Int_MOD2_B1</code> <code>Set_Int_MOD2_B2</code> <code>Set_Int_MOD2_B_TINT</code> <code>Set_Mod2_Style_01</code> <code>Set_Mod2_Style_02</code> <code>Set_Mod2_Style_03</code> <code>Set_Mod2_Style_04</code> <code>Set_Mod2_Style_05</code> <code>Set_Mod2_Style_06</code> <code>Set_Mod2_Style_07</code> <code>Set_Mod2_Style_08</code> <code>Set_Mod2_Style_09</code> (érték 1-tól 9-ig, alapértelmezett 1)

**Változatok**

| Csoport | Értékek | Entity setek |
|---|---|---|
| <code>floor</code> | <code>b1</code> <span class="dd-tag">alapértelmezett</span> | <code>Set_Int_MOD2_B1</code> |
|  | <code>b2</code> | <code>Set_Int_MOD2_B2</code> |

- Megjegyzések: Not in bob74. S5 (am_mp_arena_garage, levels 1 and 2 = xs_x18_int_mod2 at 170, 5190, 10): the vehicle storage floors B1 and B2 share this interior; the game shows Set_Int_MOD2_B1 or Set_Int_MOD2_B2 with Set_Int_MOD2_B_TINT (always on) and one of nine styles (Set_Mod2_Style_01..09), all tinted 1 to 9 like the main workshop. The storage floors are an arenawar.tv upgrade (S8).
- Források: <code>S1</code> <code>S5:am_mp_arena_garage</code> <code>S8:arenawar.tv</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Arena%20workshop" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
