---
title: "Special cargo warehouse (small)"
parent: "Executive offices"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/executive.html"
permalink: "/it/places/special-cargo-warehouse-small.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Special cargo warehouse (small)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/executive.warehouse.small/1-full.webp' | relative_url }}" alt="Special cargo warehouse (small), schermata presa nel gioco" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/executive.warehouse.small/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/executive.warehouse.small/2-card.webp' | relative_url }}" alt="Special cargo warehouse (small), vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/executive.warehouse.small/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/executive.warehouse.small/3-card.webp' | relative_url }}" alt="Special cargo warehouse (small), vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermate del gioco di DisDev. Contenuti del gioco © Rockstar Games / Take-Two Interactive. Queste immagini non sono sotto licenza MIT.</figcaption></figure>

<p class="dd-place-sentence">Parte di «Further Adventures in Finance and Felony» (Executive offices).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(1095.0, -3100.0, -40.0)</code><button type="button" class="vcopy" data-copy="vector3(1095.0, -3100.0, -40.0)" data-done="Copiato" aria-label="Copia vector3(1095.0, -3100.0, -40.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(1094.99, -3101.78, -39.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1094.99, -3101.78, -39.0, 0.0)" data-done="Copiato" aria-label="Copia vector4(1094.99, -3101.78, -39.0, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato preso dai file del gioco, non ancora misurato in gioco</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>executive.warehouse.small</code><button type="button" class="vcopy" data-copy="executive.warehouse.small" data-done="Copiato" aria-label="Copia executive.warehouse.small" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

Qui non c'è nulla da regolare, tranne accenderlo o spegnerlo.

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['executive.warehouse.small'] = {
    -- qui non c'è nulla da scegliere, solo acceso o spento
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>online</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>mpexecutive</code> <span class="muted">Further Adventures in Finance and Felony</span></dd> </div><div><dt>Build minima</dt> <dd><code>1604</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>Sì</dd> </div><div><dt>Archetipo</dt> <dd><code>ex_int_warehouse_s_dlc</code></dd> </div><div><dt>Raggio</dt> <dd><code>60</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">non presente in bob74_ipl</span></dd> </div></dl>

**IPL**

- Stanza caricata dal gioco (rimossa quando si disattiva): <code>ex_exec_warehouse_placement_interior_1_int_warehouse_s_dlc_milo_</code>

- Note: Not in bob74. Listed for the site and the conflict check; entity sets (crate levels) to extract from S5.
- Fonti: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Special%20cargo%20warehouse" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
