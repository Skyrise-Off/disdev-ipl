---
title: "Money Fronts map fixes and additions"
parent: "Money Fronts"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/moneyfronts.html"
permalink: "/it/places/money-fronts-map-fixes-and-additions.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Money Fronts map fixes and additions

<div class="dd-place-head"><p class="dd-place-sentence">Parte di «Money Fronts» (Money Fronts).</p></div>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt><dd><span class="dd-code"><code>vector3(928.5667, 1634.6355, 34.8689)</code><button type="button" class="vcopy" data-copy="vector3(928.5667, 1634.6355, 34.8689)" data-done="Copiato" aria-label="Copia vector3(928.5667, 1634.6355, 34.8689)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto di ingresso</dt><dd><span class="dd-code"><code>vector4(928.5667, 1634.6355, 34.8689, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(928.5667, 1634.6355, 34.8689, 0.0)" data-done="Copiato" aria-label="Copia vector4(928.5667, 1634.6355, 34.8689, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">non ancora registrato: questo vector4 usa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>moneyfronts.fix.base</code><button type="button" class="vcopy" data-copy="moneyfronts.fix.base" data-done="Copiato" aria-label="Copia moneyfronts.fix.base" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Cosa puoi cambiare {#change}

Qui non c'è nulla da regolare, tranne accenderlo o spegnerlo.

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['moneyfronts.fix.base'] = {
    -- qui non c'è nulla da scegliere, solo acceso o spento
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt><dd><code>world</code></dd></div><div><dt>Pacchetto DLC</dt><dd><code>mp2025_01</code> <span class="muted">Money Fronts</span></dd></div><div><dt>Build minima</dt><dd><code>3570</code></dd></div><div><dt>Caricato di default</dt><dd>Sì</dd></div><div><dt>Disattivabile</dt><dd>Sì</dd></div><div><dt>Archetipo</dt><dd><span class="muted">non registrato (nessun controllo MLO per questo interno)</span></dd></div><div><dt>Raggio</dt><dd><code>60</code></dd></div><div><dt>Verificato in gioco</dt><dd><span class="muted">Non ancora testato in gioco</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">caricato da bob74_ipl senza export (dlc_money/base.lua)</span></dd></div></dl>

**IPL**

- Sempre caricati: <code>m25_1_legacy_fixes</code> <code>m25_1_bobcat</code> <code>m25_1_garage</code> <code>m25_1_quikpharma</code>

- Note: IPLs spread over the map; coords = m25_1_legacy_fixes centre (site only). m25_1_mp2025_01_additions removed (in no dump and no game script): the other IPLs S5 building_controller loads with the legacy fixes (car wash, heli tours, Smoke on the Water) belong to moneyfronts.carwash.main and moneyfronts.office.main (option exteriors).
- Fonti: <code>S1</code> <code>S5:building_controller</code> <code>S6:bob74_ipl/dlc_money/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Money%20Fronts%20map%20fixes%20and%20additions" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
