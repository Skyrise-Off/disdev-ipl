---
title: "Money Fronts map fixes and additions"
parent: "Money Fronts"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/es/interiors/moneyfronts.html"
permalink: "/es/places/money-fronts-map-fixes-and-additions.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Money Fronts map fixes and additions

<div class="dd-place-head"><p class="dd-place-sentence">Forma parte de «Money Fronts» (Money Fronts).</p></div>

<p class="dd-warn-small">Aún no probado en el juego. Los datos proceden de los archivos del juego y de bob74_ipl: pruébalo primero en un servidor de pruebas.</p>

## Dónde está {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt><dd><span class="dd-code"><code>vector3(928.5667, 1634.6355, 34.8689)</code><button type="button" class="vcopy" data-copy="vector3(928.5667, 1634.6355, 34.8689)" data-done="Copiado" aria-label="Copiar vector3(928.5667, 1634.6355, 34.8689)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto de entrada</dt><dd><span class="dd-code"><code>vector4(928.5667, 1634.6355, 34.8689, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(928.5667, 1634.6355, 34.8689, 0.0)" data-done="Copiado" aria-label="Copiar vector4(928.5667, 1634.6355, 34.8689, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">aún no registrado: este vector4 usa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>moneyfronts.fix.base</code><button type="button" class="vcopy" data-copy="moneyfronts.fix.base" data-done="Copiado" aria-label="Copiar moneyfronts.fix.base" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Lo que puedes cambiar {#change}

Aquí no hay nada que ajustar, salvo encenderlo o apagarlo.

### Encenderlo o apagarlo

Cargado por defecto: Sí.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Ejemplo completo {#example}

```lua
-- config.lua: tus elecciones, aplicadas en cada inicio
Config.Interiors['moneyfronts.fix.base'] = {
    -- nada que elegir aquí, solo encender o apagar
}

-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalles técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt><dd><code>world</code></dd></div><div><dt>Pack DLC</dt><dd><code>mp2025_01</code> <span class="muted">Money Fronts</span></dd></div><div><dt>Build mínima</dt><dd><code>3570</code></dd></div><div><dt>Cargado por defecto</dt><dd>Sí</dd></div><div><dt>Se puede desactivar</dt><dd>Sí</dd></div><div><dt>Arquetipo</dt><dd><span class="muted">no registrado (sin comprobación de MLO para este interior)</span></dd></div><div><dt>Radio</dt><dd><code>60</code></dd></div><div><dt>Comprobado en el juego</dt><dd><span class="muted">Aún no probado en el juego</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">cargado por bob74_ipl sin export (dlc_money/base.lua)</span></dd></div></dl>

**IPL**

- Siempre cargados: <code>m25_1_legacy_fixes</code> <code>m25_1_bobcat</code> <code>m25_1_garage</code> <code>m25_1_quikpharma</code>

- Notas: IPLs spread over the map; coords = m25_1_legacy_fixes centre (site only). m25_1_mp2025_01_additions removed (in no dump and no game script): the other IPLs S5 building_controller loads with the legacy fixes (car wash, heli tours, Smoke on the Water) belong to moneyfronts.carwash.main and moneyfronts.office.main (option exteriors).
- Fuentes: <code>S1</code> <code>S5:building_controller</code> <code>S6:bob74_ipl/dlc_money/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Money%20Fronts%20map%20fixes%20and%20additions" target="_blank" rel="noopener">Imágenes en la GTA Wiki</a>

</details>
