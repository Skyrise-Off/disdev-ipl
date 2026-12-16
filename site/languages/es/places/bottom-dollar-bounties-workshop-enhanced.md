---
title: "Bottom Dollar Bounties workshop (Enhanced)"
parent: "Bottom Dollar Bounties"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/es/interiors/bounties.html"
permalink: "/es/places/bottom-dollar-bounties-workshop-enhanced.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bottom Dollar Bounties workshop (Enhanced)

<div class="dd-place-head"><p class="dd-place-sentence">Forma parte de «Bottom Dollar Bounties (Enhanced)» (Bottom Dollar Bounties).</p></div>

<p class="dd-warn-small">Aún no probado en el juego. Los datos proceden de los archivos del juego y de bob74_ipl: pruébalo primero en un servidor de pruebas.</p>

## Dónde está {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt><dd><span class="dd-code"><code>vector3(649.74, -2688.76, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(649.74, -2688.76, -50.0)" data-done="Copiado" aria-label="Copiar vector3(649.74, -2688.76, -50.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto de entrada</dt><dd><span class="dd-code"><code>vector4(649.74, -2688.76, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(649.74, -2688.76, -50.0, 0.0)" data-done="Copiado" aria-label="Copiar vector4(649.74, -2688.76, -50.0, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">aún no registrado: este vector4 usa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>bounties.workshop.enhanced</code><button type="button" class="vcopy" data-copy="bounties.workshop.enhanced" data-done="Copiado" aria-label="Copiar bounties.workshop.enhanced" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Lo que puedes cambiar {#change}

Aquí no hay nada que ajustar, salvo encenderlo o apagarlo.

### Encenderlo o apagarlo

Cargado por defecto: Sí.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Ejemplo completo {#example}

```lua
-- config.lua: tus elecciones, aplicadas en cada inicio
Config.Interiors['bounties.workshop.enhanced'] = {
    -- nada que elegir aquí, solo encender o apagar
}

-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalles técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt><dd><code>online</code></dd></div><div><dt>Pack DLC</dt><dd><code>mp2024_01_g9ec</code> <span class="muted">Bottom Dollar Bounties (Enhanced)</span></dd></div><div><dt>Build mínima</dt><dd><code>3889</code></dd></div><div><dt>Cargado por defecto</dt><dd>Sí</dd></div><div><dt>Se puede desactivar</dt><dd>Sí</dd></div><div><dt>Solo Enhanced</dt><dd>Sí</dd></div><div><dt>Arquetipo</dt><dd><code>m24_1_dlc_int_mod</code></dd></div><div><dt>Radio</dt><dd><code>80</code></dd></div><div><dt>Comprobado en el juego</dt><dd><span class="muted">Aún no probado en el juego</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">no está en bob74_ipl</span></dd></div></dl>

**IPL**

- Siempre cargados: <code>m24_1_int_placement_m24_1_g9ec_interior_0_dlc_int_mod_milo_</code>

- Notas: Not in bob74. Interior of the Enhanced edition only (pack mp2024_01_g9ec). Listing only: no entity set.
- Fuentes: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bottom%20Dollar%20Bounties%20workshop" target="_blank" rel="noopener">Imágenes en la GTA Wiki</a>

</details>
