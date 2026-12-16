---
title: "Hangar"
parent: "Hangars"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/smuggler.html"
permalink: "/it/places/hangar.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Hangar



<p class="dd-place-sentence">Parte di «Smuggler’s Run» (Hangars).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(-1267.0, -3013.135, -49.5)</code><button type="button" class="vcopy" data-copy="vector3(-1267.0, -3013.135, -49.5)" data-done="Copiato" aria-label="Copia vector3(-1267.0, -3013.135, -49.5)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(-1253.66, -2998.8, -48.49, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1253.66, -2998.8, -48.49, 0.0)" data-done="Copiato" aria-label="Copia vector4(-1253.66, -2998.8, -48.49, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato preso dai file del gioco, non ancora misurato in gioco</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>smuggler.hangar.main</code><button type="button" class="vcopy" data-copy="smuggler.hangar.main" data-done="Copiato" aria-label="Copia smuggler.hangar.main" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Ogni pulsante copia una riga completa che funziona da sola (script del server, le stesse scelte di config.lua). L'esempio completo qui sotto riunisce tutto.

### Tinta

valore da 0 a 9, predefinito 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Gruppi di tinte

| Gruppo | Valori | Riga da copiare |
|---|---|---|
| Decal | valore da 0 a 9, predefinito 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crane | valore da 0 a 9, predefinito 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Workshop area | valore da 0 a 9, predefinito 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bedroom | valore da 0 a 9, predefinito 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light fittings | valore da 0 a 2, predefinito 2 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

### Varianti

**Floor**

<div class="dd-values"><span class="dd-value is-default">Plain <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'plain' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'plain' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Raw<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'raw' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'raw' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Decal**

<div class="dd-values"><span class="dd-value is-default">Decal 1 <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal1' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal1' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal2' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal2' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal3' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal3' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal4' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal4' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal5' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal5' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal6' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal6' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal7' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal7' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal8' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal8' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal9' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal9' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Office**

<div class="dd-values"><span class="dd-value is-default">Basic <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'basic' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'basic' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Modern<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'modern' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'modern' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditional<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'traditional' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'traditional' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bedroom**

<div class="dd-values"><span class="dd-value is-default">Modern <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'modern' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'modern' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditional<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'traditional' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'traditional' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Blinds**

<div class="dd-values"><span class="dd-value is-default">Open <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'open' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'open' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Closed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'closed' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'closed' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Ceiling lights**

<div class="dd-values"><span class="dd-value is-default">Yellow <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'yellow' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'yellow' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'b' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'b' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">C<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'c' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'c' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Wall lights**

<div class="dd-values"><span class="dd-value is-default">Neutral <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'neutral' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'neutral' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint01' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint01' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint02' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint02' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint03' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint03' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint04' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint04' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint05' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint05' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint06' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint06' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint07' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint07' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint08' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint08' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint09' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint09' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opzioni

| Opzione | Caricato di default | Riga da copiare |
|---|---|---|
| Shell | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crane | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Workshop area | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bedroom tint | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light fittings | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['smuggler.hangar.main'] = {
    tint = 1, -- Tinta: 0-9
    tints = {
        decal = 1, -- Decal: 0-9
        crane = 1, -- Crane: 0-9
        modarea = 1, -- Workshop area: 0-9
        bedroom = 1, -- Bedroom: 0-9
        fakelights = 2, -- Light fittings: 0-2
    },
    variants = {
        floor = 'plain', -- Floor: Plain / Raw
        decal = 'decal1', -- Decal: 9 valori
        office = 'basic', -- Office: Basic / Modern / Traditional
        bedroom = 'modern', -- Bedroom: Modern / Traditional
        blinds = 'open', -- Blinds: Open / Closed
        ceilinglights = 'yellow', -- Ceiling lights: Yellow / B / C
        walllights = 'neutral', -- Wall lights: 10 valori
    },
    options = {
        shell = true, -- Shell
        crane = true, -- Crane
        modarea = true, -- Workshop area
        bedroomtint = true, -- Bedroom tint
        fakelights = true, -- Light fittings
        clutter = false, -- Clutter
    },
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)

