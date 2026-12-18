---
title: "Casino staff area"
parent: "The Diamond Casino Heist"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/casinoheist.html"
permalink: "/hu/places/casino-staff-area.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Casino staff area

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casinoheist.back.main/1-full.webp' | relative_url }}" alt="Casino staff area, képernyőkép a játékból" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casinoheist.back.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.back.main/2-card.webp' | relative_url }}" alt="Casino staff area, nézet 2" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>A DisDev játékképei. A játék tartalma © Rockstar Games / Take-Two Interactive. Ezekre a képekre nem vonatkozik az MIT-licenc.</figcaption></figure>

<p class="dd-place-sentence">A(z) „The Diamond Casino Heist” része (The Diamond Casino Heist).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(2523.4, -270.0, -58.7)</code><button type="button" class="vcopy" data-copy="vector3(2523.4, -270.0, -58.7)" data-done="Másolva" aria-label="Másolás vector3(2523.4, -270.0, -58.7)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(2517.65, -263.4, -55.12, 10.3)</code><button type="button" class="vcopy" data-copy="vector4(2517.65, -263.4, -55.12, 10.3)" data-done="Másolva" aria-label="Másolás vector4(2517.65, -263.4, -55.12, 10.3)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">a játék fájljaiból vett jelölt pont, a játékban még nem mérték</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>casinoheist.back.main</code><button type="button" class="vcopy" data-copy="casinoheist.back.main" data-done="Másolva" aria-label="Másolás casinoheist.back.main" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

### Be- vagy kikapcsolás

Alapból betöltve: Igen.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Minden gomb egy teljes, önmagában működő sort másol (szerverszkript, ugyanazok a választások, mint a config.lua-ban). Az alábbi teljes példa mindent összefog.

### Opciók

| Opció | Alapból betöltve | Másolható sor |
|---|---|---|
| laundrydamage | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['casinoheist.back.main'] = {
    options = {
        laundrydamage = false, -- laundrydamage
    },
}

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)

-- kliens: helyezd el a saját objektumaidat, amint a belső tér kész
exports['disdev-ipl']:OnReady('casinoheist.back.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>online</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>mpheist3</code> <span class="muted">The Diamond Casino Heist</span></dd> </div><div><dt>Minimális build</dt> <dd><code>2060</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Igen</dd> </div><div><dt>Kikapcsolható</dt> <dd>Igen</dd> </div><div><dt>Archetype</dt> <dd><code>ch_dlc_casino_back</code></dd> </div><div><dt>Sugár</dt> <dd><code>80</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nincs a bob74_ipl-ben</span></dd> </div></dl>

**IPL-ek**

- A játék által betöltött szoba (kikapcsoláskor eltávolítva): <code>ch_int_placement_ch_interior_3_dlc_casino_back_milo_</code>

**Opciók**

| Opció | Alapból betöltve | Entity setek |
|---|---|---|
| <code>laundrydamage</code> | Nem | <code>Casino_Back_Laundry_Damage</code> |

- Megjegyzések: Not in bob74. coords and archetype from S5 fm_mission_controller (ch_DLC_Casino_Back). S5: the finale shows Casino_Back_Laundry_Damage when the crew came through the laundry (state after the break-in), and switches it off at cleanup.
- Források: <code>S2</code> <code>S5:fm_mission_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20staff%20area" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
