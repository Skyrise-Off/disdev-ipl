---
title: "Aircraft carrier (Heists)"
parent: "Heists"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/heist.html"
permalink: "/hu/places/aircraft-carrier-heists.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Aircraft carrier (Heists)

<figure class="dd-place-photos"><a href="https://gta.fandom.com/wiki/USS_Luxington_ATT-16" target="_blank" rel="noopener" title="USS Luxington ATT-16 (GTA Wiki)"><img class="dd-hero-photo" src="https://static.wikia.nocookie.net/gtawiki/images/f/f9/USSLuxington-GTAO-front.jpg/revision/latest/scale-to-width-down/960" alt="" width="960" height="540" decoding="async"></a><figcaption>Kép: GTA Wiki, USS Luxington ATT-16 cikk (CC BY-SA 3.0)</figcaption></figure>

<p class="dd-place-sentence">A(z) „Heists” része (Heists).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(3082.3117, -4717.1191, 15.2622)</code><button type="button" class="vcopy" data-copy="vector3(3082.3117, -4717.1191, 15.2622)" data-done="Másolva" aria-label="Másolás vector3(3082.3117, -4717.1191, 15.2622)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(3058.0, -4700.8, 6.08, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3058.0, -4700.8, 6.08, 0.0)" data-done="Másolva" aria-label="Másolás vector4(3058.0, -4700.8, 6.08, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">a játék fájljaiból vett jelölt pont, a játékban még nem mérték</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>heist.carrier.main</code><button type="button" class="vcopy" data-copy="heist.carrier.main" data-done="Másolva" aria-label="Másolás heist.carrier.main" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

Itt nincs mit beállítani, csak be- vagy kikapcsolni lehet.

### Be- vagy kikapcsolás

Alapból betöltve: Igen.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['heist.carrier.main'] = {
    -- itt nincs mit választani, csak be- vagy kikapcsolni
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>online</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>mpheist</code> <span class="muted">Heists</span></dd> </div><div><dt>Minimális build</dt> <dd><code>1604</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Igen</dd> </div><div><dt>Kikapcsolható</dt> <dd>Igen</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">nincs rögzítve (ehhez a belső térhez nincs MLO-ellenőrzés)</span></dd> </div><div><dt>Sugár</dt> <dd><code>300</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetHeistCarrierObject</code></dd> </div></dl>

**IPL-ek**

- Mindig betöltve: <code>hei_carrier</code> <code>hei_carrier_int1</code> <code>hei_carrier_int2</code> <code>hei_carrier_int3</code> <code>hei_carrier_int4</code> <code>hei_carrier_int5</code> <code>hei_carrier_int6</code> <code>hei_carrier_lodlights</code>

- Források: <code>S1</code> <code>S6:bob74_ipl/dlc_heists/carrier</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20carrier" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
