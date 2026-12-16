---
title: "Drug Wars map fixes"
parent: "Los Santos Drug Wars"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/drugwars.html"
permalink: "/it/places/drug-wars-map-fixes.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Drug Wars map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Parte di «Los Santos Drug Wars» (Los Santos Drug Wars).</p></div>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt><dd><span class="dd-code"><code>vector3(607.3692, -419.2767, 28.5655)</code><button type="button" class="vcopy" data-copy="vector3(607.3692, -419.2767, 28.5655)" data-done="Copiato" aria-label="Copia vector3(607.3692, -419.2767, 28.5655)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto di ingresso</dt><dd><span class="dd-code"><code>vector4(599.0, -426.12, 24.74, 266.1)</code><button type="button" class="vcopy" data-copy="vector4(599.0, -426.12, 24.74, 266.1)" data-done="Copiato" aria-label="Copia vector4(599.0, -426.12, 24.74, 266.1)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato preso dai file del gioco, non ancora misurato in gioco</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>drugwars.fix.base</code><button type="button" class="vcopy" data-copy="drugwars.fix.base" data-done="Copiato" aria-label="Copia drugwars.fix.base" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Cosa puoi cambiare {#change}

Qui non c'è nulla da regolare, tranne accenderlo o spegnerlo.

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['drugwars.fix.base'] = {
    -- qui non c'è nulla da scegliere, solo acceso o spento
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt><dd><code>world</code></dd></div><div><dt>Pacchetto DLC</dt><dd><code>mpchristmas3</code> <span class="muted">Los Santos Drug Wars</span></dd></div><div><dt>Build minima</dt><dd><code>2802</code></dd></div><div><dt>Caricato di default</dt><dd>Sì</dd></div><div><dt>Disattivabile</dt><dd>Sì</dd></div><div><dt>Archetipo</dt><dd><span class="muted">non registrato (nessun controllo MLO per questo interno)</span></dd></div><div><dt>Raggio</dt><dd><code>60</code></dd></div><div><dt>Verificato in gioco</dt><dd><span class="muted">Non ancora testato in gioco</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">caricato da bob74_ipl senza export (dlc_drugwars/base.lua)</span></dd></div></dl>

**IPL**

- Sempre caricati: <code>xm3_collision_fixes</code> <code>xm3_sum2_fix</code> <code>xm3_security_fix</code>

- Note: IPLs spread over the map; coords for the site and debug only.
- Fonti: <code>S1</code> <code>S6:bob74_ipl/dlc_drugwars/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Drug%20Wars%20map%20fixes" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
