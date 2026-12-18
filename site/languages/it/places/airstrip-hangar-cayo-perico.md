---
title: "Airstrip hangar (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/cayoperico.html"
permalink: "/it/places/airstrip-hangar-cayo-perico.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Airstrip hangar (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.hangar.airstrip/1-full.webp' | relative_url }}" alt="Airstrip hangar (Cayo Perico), schermata presa nel gioco" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.hangar.airstrip/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.hangar.airstrip/2-card.webp' | relative_url }}" alt="Airstrip hangar (Cayo Perico), vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.hangar.airstrip/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.hangar.airstrip/3-card.webp' | relative_url }}" alt="Airstrip hangar (Cayo Perico), vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermate del gioco di DisDev. Contenuti del gioco © Rockstar Games / Take-Two Interactive. Queste immagini non sono sotto licenza MIT.</figcaption></figure>

<p class="dd-place-sentence">Parte di «The Cayo Perico Heist» (Cayo Perico).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(4439.82, -4461.72, 4.7)</code><button type="button" class="vcopy" data-copy="vector3(4439.82, -4461.72, 4.7)" data-done="Copiato" aria-label="Copia vector3(4439.82, -4461.72, 4.7)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(4439.82, -4461.72, 4.7, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(4439.82, -4461.72, 4.7, 0.0)" data-done="Copiato" aria-label="Copia vector4(4439.82, -4461.72, 4.7, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">non ancora registrato: questo vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.hangar.airstrip</code><button type="button" class="vcopy" data-copy="cayoperico.hangar.airstrip" data-done="Copiato" aria-label="Copia cayoperico.hangar.airstrip" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

Qui non c'è nulla da regolare, tranne accenderlo o spegnerlo.

### Accenderlo o spegnerlo

Questo luogo fa sempre parte della mappa: non c'è un interruttore per spegnerlo.

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['cayoperico.hangar.airstrip'] = {
    -- qui non c'è nulla da scegliere, solo acceso o spento
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
local interior = exports['disdev-ipl']:GetInterior('cayoperico.hangar.airstrip')
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>cayoperico</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Build minima</dt> <dd><code>2189</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>No <span class="muted">(viene con {ID})</span></dd> </div><div><dt>Archetipo</dt> <dd><code>h4_airstrip_hanger</code></dd> </div><div><dt>Raggio</dt> <dd><code>60</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">non presente in bob74_ipl</span></dd> </div></dl>

- Note: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. Listing only: no entity set.
- Fonti: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Airstrip%20hangar" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
