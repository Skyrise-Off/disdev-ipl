---
title: "The Chop Shop garage (Enhanced)"
parent: "The Chop Shop"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/chopshop.html"
permalink: "/hu/places/the-chop-shop-garage-enhanced.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Chop Shop garage (Enhanced)

<div class="dd-place-head"><p class="dd-place-sentence">A(z) „The Chop Shop (Enhanced)” része (The Chop Shop).</p></div>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt><dd><span class="dd-code"><code>vector3(1000.0, -2274.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(1000.0, -2274.0, -50.0)" data-done="Másolva" aria-label="Másolás vector3(1000.0, -2274.0, -50.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Belépési pont</dt><dd><span class="dd-code"><code>vector4(1000.0, -2274.0, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1000.0, -2274.0, -50.0, 0.0)" data-done="Másolva" aria-label="Másolás vector4(1000.0, -2274.0, -50.0, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">még nincs rögzítve: ez a vector4 0.0 heading értéket használ</span></dd></div><div><dt>Azonosító</dt><dd><span class="dd-code"><code>chopshop.garage.enhanced</code><button type="button" class="vcopy" data-copy="chopshop.garage.enhanced" data-done="Másolva" aria-label="Másolás chopshop.garage.enhanced" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Mit módosíthatsz {#change}

Itt nincs mit beállítani, csak be- vagy kikapcsolni lehet.

### Be- vagy kikapcsolás

Alapból betöltve: Igen.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('chopshop.garage.enhanced', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('chopshop.garage.enhanced', false)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('chopshop.garage.enhanced', false)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['chopshop.garage.enhanced'] = {
    -- itt nincs mit választani, csak be- vagy kikapcsolni
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetEnabled('chopshop.garage.enhanced', false)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt><dd><code>online</code></dd></div><div><dt>DLC-csomag</dt><dd><code>mp2023_02_g9ec</code> <span class="muted">The Chop Shop (Enhanced)</span></dd></div><div><dt>Minimális build</dt><dd><code>3889</code></dd></div><div><dt>Alapból betöltve</dt><dd>Igen</dd></div><div><dt>Kikapcsolható</dt><dd>Igen</dd></div><div><dt>Csak Enhanced</dt><dd>Igen</dd></div><div><dt>Archetype</dt><dd><code>m23_2_dlc_int_garage</code></dd></div><div><dt>Sugár</dt><dd><code>80</code></dd></div><div><dt>Játékban ellenőrizve</dt><dd><span class="muted">Játékban még nem tesztelve</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">nincs a bob74_ipl-ben</span></dd></div></dl>

**IPL-ek**

- Mindig betöltve: <code>m23_2_int_placement_m23_2_g9ec_interior_0_dlc_int_garage_milo_</code>

- Megjegyzések: Not in bob74. Interior of the Enhanced edition only (pack mp2023_02_g9ec). Listing only: no entity set.
- Források: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=The%20Chop%20Shop%20garage" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
