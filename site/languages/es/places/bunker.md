---
title: "Bunker"
parent: "Bunkers"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/es/interiors/gunrunning.html"
permalink: "/es/places/bunker.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bunker

<div class="dd-place-head"><a class="dd-place-pic" href="https://gta.fandom.com/wiki/Bunkers" target="_blank" rel="noopener" title="Bunkers (GTA Wiki)"><img src="https://static.wikia.nocookie.net/gtawiki/images/f/f9/Gunrunning-GTAO-OfficialScreen-Bunker.jpg/revision/latest/scale-to-width-down/480" alt="" width="200" height="113" loading="lazy" decoding="async"></a><p class="dd-place-sentence">Forma parte de «Gunrunning» (Bunkers).</p></div>

<p class="dd-warn-small">Aún no probado en el juego. Los datos proceden de los archivos del juego y de bob74_ipl: pruébalo primero en un servidor de pruebas.</p>

## Dónde está {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt><dd><span class="dd-code"><code>vector3(892.6384, -3245.8664, -98.2645)</code><button type="button" class="vcopy" data-copy="vector3(892.6384, -3245.8664, -98.2645)" data-done="Copiado" aria-label="Copiar vector3(892.6384, -3245.8664, -98.2645)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto de entrada</dt><dd><span class="dd-code"><code>vector4(890.55, -3245.86, -98.27, 91.6)</code><button type="button" class="vcopy" data-copy="vector4(890.55, -3245.86, -98.27, 91.6)" data-done="Copiado" aria-label="Copiar vector4(890.55, -3245.86, -98.27, 91.6)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato sacado de los archivos del juego, aún no medido en el juego</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>gunrunning.bunker.main</code><button type="button" class="vcopy" data-copy="gunrunning.bunker.main" data-done="Copiado" aria-label="Copiar gunrunning.bunker.main" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Lo que puedes cambiar {#change}

### Encenderlo o apagarlo

Cargado por defecto: Sí.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Cada línea de abajo es una elección. Ponla entre las llaves de `Config.Interiors['id'] = { }` en `config.lua`; el ejemplo completo las agrupa.

### Estilo

<div class="dd-values"><span class="dd-value is-default">Grey <span class="dd-tag">por defecto</span><button type="button" class="vcopy" data-copy="style = 'grey'" data-done="Copiado" aria-label="Copiar style = 'grey'" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Blue<button type="button" class="vcopy" data-copy="style = 'blue'" data-done="Copiado" aria-label="Copiar style = 'blue'" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Yellow<button type="button" class="vcopy" data-copy="style = 'yellow'" data-done="Copiado" aria-label="Copiar style = 'yellow'" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Variantes

**Equipment level**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">por defecto</span><button type="button" class="vcopy" data-copy="variants = { tier = 'standard' }" data-done="Copiado" aria-label="Copiar variants = { tier = 'standard' }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Upgraded<button type="button" class="vcopy" data-copy="variants = { tier = 'upgrade' }" data-done="Copiado" aria-label="Copiar variants = { tier = 'upgrade' }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Security**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">por defecto</span><button type="button" class="vcopy" data-copy="variants = { security = 'standard' }" data-done="Copiado" aria-label="Copiar variants = { security = 'standard' }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Upgraded<button type="button" class="vcopy" data-copy="variants = { security = 'upgrade' }" data-done="Copiado" aria-label="Copiar variants = { security = 'upgrade' }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opciones

| Opción | Cargado por defecto | Línea para copiar |
|---|---|---|
| Office | Sí | <span class="dd-code"><code>options = { office = false }</code><button type="button" class="vcopy" data-copy="options = { office = false }" data-done="Copiado" aria-label="Copiar options = { office = false }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Office closed | No | <span class="dd-code"><code>options = { officelocked = true }</code><button type="button" class="vcopy" data-copy="options = { officelocked = true }" data-done="Copiado" aria-label="Copiar options = { officelocked = true }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gun locker | Sí | <span class="dd-code"><code>options = { locker = false }</code><button type="button" class="vcopy" data-copy="options = { locker = false }" data-done="Copiado" aria-label="Copiar options = { locker = false }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range lights | Sí | <span class="dd-code"><code>options = { rangelights = false }</code><button type="button" class="vcopy" data-copy="options = { rangelights = false }" data-done="Copiado" aria-label="Copiar options = { rangelights = false }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range wall | No | <span class="dd-code"><code>options = { rangewall = true }</code><button type="button" class="vcopy" data-copy="options = { rangewall = true }" data-done="Copiado" aria-label="Copiar options = { rangewall = true }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range closed | No | <span class="dd-code"><code>options = { rangelocked = true }</code><button type="button" class="vcopy" data-copy="options = { rangelocked = true }" data-done="Copiado" aria-label="Copiar options = { rangelocked = true }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Schematics | No | <span class="dd-code"><code>options = { schematics = true }</code><button type="button" class="vcopy" data-copy="options = { schematics = true }" data-done="Copiado" aria-label="Copiar options = { schematics = true }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Sí | <span class="dd-code"><code>options = { exteriors = false }</code><button type="button" class="vcopy" data-copy="options = { exteriors = false }" data-done="Copiado" aria-label="Copiar options = { exteriors = false }" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Ejemplo completo {#example}

