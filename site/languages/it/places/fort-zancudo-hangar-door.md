---
title: "Fort Zancudo hangar door"
parent: "Agents of Sabotage"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/sabotage.html"
permalink: "/it/places/fort-zancudo-hangar-door.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Fort Zancudo hangar door

<div class="dd-place-head"><p class="dd-place-sentence">Parte di «Agents of Sabotage» (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt><dd><span class="dd-code"><code>vector3(-2632.43, 2963.23, 8.5)</code><button type="button" class="vcopy" data-copy="vector3(-2632.43, 2963.23, 8.5)" data-done="Copiato" aria-label="Copia vector3(-2632.43, 2963.23, 8.5)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto di ingresso</dt><dd><span class="dd-code"><code>vector4(-2632.43, 2963.23, 8.5, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-2632.43, 2963.23, 8.5, 0.0)" data-done="Copiato" aria-label="Copia vector4(-2632.43, 2963.23, 8.5, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">non ancora registrato: questo vector4 usa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.world.hangardoor</code><button type="button" class="vcopy" data-copy="sabotage.world.hangardoor" data-done="Copiato" aria-label="Copia sabotage.world.hangardoor" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Cosa puoi cambiare {#change}

Qui non c'è nulla da regolare, tranne accenderlo o spegnerlo.

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['sabotage.world.hangardoor'] = {
    -- qui non c'è nulla da scegliere, solo acceso o spento
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt><dd><code>world</code></dd></div><div><dt>Pacchetto DLC</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Build minima</dt><dd><code>3407</code></dd></div><div><dt>Caricato di default</dt><dd>Sì</dd></div><div><dt>Disattivabile</dt><dd>Sì</dd></div><div><dt>Archetipo</dt><dd><span class="muted">non registrato (nessun controllo MLO per questo interno)</span></dd></div><div><dt>Raggio</dt><dd><code>60</code></dd></div><div><dt>Verificato in gioco</dt><dd><span class="muted">Non ancora testato in gioco</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetAgentsHangarDoor</code></dd></div></dl>

**IPL**

- Sempre caricati: <code>m24_2_prop_m42_hangerdoor_02a</code>

- Fonti: <code>S1</code> <code>S6:bob74_ipl/dlc_agents/hangar_door</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Fort%20Zancudo%20hangar%20door" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
