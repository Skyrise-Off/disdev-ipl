---
title: "Other base map fixes"
parent: "Base game world"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/world.html"
permalink: "/hu/places/other-base-map-fixes.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Other base map fixes

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.misc/1-full.webp' | relative_url }}" alt="Other base map fixes, képernyőkép a játékból" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.misc/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.misc/2-card.webp' | relative_url }}" alt="Other base map fixes, nézet 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.misc/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.misc/3-card.webp' | relative_url }}" alt="Other base map fixes, nézet 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>A DisDev játékképei. A játék tartalma © Rockstar Games / Take-Two Interactive. Ezekre a képekre nem vonatkozik az MIT-licenc.</figcaption></figure>

<p class="dd-place-sentence">A(z) „Base game” része (Base game world).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(18.9, -638.72, 19.69)</code><button type="button" class="vcopy" data-copy="vector3(18.9, -638.72, 19.69)" data-done="Másolva" aria-label="Másolás vector3(18.9, -638.72, 19.69)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(18.9, -638.72, 19.69, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(18.9, -638.72, 19.69, 0.0)" data-done="Másolva" aria-label="Másolás vector4(18.9, -638.72, 19.69, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">még nincs rögzítve: ez a vector4 0.0 heading értéket használ</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>world.fix.misc</code><button type="button" class="vcopy" data-copy="world.fix.misc" data-done="Másolva" aria-label="Másolás world.fix.misc" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

Itt nincs mit beállítani, csak be- vagy kikapcsolni lehet.

### Be- vagy kikapcsolás

Alapból betöltve: Igen.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.misc', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.misc', false)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('world.fix.misc', false)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['world.fix.misc'] = {
    -- itt nincs mit választani, csak be- vagy kikapcsolni
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetEnabled('world.fix.misc', false)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>world</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimális build</dt> <dd><code>1</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Igen</dd> </div><div><dt>Kikapcsolható</dt> <dd>Igen</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">nincs rögzítve (ehhez a belső térhez nincs MLO-ellenőrzés)</span></dd> </div><div><dt>Sugár</dt> <dd><code>60</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">a bob74_ipl export nélkül tölti be (gtav/base.lua)</span></dd> </div></dl>

**IPL-ek**

- Mindig betöltve: <code>v_tunnel_hole</code> <code>Carwash_with_spinners</code> <code>id2_14_during_door</code> <code>id2_14_during1</code> <code>ch1_02_open</code> <code>methtrailer_grp1</code> <code>dt1_21_prop_lift_on</code>

- Megjegyzések: IPLs spread over the map; coords = v_tunnel_hole position (site and debug only).
- Források: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Other%20base%20map%20fixes" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
