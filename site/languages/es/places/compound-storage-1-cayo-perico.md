---
title: "Compound storage 1 (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/es/interiors/cayoperico.html"
permalink: "/es/places/compound-storage-1-cayo-perico.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Compound storage 1 (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.storage.north/1-full.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), captura tomada en el juego" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.storage.north/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.storage.north/2-card.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.storage.north/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.storage.north/3-card.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturas del juego por DisDev. Contenido del juego © Rockstar Games / Take-Two Interactive. Estas imágenes no están bajo la licencia MIT.</figcaption></figure>

<p class="dd-place-sentence">Forma parte de «The Cayo Perico Heist» (Cayo Perico).</p>

<p class="dd-warn-small">Aún no probado en el juego. Los datos proceden de los archivos del juego y de bob74_ipl: pruébalo primero en un servidor de pruebas.</p>

## Dónde está {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(5027.08, -5736.02, 16.87)</code><button type="button" class="vcopy" data-copy="vector3(5027.08, -5736.02, 16.87)" data-done="Copiado" aria-label="Copiar vector3(5027.08, -5736.02, 16.87)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto de entrada</dt> <dd><span class="dd-code"><code>vector4(5027.08, -5736.02, 16.87, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5027.08, -5736.02, 16.87, 0.0)" data-done="Copiado" aria-label="Copiar vector4(5027.08, -5736.02, 16.87, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">aún no registrado: este vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.storage.north</code><button type="button" class="vcopy" data-copy="cayoperico.storage.north" data-done="Copiado" aria-label="Copiar cayoperico.storage.north" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Lo que puedes cambiar {#change}

Aquí no hay nada que ajustar, salvo encenderlo o apagarlo.

### Encenderlo o apagarlo

Este lugar forma siempre parte del mapa: no hay interruptor para apagarlo.

## Ejemplo completo {#example}

```lua
-- config.lua: tus elecciones, aplicadas en cada inicio
Config.Interiors['cayoperico.storage.north'] = {
    -- nada que elegir aquí, solo encender o apagar
}

-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
local interior = exports['disdev-ipl']:GetInterior('cayoperico.storage.north')
```

<details class="dd-tech" markdown="1">
<summary>Detalles técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>cayoperico</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Build mínima</dt> <dd><code>2189</code></dd> </div><div><dt>Cargado por defecto</dt> <dd>Sí</dd> </div><div><dt>Se puede desactivar</dt> <dd>No <span class="muted">(viene con {ID})</span></dd> </div><div><dt>Arquetipo</dt> <dd><code>h4_dlc_island_store_2</code></dd> </div><div><dt>Radio</dt> <dd><code>60</code></dd> </div><div><dt>Comprobado en el juego</dt> <dd><span class="muted">Aún no probado en el juego</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">no está en bob74_ipl</span></dd> </div></dl>

- Notas: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. Listing only: no entity set.
- Fuentes: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20storage%201" target="_blank" rel="noopener">Imágenes en la GTA Wiki</a>

</details>
