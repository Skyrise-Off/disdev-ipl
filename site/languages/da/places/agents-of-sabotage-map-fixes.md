---
title: "Agents of Sabotage map fixes"
parent: "Agents of Sabotage"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/sabotage.html"
permalink: "/da/places/agents-of-sabotage-map-fixes.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Agents of Sabotage map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Del af »Agents of Sabotage« (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt><dd><span class="dd-code"><code>vector3(-781.4043, 1173.5452, 87.0786)</code><button type="button" class="vcopy" data-copy="vector3(-781.4043, 1173.5452, 87.0786)" data-done="Kopieret" aria-label="Kopiér vector3(-781.4043, 1173.5452, 87.0786)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Indgangspunkt</dt><dd><span class="dd-code"><code>vector4(-781.4043, 1173.5452, 87.0786, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-781.4043, 1173.5452, 87.0786, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(-781.4043, 1173.5452, 87.0786, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ikke registreret endnu: denne vector4 bruger heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.fix.base</code><button type="button" class="vcopy" data-copy="sabotage.fix.base" data-done="Kopieret" aria-label="Kopiér sabotage.fix.base" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Hvad du kan ændre {#change}

Her er intet at indstille, bortset fra at slå det til eller fra.

### Slå til eller fra

Indlæses som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
Config.Interiors['sabotage.fix.base'] = {
    -- intet at vælge her, kun til eller fra
}

-- server: samme valg for alle spillere, beholdes efter en genstart
exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt><dd><code>world</code></dd></div><div><dt>DLC-pakke</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Laveste build</dt><dd><code>3407</code></dd></div><div><dt>Indlæses som standard</dt><dd>Ja</dd></div><div><dt>Kan slås fra</dt><dd>Ja</dd></div><div><dt>Archetype</dt><dd><span class="muted">ikke registreret (ingen MLO-kontrol for denne interiør)</span></dd></div><div><dt>Radius</dt><dd><code>60</code></dd></div><div><dt>Kontrolleret i spillet</dt><dd><span class="muted">Ikke testet i spillet endnu</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">indlæses af bob74_ipl uden export (dlc_agents/base.lua)</span></dd></div></dl>

**IPL'er**

- Altid indlæst: <code>m24_2_legacy_fixes</code> <code>m24_2_hanger_additions</code>

- Noter: IPLs spread over the map; coords = m24_2_legacy_fixes centre (site only). m24_2_hanger_additions replaces m24_2_mp2024_02_additions (in no dump and no game script): S5 building_controller loads it with the legacy fixes.
- Kilder: <code>S1</code> <code>S5:building_controller</code> <code>S6:bob74_ipl/dlc_agents/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Agents%20of%20Sabotage%20map%20fixes" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
