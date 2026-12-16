---
title: "The Chop Shop map fixes"
parent: "The Chop Shop"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/es/interiors/chopshop.html"
permalink: "/es/places/the-chop-shop-map-fixes.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Chop Shop map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Forma parte de «The Chop Shop» (The Chop Shop).</p></div>

<p class="dd-warn-small">Aún no probado en el juego. Los datos proceden de los archivos del juego y de bob74_ipl: pruébalo primero en un servidor de pruebas.</p>

## Dónde está {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt><dd><span class="dd-code"><code>vector3(-195.5238, -1514.6427, 25.2062)</code><button type="button" class="vcopy" data-copy="vector3(-195.5238, -1514.6427, 25.2062)" data-done="Copiado" aria-label="Copiar vector3(-195.5238, -1514.6427, 25.2062)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto de entrada</dt><dd><span class="dd-code"><code>vector4(-195.5238, -1514.6427, 25.2062, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-195.5238, -1514.6427, 25.2062, 0.0)" data-done="Copiado" aria-label="Copiar vector4(-195.5238, -1514.6427, 25.2062, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">aún no registrado: este vector4 usa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>chopshop.fix.base</code><button type="button" class="vcopy" data-copy="chopshop.fix.base" data-done="Copiado" aria-label="Copiar chopshop.fix.base" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Lo que puedes cambiar {#change}

Aquí no hay nada que ajustar, salvo encenderlo o apagarlo.

### Encenderlo o apagarlo

Cargado por defecto: Sí.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Ejemplo completo {#example}

```lua
-- config.lua: tus elecciones, aplicadas en cada inicio
Config.Interiors['chopshop.fix.base'] = {
    -- nada que elegir aquí, solo encender o apagar
}

-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalles técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt><dd><code>world</code></dd></div><div><dt>Pack DLC</dt><dd><code>mp2023_02</code> <span class="muted">The Chop Shop</span></dd></div><div><dt>Build mínima</dt><dd><code>3095</code></dd></div><div><dt>Cargado por defecto</dt><dd>Sí</dd></div><div><dt>Se puede desactivar</dt><dd>Sí</dd></div><div><dt>Arquetipo</dt><dd><span class="muted">no registrado (sin comprobación de MLO para este interior)</span></dd></div><div><dt>Radio</dt><dd><code>60</code></dd></div><div><dt>Comprobado en el juego</dt><dd><span class="muted">Aún no probado en el juego</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">cargado por bob74_ipl sin export (dlc_chopshop/base.lua)</span></dd></div></dl>

**IPL**

- Siempre cargados: <code>m23_2_acp_collision_fixes_01</code> <code>m23_2_acp_collision_fixes_02</code> <code>m23_2_tug_collision</code> <code>m23_2_hei_yacht_collision_fixes</code> <code>m23_2_vinewood_garage</code>

- Notas: IPLs spread over the map (m23_2_acp_collision_fixes_01 is on Cayo Perico); coords = m23_2_legacy_fixes position (site only). m23_2_legacy_fixes and m23_2_submarine_sand exist in S1 but are not loaded by bob74.
- Fuentes: <code>S1</code> <code>S6:bob74_ipl/dlc_chopshop/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=The%20Chop%20Shop%20map%20fixes" target="_blank" rel="noopener">Imágenes en la GTA Wiki</a>

</details>
