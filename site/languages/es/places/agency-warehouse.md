---
title: "Agency warehouse"
parent: "The Contract"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/es/interiors/contract.html"
permalink: "/es/places/agency-warehouse.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Agency warehouse

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/contract.warehouse.main/1-full.webp' | relative_url }}" alt="Agency warehouse, captura tomada en el juego" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/contract.warehouse.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/contract.warehouse.main/2-card.webp' | relative_url }}" alt="Agency warehouse, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/contract.warehouse.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/contract.warehouse.main/3-card.webp' | relative_url }}" alt="Agency warehouse, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturas del juego por DisDev. Contenido del juego © Rockstar Games / Take-Two Interactive. Estas imágenes no están bajo la licencia MIT.</figcaption></figure>

<p class="dd-place-sentence">Forma parte de «The Contract» (The Contract).</p>

<p class="dd-warn-small">Aún no probado en el juego. Los datos proceden de los archivos del juego y de bob74_ipl: pruébalo primero en un servidor de pruebas.</p>

## Dónde está {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(2920.0, 4470.0, -100.0)</code><button type="button" class="vcopy" data-copy="vector3(2920.0, 4470.0, -100.0)" data-done="Copiado" aria-label="Copiar vector3(2920.0, 4470.0, -100.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto de entrada</dt> <dd><span class="dd-code"><code>vector4(2920.0, 4470.0, -100.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2920.0, 4470.0, -100.0, 0.0)" data-done="Copiado" aria-label="Copiar vector4(2920.0, 4470.0, -100.0, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">aún no registrado: este vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>contract.warehouse.main</code><button type="button" class="vcopy" data-copy="contract.warehouse.main" data-done="Copiado" aria-label="Copiar contract.warehouse.main" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Lo que puedes cambiar {#change}

Aquí no hay nada que ajustar, salvo encenderlo o apagarlo.

### Encenderlo o apagarlo

Cargado por defecto: Sí.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Ejemplo completo {#example}

```lua
-- config.lua: tus elecciones, aplicadas en cada inicio
Config.Interiors['contract.warehouse.main'] = {
    -- nada que elegir aquí, solo encender o apagar
}

-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalles técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>online</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mpsecurity</code> <span class="muted">The Contract</span></dd> </div><div><dt>Build mínima</dt> <dd><code>2545</code></dd> </div><div><dt>Cargado por defecto</dt> <dd>Sí</dd> </div><div><dt>Se puede desactivar</dt> <dd>Sí</dd> </div><div><dt>Arquetipo</dt> <dd><code>sf_dlc_warehouse_sec</code></dd> </div><div><dt>Radio</dt> <dd><code>80</code></dd> </div><div><dt>Comprobado en el juego</dt> <dd><span class="muted">Aún no probado en el juego</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">no está en bob74_ipl</span></dd> </div></dl>

**IPL**

- Siempre cargados: <code>sf_int_placement_sec_interior_7_dlc_warehouse_sec_milo_</code>

- Notas: Not in bob74. Mission interior of The Contract. Listing only: no entity set declared (S9).
- Fuentes: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Agency%20warehouse" target="_blank" rel="noopener">Imágenes en la GTA Wiki</a>

</details>
