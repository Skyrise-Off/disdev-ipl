---
title: "FIB building lobby"
parent: "Base game world"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/world.html"
permalink: "/it/places/fib-building-lobby.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FIB building lobby

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.fiblobby/1-full.webp' | relative_url }}" alt="FIB building lobby, schermata presa nel gioco" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.fiblobby/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.fiblobby/2-card.webp' | relative_url }}" alt="FIB building lobby, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.fiblobby/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.fiblobby/3-card.webp' | relative_url }}" alt="FIB building lobby, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermate del gioco di DisDev. Contenuti del gioco © Rockstar Games / Take-Two Interactive. Queste immagini non sono sotto licenza MIT.</figcaption></figure>

<p class="dd-place-sentence">Parte di «Base game» (Base game world).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(130.85, -750.06, 48.28)</code><button type="button" class="vcopy" data-copy="vector3(130.85, -750.06, 48.28)" data-done="Copiato" aria-label="Copia vector3(130.85, -750.06, 48.28)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(136.13, -761.63, 45.75, 168.2)</code><button type="button" class="vcopy" data-copy="vector4(136.13, -761.63, 45.75, 168.2)" data-done="Copiato" aria-label="Copia vector4(136.13, -761.63, 45.75, 168.2)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato preso dai file del gioco, non ancora misurato in gioco</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.fiblobby</code><button type="button" class="vcopy" data-copy="world.fix.fiblobby" data-done="Copiato" aria-label="Copia world.fix.fiblobby" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

Qui non c'è nulla da regolare, tranne accenderlo o spegnerlo.

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.fiblobby', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.fiblobby', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('world.fix.fiblobby', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['world.fix.fiblobby'] = {
    -- qui non c'è nulla da scegliere, solo acceso o spento
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('world.fix.fiblobby', false)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>world</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Build minima</dt> <dd><code>1</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>Sì</dd> </div><div><dt>Archetipo</dt> <dd><code>v_office_lobby</code></dd> </div><div><dt>Raggio</dt> <dd><code>60</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">caricato da bob74_ipl senza export (gtav/base.lua)</span></dd> </div></dl>

**IPL**

- Sempre caricati: <code>FIBlobby</code>

- Fonti: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=FIB%20building%20lobby" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
