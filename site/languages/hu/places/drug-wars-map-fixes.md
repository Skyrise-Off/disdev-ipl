---
title: "Drug Wars map fixes"
parent: "Los Santos Drug Wars"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/drugwars.html"
permalink: "/hu/places/drug-wars-map-fixes.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Drug Wars map fixes

<div class="dd-place-head"><p class="dd-place-sentence">A(z) „Los Santos Drug Wars” része (Los Santos Drug Wars).</p></div>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt><dd><span class="dd-code"><code>vector3(607.3692, -419.2767, 28.5655)</code><button type="button" class="vcopy" data-copy="vector3(607.3692, -419.2767, 28.5655)" data-done="Másolva" aria-label="Másolás vector3(607.3692, -419.2767, 28.5655)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Belépési pont</dt><dd><span class="dd-code"><code>vector4(599.0, -426.12, 24.74, 266.1)</code><button type="button" class="vcopy" data-copy="vector4(599.0, -426.12, 24.74, 266.1)" data-done="Másolva" aria-label="Másolás vector4(599.0, -426.12, 24.74, 266.1)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">a játék fájljaiból vett jelölt pont, a játékban még nem mérték</span></dd></div><div><dt>Azonosító</dt><dd><span class="dd-code"><code>drugwars.fix.base</code><button type="button" class="vcopy" data-copy="drugwars.fix.base" data-done="Másolva" aria-label="Másolás drugwars.fix.base" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Mit módosíthatsz {#change}

Itt nincs mit beállítani, csak be- vagy kikapcsolni lehet.

### Be- vagy kikapcsolás

Alapból betöltve: Igen.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['drugwars.fix.base'] = {
    -- itt nincs mit választani, csak be- vagy kikapcsolni
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt><dd><code>world</code></dd></div><div><dt>DLC-csomag</dt><dd><code>mpchristmas3</code> <span class="muted">Los Santos Drug Wars</span></dd></div><div><dt>Minimális build</dt><dd><code>2802</code></dd></div><div><dt>Alapból betöltve</dt><dd>Igen</dd></div><div><dt>Kikapcsolható</dt><dd>Igen</dd></div><div><dt>Archetype</dt><dd><span class="muted">nincs rögzítve (ehhez a belső térhez nincs MLO-ellenőrzés)</span></dd></div><div><dt>Sugár</dt><dd><code>60</code></dd></div><div><dt>Játékban ellenőrizve</dt><dd><span class="muted">Játékban még nem tesztelve</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">a bob74_ipl export nélkül tölti be (dlc_drugwars/base.lua)</span></dd></div></dl>

**IPL-ek**

- Mindig betöltve: <code>xm3_collision_fixes</code> <code>xm3_sum2_fix</code> <code>xm3_security_fix</code>

- Megjegyzések: IPLs spread over the map; coords for the site and debug only.
- Források: <code>S1</code> <code>S6:bob74_ipl/dlc_drugwars/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Drug%20Wars%20map%20fixes" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
