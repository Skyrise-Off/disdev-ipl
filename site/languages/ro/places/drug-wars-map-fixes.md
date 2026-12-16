---
title: "Drug Wars map fixes"
parent: "Los Santos Drug Wars"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/drugwars.html"
permalink: "/ro/places/drug-wars-map-fixes.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Drug Wars map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Face parte din „Los Santos Drug Wars” (Los Santos Drug Wars).</p></div>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt><dd><span class="dd-code"><code>vector3(607.3692, -419.2767, 28.5655)</code><button type="button" class="vcopy" data-copy="vector3(607.3692, -419.2767, 28.5655)" data-done="Copiat" aria-label="Copiază vector3(607.3692, -419.2767, 28.5655)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punct de intrare</dt><dd><span class="dd-code"><code>vector4(599.0, -426.12, 24.74, 266.1)</code><button type="button" class="vcopy" data-copy="vector4(599.0, -426.12, 24.74, 266.1)" data-done="Copiat" aria-label="Copiază vector4(599.0, -426.12, 24.74, 266.1)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punct candidat luat din fișierele jocului, încă nemăsurat în joc</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>drugwars.fix.base</code><button type="button" class="vcopy" data-copy="drugwars.fix.base" data-done="Copiat" aria-label="Copiază drugwars.fix.base" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Ce poți schimba {#change}

Aici nu e nimic de reglat, în afară de pornire sau oprire.

### Pornește-l sau oprește-l

Încărcat implicit: Da.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['drugwars.fix.base'] = {
    -- nu e nimic de ales aici, doar pornit sau oprit
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt><dd><code>world</code></dd></div><div><dt>Pachet DLC</dt><dd><code>mpchristmas3</code> <span class="muted">Los Santos Drug Wars</span></dd></div><div><dt>Build minim</dt><dd><code>2802</code></dd></div><div><dt>Încărcat implicit</dt><dd>Da</dd></div><div><dt>Poate fi dezactivat</dt><dd>Da</dd></div><div><dt>Archetype</dt><dd><span class="muted">neînregistrat (fără verificare MLO pentru acest interior)</span></dd></div><div><dt>Rază</dt><dd><code>60</code></dd></div><div><dt>Verificat în joc</dt><dd><span class="muted">Netestat încă în joc</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">încărcat de bob74_ipl fără export (dlc_drugwars/base.lua)</span></dd></div></dl>

**IPL-uri**

- Mereu încărcate: <code>xm3_collision_fixes</code> <code>xm3_sum2_fix</code> <code>xm3_security_fix</code>

- Note: IPLs spread over the map; coords for the site and debug only.
- Surse: <code>S1</code> <code>S6:bob74_ipl/dlc_drugwars/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Drug%20Wars%20map%20fixes" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
