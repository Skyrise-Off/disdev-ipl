---
title: "Kortz Center sewers"
parent: "The Kortz Center Heist"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/es/interiors/kortz.html"
permalink: "/es/places/kortz-center-sewers.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center sewers

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.sewers/1-full.webp' | relative_url }}" alt="Kortz Center sewers, captura tomada en el juego" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.sewers/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.sewers/2-card.webp' | relative_url }}" alt="Kortz Center sewers, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.sewers/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.sewers/3-card.webp' | relative_url }}" alt="Kortz Center sewers, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturas del juego por DisDev. Contenido del juego © Rockstar Games / Take-Two Interactive. Estas imágenes no están bajo la licencia MIT.</figcaption></figure>

<p class="dd-place-sentence">Forma parte de «The Kortz Center Heist» (The Kortz Center Heist).</p>

<p class="dd-warn-small">Aún no probado en el juego. Los datos proceden de los archivos del juego y de bob74_ipl: pruébalo primero en un servidor de pruebas.</p>

## Dónde está {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(2675.3, 5927.8, -65.6)</code><button type="button" class="vcopy" data-copy="vector3(2675.3, 5927.8, -65.6)" data-done="Copiado" aria-label="Copiar vector3(2675.3, 5927.8, -65.6)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto de entrada</dt> <dd><span class="dd-code"><code>vector4(2675.3, 5927.8, -65.6, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2675.3, 5927.8, -65.6, 0.0)" data-done="Copiado" aria-label="Copiar vector4(2675.3, 5927.8, -65.6, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">aún no registrado: este vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.sewers</code><button type="button" class="vcopy" data-copy="kortz.interior.sewers" data-done="Copiado" aria-label="Copiar kortz.interior.sewers" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Lo que puedes cambiar {#change}

### Encenderlo o apagarlo

Este lugar forma siempre parte del mapa: no hay interruptor para apagarlo.

Cada botón copia una línea completa que funciona sola (script de servidor, las mismas opciones que config.lua). El ejemplo completo de abajo lo agrupa todo.

### Opciones

<details markdown="1">
<summary>Opciones (20)</summary>

| Opción | Cargado por defecto | Línea para copiar |
|---|---|---|
| Gate 1A | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 1B | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 1C | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2A | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2B | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2C | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3A | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3B | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3C | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3D | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3E | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4B | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4C | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4E | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5A | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5C | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5E | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6C | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6D | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6E | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Ejemplo completo {#example}

```lua
-- config.lua: tus elecciones, aplicadas en cada inicio
Config.Interiors['kortz.interior.sewers'] = {
    options = {
        gate_01a = false, -- Gate 1A
        gate_01b = false, -- Gate 1B
        gate_01c = false, -- Gate 1C
        gate_02a = false, -- Gate 2A
        gate_02b = false, -- Gate 2B
        gate_02c = false, -- Gate 2C
        gate_03a = false, -- Gate 3A
        gate_03b = false, -- Gate 3B
        gate_03c = false, -- Gate 3C
        gate_03d = false, -- Gate 3D
        gate_03e = false, -- Gate 3E
        gate_04b = false, -- Gate 4B
        gate_04c = false, -- Gate 4C
        gate_04e = false, -- Gate 4E
        gate_05a = false, -- Gate 5A
        gate_05c = false, -- Gate 5C
        gate_05e = false, -- Gate 5E
        gate_06c = false, -- Gate 6C
        gate_06d = false, -- Gate 6D
        gate_06e = false, -- Gate 6E
    },
}

-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.sewers')

-- cliente: coloca tus propios objetos cuando el interior esté listo
exports['disdev-ipl']:OnReady('kortz.interior.sewers', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Detalles técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>online</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Build mínima</dt> <dd><code>3889</code></dd> </div><div><dt>Cargado por defecto</dt> <dd>Sí</dd> </div><div><dt>Se puede desactivar</dt> <dd>No <span class="muted">(siempre forma parte del mapa)</span></dd> </div><div><dt>Arquetipo</dt> <dd><code>m26_1_int_sewers_access</code></dd> </div><div><dt>Radio</dt> <dd><code>120</code></dd> </div><div><dt>Comprobado en el juego</dt> <dd><span class="muted">Aún no probado en el juego</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzSewers</code></dd> </div></dl>

<details markdown="1">
<summary>Opciones (20)</summary>

| Opción | Cargado por defecto | Entity sets |
|---|---|---|
| <code>gate_01a</code> | No | <code>set_gate_01a</code> |
| <code>gate_01b</code> | No | <code>set_gate_01b</code> |
| <code>gate_01c</code> | No | <code>set_gate_01c</code> |
| <code>gate_02a</code> | No | <code>set_gate_02a</code> |
| <code>gate_02b</code> | No | <code>set_gate_02b</code> |
| <code>gate_02c</code> | No | <code>set_gate_02c</code> |
| <code>gate_03a</code> | No | <code>set_gate_03a</code> |
| <code>gate_03b</code> | No | <code>set_gate_03b</code> |
| <code>gate_03c</code> | No | <code>set_gate_03c</code> |
| <code>gate_03d</code> | No | <code>set_gate_03d</code> |
| <code>gate_03e</code> | No | <code>set_gate_03e</code> |
| <code>gate_04b</code> | No | <code>set_gate_04b</code> |
| <code>gate_04c</code> | No | <code>set_gate_04c</code> |
| <code>gate_04e</code> | No | <code>set_gate_04e</code> |
| <code>gate_05a</code> | No | <code>set_gate_05a</code> |
| <code>gate_05c</code> | No | <code>set_gate_05c</code> |
| <code>gate_05e</code> | No | <code>set_gate_05e</code> |
| <code>gate_06c</code> | No | <code>set_gate_06c</code> |
| <code>gate_06d</code> | No | <code>set_gate_06d</code> |
| <code>gate_06e</code> | No | <code>set_gate_06e</code> |

</details>

- Notas: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). bob74 has no LoadDefault here (no gate applied). Which gates make a sensible default route: to check in game or in S5 (fm_content_kortz_*).
- Fuentes: <code>S5:freemode</code> <code>S6:bob74_ipl/dlc_kortz/sewers</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20sewers" target="_blank" rel="noopener">Imágenes en la GTA Wiki</a>

</details>
