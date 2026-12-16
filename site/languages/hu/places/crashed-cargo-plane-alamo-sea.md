---
title: "Crashed cargo plane (Alamo Sea)"
parent: "Base game world"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/world.html"
permalink: "/hu/places/crashed-cargo-plane-alamo-sea.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Crashed cargo plane (Alamo Sea)



<p class="dd-place-sentence">A(z) „Base game” része (Base game world).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(300.7, 3979.7, 3.0)</code><button type="button" class="vcopy" data-copy="vector3(300.7, 3979.7, 3.0)" data-done="Másolva" aria-label="Másolás vector3(300.7, 3979.7, 3.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(300.7, 3979.7, 3.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(300.7, 3979.7, 3.0, 0.0)" data-done="Másolva" aria-label="Másolás vector4(300.7, 3979.7, 3.0, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">még nincs rögzítve: ez a vector4 0.0 heading értéket használ</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>world.state.cargoplane</code><button type="button" class="vcopy" data-copy="world.state.cargoplane" data-done="Másolva" aria-label="Másolás world.state.cargoplane" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

### Be- vagy kikapcsolás

Alapból betöltve: Nem.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.state.cargoplane', true)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.state.cargoplane', true)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('world.state.cargoplane', true)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Minden gomb egy teljes, önmagában működő sort másol (szerverszkript, ugyanazok a választások, mint a config.lua-ban). Az alábbi teljes példa mindent összefog.

### Stílus

<div class="dd-values"><span class="dd-value is-default">None <span class="dd-tag">alapértelmezett</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.state.cargoplane', { style = 'none' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('world.state.cargoplane', { style = 'none' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Crashed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.state.cargoplane', { style = 'crashed' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('world.state.cargoplane', { style = 'crashed' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['world.state.cargoplane'] = {
    style = 'none', -- Stílus: None / Crashed
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetStyle('world.state.cargoplane', { style = 'none' })
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>world</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimális build</dt> <dd><code>1</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Nem</dd> </div><div><dt>Kikapcsolható</dt> <dd>Igen</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">nincs rögzítve (ehhez a belső térhez nincs MLO-ellenőrzés)</span></dd> </div><div><dt>Sugár</dt> <dd><code>150</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nincs a bob74_ipl-ben</span></dd> </div></dl>

**Stílusok**

| Stílus | IPL-ek |
|---|---|
| <code>none</code> <span class="dd-tag">alapértelmezett</span> | — |
| <code>crashed</code> | <code>crashed_cargoplane</code> |

- Megjegyzések: Not in bob74. S5 building_controller (the states the story missions set; state 0 = the map before the mission). Off by default: turn it on to show one state; the first style is the map as the game shows it before the mission. Buildings 6 of the table.
- Források: <code>S1</code> <code>S5:building_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Crashed%20cargo%20plane" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
