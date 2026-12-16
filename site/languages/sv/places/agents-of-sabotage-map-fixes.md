---
title: "Agents of Sabotage map fixes"
parent: "Agents of Sabotage"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/sabotage.html"
permalink: "/sv/places/agents-of-sabotage-map-fixes.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Agents of Sabotage map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Del av ”Agents of Sabotage” (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt><dd><span class="dd-code"><code>vector3(-781.4043, 1173.5452, 87.0786)</code><button type="button" class="vcopy" data-copy="vector3(-781.4043, 1173.5452, 87.0786)" data-done="Kopierat" aria-label="Kopiera vector3(-781.4043, 1173.5452, 87.0786)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Ingångspunkt</dt><dd><span class="dd-code"><code>vector4(-781.4043, 1173.5452, 87.0786, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-781.4043, 1173.5452, 87.0786, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(-781.4043, 1173.5452, 87.0786, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">inte registrerad ännu: denna vector4 använder heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.fix.base</code><button type="button" class="vcopy" data-copy="sabotage.fix.base" data-done="Kopierat" aria-label="Kopiera sabotage.fix.base" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Vad du kan ändra {#change}

Här finns inget att ställa in, förutom att slå på eller av.

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['sabotage.fix.base'] = {
    -- inget att välja här, bara på eller av
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt><dd><code>world</code></dd></div><div><dt>DLC-paket</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Lägsta build</dt><dd><code>3407</code></dd></div><div><dt>Laddas som standard</dt><dd>Ja</dd></div><div><dt>Kan stängas av</dt><dd>Ja</dd></div><div><dt>Archetype</dt><dd><span class="muted">inte registrerad (ingen MLO-kontroll för den här interiören)</span></dd></div><div><dt>Radie</dt><dd><code>60</code></dd></div><div><dt>Kontrollerad i spelet</dt><dd><span class="muted">Inte testad i spelet ännu</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">laddas av bob74_ipl utan export (dlc_agents/base.lua)</span></dd></div></dl>

**IPL:er**

- Alltid laddade: <code>m24_2_legacy_fixes</code> <code>m24_2_hanger_additions</code>

- Anteckningar: IPLs spread over the map; coords = m24_2_legacy_fixes centre (site only). m24_2_hanger_additions replaces m24_2_mp2024_02_additions (in no dump and no game script): S5 building_controller loads it with the legacy fixes.
- Källor: <code>S1</code> <code>S5:building_controller</code> <code>S6:bob74_ipl/dlc_agents/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Agents%20of%20Sabotage%20map%20fixes" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
