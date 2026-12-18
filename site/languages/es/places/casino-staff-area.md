---
title: "Casino staff area"
parent: "The Diamond Casino Heist"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/es/interiors/casinoheist.html"
permalink: "/es/places/casino-staff-area.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Casino staff area

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casinoheist.back.main/1-full.webp' | relative_url }}" alt="Casino staff area, captura tomada en el juego" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casinoheist.back.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.back.main/2-card.webp' | relative_url }}" alt="Casino staff area, vista 2" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturas del juego por DisDev. Contenido del juego © Rockstar Games / Take-Two Interactive. Estas imágenes no están bajo la licencia MIT.</figcaption></figure>

<p class="dd-place-sentence">Forma parte de «The Diamond Casino Heist» (The Diamond Casino Heist).</p>

<p class="dd-warn-small">Aún no probado en el juego. Los datos proceden de los archivos del juego y de bob74_ipl: pruébalo primero en un servidor de pruebas.</p>

## Dónde está {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(2523.4, -270.0, -58.7)</code><button type="button" class="vcopy" data-copy="vector3(2523.4, -270.0, -58.7)" data-done="Copiado" aria-label="Copiar vector3(2523.4, -270.0, -58.7)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto de entrada</dt> <dd><span class="dd-code"><code>vector4(2517.65, -263.4, -55.12, 10.3)</code><button type="button" class="vcopy" data-copy="vector4(2517.65, -263.4, -55.12, 10.3)" data-done="Copiado" aria-label="Copiar vector4(2517.65, -263.4, -55.12, 10.3)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato sacado de los archivos del juego, aún no medido en el juego</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casinoheist.back.main</code><button type="button" class="vcopy" data-copy="casinoheist.back.main" data-done="Copiado" aria-label="Copiar casinoheist.back.main" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Lo que puedes cambiar {#change}

### Encenderlo o apagarlo

Cargado por defecto: Sí.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Cada botón copia una línea completa que funciona sola (script de servidor, las mismas opciones que config.lua). El ejemplo completo de abajo lo agrupa todo.

### Opciones

| Opción | Cargado por defecto | Línea para copiar |
|---|---|---|
| laundrydamage | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Ejemplo completo {#example}

```lua
-- config.lua: tus elecciones, aplicadas en cada inicio
Config.Interiors['casinoheist.back.main'] = {
    options = {
        laundrydamage = false, -- laundrydamage
    },
}

-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)

-- cliente: coloca tus propios objetos cuando el interior esté listo
exports['disdev-ipl']:OnReady('casinoheist.back.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Detalles técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>online</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mpheist3</code> <span class="muted">The Diamond Casino Heist</span></dd> </div><div><dt>Build mínima</dt> <dd><code>2060</code></dd> </div><div><dt>Cargado por defecto</dt> <dd>Sí</dd> </div><div><dt>Se puede desactivar</dt> <dd>Sí</dd> </div><div><dt>Arquetipo</dt> <dd><code>ch_dlc_casino_back</code></dd> </div><div><dt>Radio</dt> <dd><code>80</code></dd> </div><div><dt>Comprobado en el juego</dt> <dd><span class="muted">Aún no probado en el juego</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">no está en bob74_ipl</span></dd> </div></dl>

**IPL**

- Sala cargada por el juego (se elimina al desactivar): <code>ch_int_placement_ch_interior_3_dlc_casino_back_milo_</code>

**Opciones**

| Opción | Cargado por defecto | Entity sets |
|---|---|---|
| <code>laundrydamage</code> | No | <code>Casino_Back_Laundry_Damage</code> |

- Notas: Not in bob74. coords and archetype from S5 fm_mission_controller (ch_DLC_Casino_Back). S5: the finale shows Casino_Back_Laundry_Damage when the crew came through the laundry (state after the break-in), and switches it off at cleanup.
- Fuentes: <code>S2</code> <code>S5:fm_mission_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20staff%20area" target="_blank" rel="noopener">Imágenes en la GTA Wiki</a>

</details>
