---
title: "Other base map fixes"
parent: "Base game world"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/world.html"
permalink: "/it/places/other-base-map-fixes.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Other base map fixes

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.misc/1-full.webp' | relative_url }}" alt="Other base map fixes, schermata presa nel gioco" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.misc/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.misc/2-card.webp' | relative_url }}" alt="Other base map fixes, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.misc/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.misc/3-card.webp' | relative_url }}" alt="Other base map fixes, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermate del gioco di DisDev. Contenuti del gioco © Rockstar Games / Take-Two Interactive. Queste immagini non sono sotto licenza MIT.</figcaption></figure>

<p class="dd-place-sentence">Parte di «Base game» (Base game world).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(18.9, -638.72, 19.69)</code><button type="button" class="vcopy" data-copy="vector3(18.9, -638.72, 19.69)" data-done="Copiato" aria-label="Copia vector3(18.9, -638.72, 19.69)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(18.9, -638.72, 19.69, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(18.9, -638.72, 19.69, 0.0)" data-done="Copiato" aria-label="Copia vector4(18.9, -638.72, 19.69, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">non ancora registrato: questo vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.misc</code><button type="button" class="vcopy" data-copy="world.fix.misc" data-done="Copiato" aria-label="Copia world.fix.misc" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

Qui non c'è nulla da regolare, tranne accenderlo o spegnerlo.

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.misc', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.misc', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('world.fix.misc', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['world.fix.misc'] = {
    -- qui non c'è nulla da scegliere, solo acceso o spento
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('world.fix.misc', false)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>world</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Build minima</dt> <dd><code>1</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>Sì</dd> </div><div><dt>Archetipo</dt> <dd><span class="muted">non registrato (nessun controllo MLO per questo interno)</span></dd> </div><div><dt>Raggio</dt> <dd><code>60</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">caricato da bob74_ipl senza export (gtav/base.lua)</span></dd> </div></dl>

**IPL**

- Sempre caricati: <code>v_tunnel_hole</code> <code>Carwash_with_spinners</code> <code>id2_14_during_door</code> <code>id2_14_during1</code> <code>ch1_02_open</code> <code>methtrailer_grp1</code> <code>dt1_21_prop_lift_on</code>

- Note: IPLs spread over the map; coords = v_tunnel_hole position (site and debug only).
- Fonti: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Other%20base%20map%20fixes" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
