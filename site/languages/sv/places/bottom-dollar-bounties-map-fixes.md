---
title: "Bottom Dollar Bounties map fixes"
parent: "Bottom Dollar Bounties"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/bounties.html"
permalink: "/sv/places/bottom-dollar-bounties-map-fixes.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bottom Dollar Bounties map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Del av ”Bottom Dollar Bounties” (Bottom Dollar Bounties).</p></div>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt><dd><span class="dd-code"><code>vector3(84.4053, 943.1965, 32.6665)</code><button type="button" class="vcopy" data-copy="vector3(84.4053, 943.1965, 32.6665)" data-done="Kopierat" aria-label="Kopiera vector3(84.4053, 943.1965, 32.6665)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Ingångspunkt</dt><dd><span class="dd-code"><code>vector4(84.4053, 943.1965, 32.6665, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(84.4053, 943.1965, 32.6665, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(84.4053, 943.1965, 32.6665, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">inte registrerad ännu: denna vector4 använder heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>bounties.fix.base</code><button type="button" class="vcopy" data-copy="bounties.fix.base" data-done="Kopierat" aria-label="Kopiera bounties.fix.base" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Vad du kan ändra {#change}

Här finns inget att ställa in, förutom att slå på eller av.

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('bounties.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('bounties.fix.base', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('bounties.fix.base', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['bounties.fix.base'] = {
    -- inget att välja här, bara på eller av
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('bounties.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt><dd><code>world</code></dd></div><div><dt>DLC-paket</dt><dd><code>mp2024_01</code> <span class="muted">Bottom Dollar Bounties</span></dd></div><div><dt>Lägsta build</dt><dd><code>3258</code></dd></div><div><dt>Laddas som standard</dt><dd>Ja</dd></div><div><dt>Kan stängas av</dt><dd>Ja</dd></div><div><dt>Archetype</dt><dd><span class="muted">inte registrerad (ingen MLO-kontroll för den här interiören)</span></dd></div><div><dt>Radie</dt><dd><code>60</code></dd></div><div><dt>Kontrollerad i spelet</dt><dd><span class="muted">Inte testad i spelet ännu</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">laddas av bob74_ipl utan export (dlc_bounties/base.lua)</span></dd></div></dl>

**IPL:er**

- Alltid laddade: <code>m24_1_legacyfixes</code> <code>m24_1_pizzasigns</code>

- Anteckningar: IPLs spread over the map; coords = m24_1_legacyfixes centre (site only).
- Källor: <code>S1</code> <code>S6:bob74_ipl/dlc_bounties/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bottom%20Dollar%20Bounties%20map%20fixes" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
