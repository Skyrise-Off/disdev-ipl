---
title: "Drug Wars map fixes"
parent: "Los Santos Drug Wars"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/drugwars.html"
permalink: "/sv/places/drug-wars-map-fixes.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Drug Wars map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Del av ”Los Santos Drug Wars” (Los Santos Drug Wars).</p></div>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt><dd><span class="dd-code"><code>vector3(607.3692, -419.2767, 28.5655)</code><button type="button" class="vcopy" data-copy="vector3(607.3692, -419.2767, 28.5655)" data-done="Kopierat" aria-label="Kopiera vector3(607.3692, -419.2767, 28.5655)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Ingångspunkt</dt><dd><span class="dd-code"><code>vector4(599.0, -426.12, 24.74, 266.1)</code><button type="button" class="vcopy" data-copy="vector4(599.0, -426.12, 24.74, 266.1)" data-done="Kopierat" aria-label="Kopiera vector4(599.0, -426.12, 24.74, 266.1)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>drugwars.fix.base</code><button type="button" class="vcopy" data-copy="drugwars.fix.base" data-done="Kopierat" aria-label="Kopiera drugwars.fix.base" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Vad du kan ändra {#change}

Här finns inget att ställa in, förutom att slå på eller av.

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['drugwars.fix.base'] = {
    -- inget att välja här, bara på eller av
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt><dd><code>world</code></dd></div><div><dt>DLC-paket</dt><dd><code>mpchristmas3</code> <span class="muted">Los Santos Drug Wars</span></dd></div><div><dt>Lägsta build</dt><dd><code>2802</code></dd></div><div><dt>Laddas som standard</dt><dd>Ja</dd></div><div><dt>Kan stängas av</dt><dd>Ja</dd></div><div><dt>Archetype</dt><dd><span class="muted">inte registrerad (ingen MLO-kontroll för den här interiören)</span></dd></div><div><dt>Radie</dt><dd><code>60</code></dd></div><div><dt>Kontrollerad i spelet</dt><dd><span class="muted">Inte testad i spelet ännu</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">laddas av bob74_ipl utan export (dlc_drugwars/base.lua)</span></dd></div></dl>

**IPL:er**

- Alltid laddade: <code>xm3_collision_fixes</code> <code>xm3_sum2_fix</code> <code>xm3_security_fix</code>

- Anteckningar: IPLs spread over the map; coords for the site and debug only.
- Källor: <code>S1</code> <code>S6:bob74_ipl/dlc_drugwars/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Drug%20Wars%20map%20fixes" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
