---
title: "Michael’s garage"
parent: "Story mode"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/story.html"
permalink: "/it/places/michaels-garage.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Michael’s garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.garage.michael/1-full.webp' | relative_url }}" alt="Michael’s garage, schermata presa nel gioco" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.garage.michael/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.garage.michael/2-card.webp' | relative_url }}" alt="Michael’s garage, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.garage.michael/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.garage.michael/3-card.webp' | relative_url }}" alt="Michael’s garage, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermate del gioco di DisDev. Contenuti del gioco © Rockstar Games / Take-Two Interactive. Queste immagini non sono sotto licenza MIT.</figcaption></figure>

<p class="dd-place-sentence">Parte di «Base game» (Story mode).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(-811.33, 187.51, 71.47)</code><button type="button" class="vcopy" data-copy="vector3(-811.33, 187.51, 71.47)" data-done="Copiato" aria-label="Copia vector3(-811.33, 187.51, 71.47)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(-811.33, 187.51, 71.47, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-811.33, 187.51, 71.47, 0.0)" data-done="Copiato" aria-label="Copia vector4(-811.33, 187.51, 71.47, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">non ancora registrato: questo vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.garage.michael</code><button type="button" class="vcopy" data-copy="story.garage.michael" data-done="Copiato" aria-label="Copia story.garage.michael" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

### Accenderlo o spegnerlo

Questo luogo fa sempre parte della mappa: non c'è un interruttore per spegnerlo.

Ogni pulsante copia una riga completa che funziona da sola (script del server, le stesse scelte di config.lua). L'esempio completo qui sotto riunisce tutto.

### Opzioni

| Opzione | Caricato di default | Riga da copiare |
|---|---|---|
| Scuba gear | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('story.garage.michael', { options = { scuba = true } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['story.garage.michael'] = {
    options = {
        scuba = false, -- Scuba gear
    },
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
local interior = exports['disdev-ipl']:GetInterior('story.garage.michael')

-- client: posiziona i tuoi oggetti quando l'interno è pronto
exports['disdev-ipl']:OnReady('story.garage.michael', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>world</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Build minima</dt> <dd><code>1</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>No <span class="muted">(fa sempre parte della mappa)</span></dd> </div><div><dt>Archetipo</dt> <dd><code>v_michael_garage</code></dd> </div><div><dt>Raggio</dt> <dd><code>60</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetMichaelObject</code></dd> </div></dl>

**Opzioni**

| Opzione | Caricato di default | Entity set |
|---|---|---|
| <code>scuba</code> | No | <code>V_Michael_Scuba</code> |

- Fonti: <code>S2</code> <code>S6:bob74_ipl/gtav/michael</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Michael's%20garage" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