-- client: posiziona i tuoi oggetti quando l'interno è pronto
exports['disdev-ipl']:OnReady('smuggler.hangar.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>online</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>mpsmuggler</code> <span class="muted">Smuggler’s Run</span></dd> </div><div><dt>Build minima</dt> <dd><code>1604</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>Sì</dd> </div><div><dt>Archetipo</dt> <dd><code>sm_smugdlc_int_01</code></dd> </div><div><dt>Raggio</dt> <dd><code>120</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetSmugglerHangarObject</code></dd> </div></dl>

**IPL**

- Sempre caricati: <code>sm_smugdlc_interior_placement_interior_0_smugdlc_int_01_milo_</code>

**Tinta**: <code>set_tint_shell</code> (valore da 0 a 9, predefinito 1)

**Gruppi di tinte**

| Gruppo | Entity set |
|---|---|
| <code>decal</code> | <code>set_floor_decal_1</code> <code>set_floor_decal_2</code> <code>set_floor_decal_3</code> <code>set_floor_decal_4</code> <code>set_floor_decal_5</code> <code>set_floor_decal_6</code> <code>set_floor_decal_7</code> <code>set_floor_decal_8</code> <code>set_floor_decal_9</code> (valore da 0 a 9, predefinito 1) |
| <code>crane</code> | <code>set_crane_tint</code> (valore da 0 a 9, predefinito 1) |
| <code>modarea</code> | <code>set_modarea</code> (valore da 0 a 9, predefinito 1) |
| <code>bedroom</code> | <code>set_bedroom_tint</code> (valore da 0 a 9, predefinito 1) |
| <code>fakelights</code> | <code>set_lighting_tint_props</code> (valore da 0 a 2, predefinito 2) |

<details markdown="1">
<summary>Varianti (31)</summary>

| Gruppo | Valori | Entity set |
|---|---|---|
| <code>floor</code> | <code>plain</code> <span class="dd-tag">predefinito</span> | <code>set_floor_1</code> |
|  | <code>raw</code> | <code>set_floor_2</code> |
| <code>decal</code> | <code>decal1</code> <span class="dd-tag">predefinito</span> | <code>set_floor_decal_1</code> |
|  | <code>decal2</code> | <code>set_floor_decal_2</code> |
|  | <code>decal3</code> | <code>set_floor_decal_3</code> |
|  | <code>decal4</code> | <code>set_floor_decal_4</code> |
|  | <code>decal5</code> | <code>set_floor_decal_5</code> |
|  | <code>decal6</code> | <code>set_floor_decal_6</code> |
|  | <code>decal7</code> | <code>set_floor_decal_7</code> |
|  | <code>decal8</code> | <code>set_floor_decal_8</code> |
|  | <code>decal9</code> | <code>set_floor_decal_9</code> |
| <code>office</code> | <code>basic</code> <span class="dd-tag">predefinito</span> | <code>set_office_basic</code> |
|  | <code>modern</code> | <code>set_office_modern</code> |
|  | <code>traditional</code> | <code>set_office_traditional</code> |
| <code>bedroom</code> | <code>modern</code> <span class="dd-tag">predefinito</span> | <code>set_bedroom_modern</code> |
|  | <code>traditional</code> | <code>set_bedroom_traditional</code> |
| <code>blinds</code> | <code>open</code> <span class="dd-tag">predefinito</span> | <code>set_bedroom_blinds_open</code> |
|  | <code>closed</code> | <code>set_bedroom_blinds_closed</code> |
| <code>ceilinglights</code> | <code>yellow</code> <span class="dd-tag">predefinito</span> | <code>set_lighting_hangar_a</code> |
|  | <code>b</code> | <code>set_lighting_hangar_b</code> |
|  | <code>c</code> | <code>set_lighting_hangar_c</code> |
| <code>walllights</code> | <code>neutral</code> <span class="dd-tag">predefinito</span> | <code>set_lighting_wall_neutral</code> |
|  | <code>tint01</code> | <code>set_lighting_wall_tint01</code> |
|  | <code>tint02</code> | <code>set_lighting_wall_tint02</code> |
|  | <code>tint03</code> | <code>set_lighting_wall_tint03</code> |
|  | <code>tint04</code> | <code>set_lighting_wall_tint04</code> |
|  | <code>tint05</code> | <code>set_lighting_wall_tint05</code> |
|  | <code>tint06</code> | <code>set_lighting_wall_tint06</code> |
|  | <code>tint07</code> | <code>set_lighting_wall_tint07</code> |
|  | <code>tint08</code> | <code>set_lighting_wall_tint08</code> |
|  | <code>tint09</code> | <code>set_lighting_wall_tint09</code> |

</details>

**Opzioni**

| Opzione | Caricato di default | Entity set |
|---|---|---|
| <code>shell</code> | Sì | <code>set_tint_shell</code> |
| <code>crane</code> | Sì | <code>set_crane_tint</code> |
| <code>modarea</code> | Sì | <code>set_modarea</code> |
| <code>bedroomtint</code> | Sì | <code>set_bedroom_tint</code> |
| <code>fakelights</code> | Sì | <code>set_lighting_tint_props</code> |
| <code>clutter</code> | No | <code>set_bedroom_clutter</code> |

- Note: Shell tint default not recorded from bob74 (1 used). Which floor set is 'plain' to check in game.
- Fonti: <code>S2</code> <code>S6:bob74_ipl/dlc_smuggler/hangar</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20hangar" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
