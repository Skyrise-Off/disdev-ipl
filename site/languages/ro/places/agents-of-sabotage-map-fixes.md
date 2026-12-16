---
title: "Agents of Sabotage map fixes"
parent: "Agents of Sabotage"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/sabotage.html"
permalink: "/ro/places/agents-of-sabotage-map-fixes.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Agents of Sabotage map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Face parte din „Agents of Sabotage” (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt><dd><span class="dd-code"><code>vector3(-781.4043, 1173.5452, 87.0786)</code><button type="button" class="vcopy" data-copy="vector3(-781.4043, 1173.5452, 87.0786)" data-done="Copiat" aria-label="Copiază vector3(-781.4043, 1173.5452, 87.0786)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punct de intrare</dt><dd><span class="dd-code"><code>vector4(-781.4043, 1173.5452, 87.0786, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-781.4043, 1173.5452, 87.0786, 0.0)" data-done="Copiat" aria-label="Copiază vector4(-781.4043, 1173.5452, 87.0786, 0.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">neînregistrat încă: acest vector4 folosește heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.fix.base</code><button type="button" class="vcopy" data-copy="sabotage.fix.base" data-done="Copiat" aria-label="Copiază sabotage.fix.base" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Ce poți schimba {#change}

Aici nu e nimic de reglat, în afară de pornire sau oprire.

### Pornește-l sau oprește-l

Încărcat implicit: Da.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['sabotage.fix.base'] = {
    -- nu e nimic de ales aici, doar pornit sau oprit
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt><dd><code>world</code></dd></div><div><dt>Pachet DLC</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Build minim</dt><dd><code>3407</code></dd></div><div><dt>Încărcat implicit</dt><dd>Da</dd></div><div><dt>Poate fi dezactivat</dt><dd>Da</dd></div><div><dt>Archetype</dt><dd><span class="muted">neînregistrat (fără verificare MLO pentru acest interior)</span></dd></div><div><dt>Rază</dt><dd><code>60</code></dd></div><div><dt>Verificat în joc</dt><dd><span class="muted">Netestat încă în joc</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">încărcat de bob74_ipl fără export (dlc_agents/base.lua)</span></dd></div></dl>

**IPL-uri**

- Mereu încărcate: <code>m24_2_legacy_fixes</code> <code>m24_2_hanger_additions</code>

- Note: IPLs spread over the map; coords = m24_2_legacy_fixes centre (site only). m24_2_hanger_additions replaces m24_2_mp2024_02_additions (in no dump and no game script): S5 building_controller loads it with the legacy fixes.
- Surse: <code>S1</code> <code>S5:building_controller</code> <code>S6:bob74_ipl/dlc_agents/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Agents%20of%20Sabotage%20map%20fixes" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