```lua
-- config.lua: tus elecciones, aplicadas en cada inicio
Config.Interiors['gunrunning.bunker.main'] = {
    style = 'grey', -- Estilo: Grey / Blue / Yellow
    variants = {
        tier = 'standard', -- Equipment level: Standard / Upgraded
        security = 'standard', -- Security: Standard / Upgraded
    },
    options = {
        office = true, -- Office
        officelocked = false, -- Office closed
        locker = true, -- Gun locker
        rangelights = true, -- Shooting range lights
        rangewall = false, -- Shooting range wall
        rangelocked = false, -- Shooting range closed
        schematics = false, -- Schematics
        exteriors = true, -- Exterior
    },
}

-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'grey' })

-- cliente: coloca tus propios objetos cuando el interior esté listo
exports['disdev-ipl']:OnReady('gunrunning.bunker.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Detalles técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt><dd><code>online</code></dd></div><div><dt>Pack DLC</dt><dd><code>mpgunrunning</code> <span class="muted">Gunrunning</span></dd></div><div><dt>Build mínima</dt><dd><code>1604</code></dd></div><div><dt>Cargado por defecto</dt><dd>Sí</dd></div><div><dt>Se puede desactivar</dt><dd>Sí</dd></div><div><dt>Arquetipo</dt><dd><code>gr_grdlc_int_02</code></dd></div><div><dt>Radio</dt><dd><code>120</code></dd></div><div><dt>Comprobado en el juego</dt><dd><span class="muted">Aún no probado en el juego</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetGunrunningBunkerObject</code></dd></div></dl>

**IPL**

- Siempre cargados: <code>gr_grdlc_interior_placement_interior_1_grdlc_int_02_milo_</code>

**Estilos**

| Estilo | Entity sets |
|---|---|
| <code>grey</code> <span class="dd-tag">por defecto</span> | <code>Bunker_Style_A</code> |
| <code>blue</code> | <code>Bunker_Style_B</code> |
| <code>yellow</code> | <code>Bunker_Style_C</code> |

**Variantes**

| Grupo | Valores | Entity sets |
|---|---|---|
| <code>tier</code> | <code>standard</code> <span class="dd-tag">por defecto</span> | <code>standard_bunker_set</code> |
|  | <code>upgrade</code> | <code>upgrade_bunker_set</code> |
| <code>security</code> | <code>standard</code> <span class="dd-tag">por defecto</span> | <code>standard_security_set</code> |
|  | <code>upgrade</code> | <code>security_upgrade</code> |

**Opciones**

| Opción | Cargado por defecto | Entity sets |
|---|---|---|
| <code>office</code> | Sí | <code>Office_Upgrade_set</code> |
| <code>officelocked</code> | No | <code>Office_blocker_set</code> |
| <code>locker</code> | Sí | <code>gun_locker_upgrade</code> |
| <code>rangelights</code> | Sí | <code>gun_range_lights</code> |
| <code>rangewall</code> | No | <code>gun_wall_blocker</code> |
| <code>rangelocked</code> | No | <code>gun_range_blocker_set</code> |
| <code>schematics</code> | No | <code>Gun_schematic_set</code> |
| <code>exteriors</code> | Sí | IPL: <code>gr_case0_bunkerclosed</code> <code>gr_case1_bunkerclosed</code> <code>gr_case2_bunkerclosed</code> <code>gr_case3_bunkerclosed</code> <code>gr_case4_bunkerclosed</code> <code>gr_case5_bunkerclosed</code> <code>gr_case6_bunkerclosed</code> <code>gr_case7_bunkerclosed</code> <code>gr_case9_bunkerclosed</code> <code>gr_case10_bunkerclosed</code> <code>gr_case11_bunkerclosed</code> |

- Notas: Exterior entrances (bob74 comments): Desert 848.6,2996.6; Smoke Tree 2126.8,3335.0; Scrapyard 2493.7,3140.4; Oilfields 481.0,2995.1; Raton Canyon -391.3,4363.7; Grapeseed 1824.0,4708.1; Farmhouse 1570.4,2254.5; Paleto -783.1,5934.7; Route 68 24.4,2959.7; Zancudo -3058.7,3329.2; Great Ocean -3180.5,1374.2.
- Fuentes: <code>S2</code> <code>S6:bob74_ipl/dlc_gunrunning/bunkers</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bunker" target="_blank" rel="noopener">Imágenes en la GTA Wiki</a>

</details>
