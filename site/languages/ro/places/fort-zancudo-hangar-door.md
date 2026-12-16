---
title: "Fort Zancudo hangar door"
parent: "Agents of Sabotage"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/sabotage.html"
permalink: "/ro/places/fort-zancudo-hangar-door.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Fort Zancudo hangar door

<div class="dd-place-head"><p class="dd-place-sentence">Face parte din „Agents of Sabotage” (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt><dd><span class="dd-code"><code>vector3(-2632.43, 2963.23, 8.5)</code><button type="button" class="vcopy" data-copy="vector3(-2632.43, 2963.23, 8.5)" data-done="Copiat" aria-label="Copiază vector3(-2632.43, 2963.23, 8.5)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punct de intrare</dt><dd><span class="dd-code"><code>vector4(-2632.43, 2963.23, 8.5, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-2632.43, 2963.23, 8.5, 0.0)" data-done="Copiat" aria-label="Copiază vector4(-2632.43, 2963.23, 8.5, 0.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">neînregistrat încă: acest vector4 folosește heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.world.hangardoor</code><button type="button" class="vcopy" data-copy="sabotage.world.hangardoor" data-done="Copiat" aria-label="Copiază sabotage.world.hangardoor" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Ce poți schimba {#change}

Aici nu e nimic de reglat, în afară de pornire sau oprire.

### Pornește-l sau oprește-l

Încărcat implicit: Da.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['sabotage.world.hangardoor'] = {
    -- nu e nimic de ales aici, doar pornit sau oprit
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt><dd><code>world</code></dd></div><div><dt>Pachet DLC</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Build minim</dt><dd><code>3407</code></dd></div><div><dt>Încărcat implicit</dt><dd>Da</dd></div><div><dt>Poate fi dezactivat</dt><dd>Da</dd></div><div><dt>Archetype</dt><dd><span class="muted">neînregistrat (fără verificare MLO pentru acest interior)</span></dd></div><div><dt>Rază</dt><dd><code>60</code></dd></div><div><dt>Verificat în joc</dt><dd><span class="muted">Netestat încă în joc</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetAgentsHangarDoor</code></dd></div></dl>

**IPL-uri**

- Mereu încărcate: <code>m24_2_prop_m42_hangerdoor_02a</code>

- Surse: <code>S1</code> <code>S6:bob74_ipl/dlc_agents/hangar_door</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Fort%20Zancudo%20hangar%20door" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
