---
title: "Humane Labs drain grill"
parent: "Base game world"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/world.html"
permalink: "/sv/places/humane-labs-drain-grill.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Humane Labs drain grill



<p class="dd-place-sentence">Del av ”Base game” (Base game world).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(3832.9, 3665.5, -23.4)</code><button type="button" class="vcopy" data-copy="vector3(3832.9, 3665.5, -23.4)" data-done="Kopierat" aria-label="Kopiera vector3(3832.9, 3665.5, -23.4)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(3832.9, 3665.5, -23.4, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3832.9, 3665.5, -23.4, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(3832.9, 3665.5, -23.4, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">inte registrerad ännu: denna vector4 använder heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.state.chemgrill</code><button type="button" class="vcopy" data-copy="world.state.chemgrill" data-done="Kopierat" aria-label="Kopiera world.state.chemgrill" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Laddas som standard: Nej.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.state.chemgrill', true)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.state.chemgrill', true)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('world.state.chemgrill', true)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Stil

<div class="dd-values"><span class="dd-value is-default">Closed <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.state.chemgrill', { style = 'closed' })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('world.state.chemgrill', { style = 'closed' })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Open<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.state.chemgrill', { style = 'open' })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('world.state.chemgrill', { style = 'open' })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['world.state.chemgrill'] = {
    style = 'closed', -- Stil: Closed / Open
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetStyle('world.state.chemgrill', { style = 'closed' })
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>world</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>1</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Nej</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">inte registrerad (ingen MLO-kontroll för den här interiören)</span></dd> </div><div><dt>Radie</dt> <dd><code>60</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">finns inte i bob74_ipl</span></dd> </div></dl>

**Stilar**

| Stil | IPL:er |
|---|---|
| <code>closed</code> <span class="dd-tag">standard</span> | <code>chemgrill_grp1</code> |
| <code>open</code> | — |

- Anteckningar: Not in bob74. S5 building_controller (the states the story missions set; state 0 = the map before the mission). Off by default: turn it on to show one state; the first style is the map as the game shows it before the mission. Buildings 83 of the table.
- Källor: <code>S1</code> <code>S5:building_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Humane%20Labs%20drain%20grill" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
