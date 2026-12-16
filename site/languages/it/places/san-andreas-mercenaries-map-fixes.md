---
title: "San Andreas Mercenaries map fixes"
parent: "San Andreas Mercenaries"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/mercenaries.html"
permalink: "/it/places/san-andreas-mercenaries-map-fixes.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# San Andreas Mercenaries map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Parte di «San Andreas Mercenaries» (San Andreas Mercenaries).</p></div>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt><dd><span class="dd-code"><code>vector3(1745.5986, 278.1843, 23.5098)</code><button type="button" class="vcopy" data-copy="vector3(1745.5986, 278.1843, 23.5098)" data-done="Copiato" aria-label="Copia vector3(1745.5986, 278.1843, 23.5098)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto di ingresso</dt><dd><span class="dd-code"><code>vector4(1745.5986, 278.1843, 23.5098, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1745.5986, 278.1843, 23.5098, 0.0)" data-done="Copiato" aria-label="Copia vector4(1745.5986, 278.1843, 23.5098, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">non ancora registrato: questo vector4 usa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>mercenaries.fix.legacy</code><button type="button" class="vcopy" data-copy="mercenaries.fix.legacy" data-done="Copiato" aria-label="Copia mercenaries.fix.legacy" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Cosa puoi cambiare {#change}

Qui non c'è nulla da regolare, tranne accenderlo o spegnerlo.

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['mercenaries.fix.legacy'] = {
    -- qui non c'è nulla da scegliere, solo acceso o spento
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt><dd><code>world</code></dd></div><div><dt>Pacchetto DLC</dt><dd><code>mp2023_01</code> <span class="muted">San Andreas Mercenaries</span></dd></div><div><dt>Build minima</dt><dd><code>2944</code></dd></div><div><dt>Caricato di default</dt><dd>Sì</dd></div><div><dt>Disattivabile</dt><dd>Sì</dd></div><div><dt>Archetipo</dt><dd><span class="muted">non registrato (nessun controllo MLO per questo interno)</span></dd></div><div><dt>Raggio</dt><dd><code>60</code></dd></div><div><dt>Verificato in gioco</dt><dd><span class="muted">Non ancora testato in gioco</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetMercenariesFixesObject</code></dd></div></dl>

**IPL**

- Sempre caricati: <code>m23_1_legacy_fixes</code>

- Note: coords = S1 IPL centre (site and debug only).
- Fonti: <code>S1</code> <code>S6:bob74_ipl/dlc_mercenaries/fixes</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=San%20Andreas%20Mercenaries%20map%20fixes" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
