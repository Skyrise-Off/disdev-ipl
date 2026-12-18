---
title: "Agency warehouse"
parent: "The Contract"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/contract.html"
permalink: "/hu/places/agency-warehouse.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Agency warehouse

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/contract.warehouse.main/1-full.webp' | relative_url }}" alt="Agency warehouse, képernyőkép a játékból" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/contract.warehouse.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/contract.warehouse.main/2-card.webp' | relative_url }}" alt="Agency warehouse, nézet 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/contract.warehouse.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/contract.warehouse.main/3-card.webp' | relative_url }}" alt="Agency warehouse, nézet 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>A DisDev játékképei. A játék tartalma © Rockstar Games / Take-Two Interactive. Ezekre a képekre nem vonatkozik az MIT-licenc.</figcaption></figure>

<p class="dd-place-sentence">A(z) „The Contract” része (The Contract).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(2920.0, 4470.0, -100.0)</code><button type="button" class="vcopy" data-copy="vector3(2920.0, 4470.0, -100.0)" data-done="Másolva" aria-label="Másolás vector3(2920.0, 4470.0, -100.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(2920.0, 4470.0, -100.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2920.0, 4470.0, -100.0, 0.0)" data-done="Másolva" aria-label="Másolás vector4(2920.0, 4470.0, -100.0, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">még nincs rögzítve: ez a vector4 0.0 heading értéket használ</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>contract.warehouse.main</code><button type="button" class="vcopy" data-copy="contract.warehouse.main" data-done="Másolva" aria-label="Másolás contract.warehouse.main" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

Itt nincs mit beállítani, csak be- vagy kikapcsolni lehet.

### Be- vagy kikapcsolás

Alapból betöltve: Igen.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['contract.warehouse.main'] = {
    -- itt nincs mit választani, csak be- vagy kikapcsolni
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>online</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>mpsecurity</code> <span class="muted">The Contract</span></dd> </div><div><dt>Minimális build</dt> <dd><code>2545</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Igen</dd> </div><div><dt>Kikapcsolható</dt> <dd>Igen</dd> </div><div><dt>Archetype</dt> <dd><code>sf_dlc_warehouse_sec</code></dd> </div><div><dt>Sugár</dt> <dd><code>80</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nincs a bob74_ipl-ben</span></dd> </div></dl>

**IPL-ek**

- Mindig betöltve: <code>sf_int_placement_sec_interior_7_dlc_warehouse_sec_milo_</code>

- Megjegyzések: Not in bob74. Mission interior of The Contract. Listing only: no entity set declared (S9).
- Források: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Agency%20warehouse" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
