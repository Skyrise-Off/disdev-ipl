---
title: "The Music Locker (Diamond Casino)"
parent: "Cayo Perico"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/cayoperico.html"
permalink: "/it/places/the-music-locker-diamond-casino.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Music Locker (Diamond Casino)

<div class="dd-place-head"><p class="dd-place-sentence">Parte di «The Cayo Perico Heist» (Cayo Perico).</p></div>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt><dd><span class="dd-code"><code>vector3(1550.0, 250.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(1550.0, 250.0, -50.0)" data-done="Copiato" aria-label="Copia vector3(1550.0, 250.0, -50.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto di ingresso</dt><dd><span class="dd-code"><code>vector4(1569.25, 248.98, -45.38, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1569.25, 248.98, -45.38, 0.0)" data-done="Copiato" aria-label="Copia vector4(1569.25, 248.98, -45.38, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato preso dai file del gioco, non ancora misurato in gioco</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>cayoperico.musiclocker.main</code><button type="button" class="vcopy" data-copy="cayoperico.musiclocker.main" data-done="Copiato" aria-label="Copia cayoperico.musiclocker.main" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Cosa puoi cambiare {#change}

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('cayoperico.musiclocker.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('cayoperico.musiclocker.main', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('cayoperico.musiclocker.main', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Ogni riga qui sotto è una scelta. Mettila tra le graffe di `Config.Interiors['id'] = { }` in `config.lua`; l'esempio completo le riunisce.

### Varianti

**Sound system**

<div class="dd-values"><span class="dd-value is-default">Basic <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="variants = { speakers = 'basic' }" data-done="Copiato" aria-label="Copia variants = { speakers = 'basic' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Upgraded<button type="button" class="vcopy" data-copy="variants = { speakers = 'upgrade' }" data-done="Copiato" aria-label="Copia variants = { speakers = 'upgrade' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**DJ decks**

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="variants = { turntables = 'style01' }" data-done="Copiato" aria-label="Copia variants = { turntables = 'style01' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { turntables = 'style02' }" data-done="Copiato" aria-label="Copia variants = { turntables = 'style02' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { turntables = 'style03' }" data-done="Copiato" aria-label="Copia variants = { turntables = 'style03' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { turntables = 'style04' }" data-done="Copiato" aria-label="Copia variants = { turntables = 'style04' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Palms Trax<button type="button" class="vcopy" data-copy="variants = { turntables = 'palmstraxx' }" data-done="Copiato" aria-label="Copia variants = { turntables = 'palmstraxx' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Keinemusik<button type="button" class="vcopy" data-copy="variants = { turntables = 'keinemusik' }" data-done="Copiato" aria-label="Copia variants = { turntables = 'keinemusik' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Moodymann<button type="button" class="vcopy" data-copy="variants = { turntables = 'moodymann' }" data-done="Copiato" aria-label="Copia variants = { turntables = 'moodymann' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Droplet lights**

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="variants = { droplets = 'style01' }" data-done="Copiato" aria-label="Copia variants = { droplets = 'style01' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { droplets = 'style02' }" data-done="Copiato" aria-label="Copia variants = { droplets = 'style02' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { droplets = 'style03' }" data-done="Copiato" aria-label="Copia variants = { droplets = 'style03' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { droplets = 'style04' }" data-done="Copiato" aria-label="Copia variants = { droplets = 'style04' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Nessuno <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="variants = { droplets = false }" data-done="Copiato" aria-label="Copia variants = { droplets = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Neon tubes**

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="variants = { neons = 'style01' }" data-done="Copiato" aria-label="Copia variants = { neons = 'style01' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { neons = 'style02' }" data-done="Copiato" aria-label="Copia variants = { neons = 'style02' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { neons = 'style03' }" data-done="Copiato" aria-label="Copia variants = { neons = 'style03' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { neons = 'style04' }" data-done="Copiato" aria-label="Copia variants = { neons = 'style04' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Nessuno <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="variants = { neons = false }" data-done="Copiato" aria-label="Copia variants = { neons = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Light bands**

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="variants = { bands = 'style01' }" data-done="Copiato" aria-label="Copia variants = { bands = 'style01' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { bands = 'style02' }" data-done="Copiato" aria-label="Copia variants = { bands = 'style02' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { bands = 'style03' }" data-done="Copiato" aria-label="Copia variants = { bands = 'style03' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { bands = 'style04' }" data-done="Copiato" aria-label="Copia variants = { bands = 'style04' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Nessuno <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="variants = { bands = false }" data-done="Copiato" aria-label="Copia variants = { bands = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Lasers**

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="variants = { lasers = 'style01' }" data-done="Copiato" aria-label="Copia variants = { lasers = 'style01' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { lasers = 'style02' }" data-done="Copiato" aria-label="Copia variants = { lasers = 'style02' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { lasers = 'style03' }" data-done="Copiato" aria-label="Copia variants = { lasers = 'style03' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Style 4 <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="variants = { lasers = 'style04' }" data-done="Copiato" aria-label="Copia variants = { lasers = 'style04' }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opzioni

| Opzione | Caricato di default | Riga da copiare |
|---|---|---|
| Security | Sì | <span class="dd-code"><code>options = { security = false }</code><button type="button" class="vcopy" data-copy="options = { security = false }" data-done="Copiato" aria-label="Copia options = { security = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Podium | Sì | <span class="dd-code"><code>options = { podium = false }</code><button type="button" class="vcopy" data-copy="options = { podium = false }" data-done="Copiato" aria-label="Copia options = { podium = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bar | Sì | <span class="dd-code"><code>options = { bar = false }</code><button type="button" class="vcopy" data-copy="options = { bar = false }" data-done="Copiato" aria-label="Copia options = { bar = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Screen | Sì | <span class="dd-code"><code>options = { screen = false }</code><button type="button" class="vcopy" data-copy="options = { screen = false }" data-done="Copiato" aria-label="Copia options = { screen = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Screen lights | No | <span class="dd-code"><code>options = { lightsscreen = true }</code><button type="button" class="vcopy" data-copy="options = { lightsscreen = true }" data-done="Copiato" aria-label="Copia options = { lightsscreen = true }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Palms Trax poster | Sì | <span class="dd-code"><code>options = { poster_palmstraxx = false }</code><button type="button" class="vcopy" data-copy="options = { poster_palmstraxx = false }" data-done="Copiato" aria-label="Copia options = { poster_palmstraxx = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Moodymann poster | Sì | <span class="dd-code"><code>options = { poster_moodymann = false }</code><button type="button" class="vcopy" data-copy="options = { poster_moodymann = false }" data-done="Copiato" aria-label="Copia options = { poster_moodymann = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Keinemusik poster | Sì | <span class="dd-code"><code>options = { poster_keinemusik = false }</code><button type="button" class="vcopy" data-copy="options = { poster_keinemusik = false }" data-done="Copiato" aria-label="Copia options = { poster_keinemusik = false }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| DJ lighting | No | <span class="dd-code"><code>options = { djlighting = true }</code><button type="button" class="vcopy" data-copy="options = { djlighting = true }" data-done="Copiato" aria-label="Copia options = { djlighting = true }" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['cayoperico.musiclocker.main'] = {
    variants = {
        speakers = 'basic', -- Sound system: Basic / Upgraded
        turntables = 'style01', -- DJ decks: 7 valori
        droplets = false, -- Droplet lights: Style 1 / Style 2 / Style 3 / Style 4
        neons = false, -- Neon tubes: Style 1 / Style 2 / Style 3 / Style 4
        bands = false, -- Light bands: Style 1 / Style 2 / Style 3 / Style 4
        lasers = 'style04', -- Lasers: Style 1 / Style 2 / Style 3 / Style 4
    },
    options = {
        security = true, -- Security
        podium = true, -- Podium
        bar = true, -- Bar
        screen = true, -- Screen
        lightsscreen = false, -- Screen lights
        poster_palmstraxx = true, -- Palms Trax poster
        poster_moodymann = true, -- Moodymann poster
        poster_keinemusik = true, -- Keinemusik poster
        djlighting = false, -- DJ lighting
    },
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('cayoperico.musiclocker.main', false)

-- client: posiziona i tuoi oggetti quando l'interno è pronto
exports['disdev-ipl']:OnReady('cayoperico.musiclocker.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt><dd><code>online</code></dd></div><div><dt>Pacchetto DLC</dt><dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd></div><div><dt>Build minima</dt><dd><code>2189</code></dd></div><div><dt>Caricato di default</dt><dd>Sì</dd></div><div><dt>Disattivabile</dt><dd>Sì</dd></div><div><dt>Archetipo</dt><dd><code>h4_dlc_int_02_h4</code></dd></div><div><dt>Raggio</dt><dd><code>80</code></dd></div><div><dt>Verificato in gioco</dt><dd><span class="muted">Non ancora testato in gioco</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetCayoPericoNightclub</code></dd></div></dl>

**IPL**

- Stanza caricata dal gioco (rimossa quando si disattiva): <code>h4_int_placement_h4_interior_1_dlc_int_02_h4_milo_</code>

<details markdown="1">
<summary>Varianti (25)</summary>

| Gruppo | Valori | Entity set |
|---|---|---|
| <code>speakers</code> | <code>basic</code> <span class="dd-tag">predefinito</span> | <code>int01_ba_equipment_setup</code> |
|  | <code>upgrade</code> | <code>int01_ba_equipment_setup</code> <code>int01_ba_equipment_upgrade</code> |
| <code>turntables</code> | <code>style01</code> <span class="dd-tag">predefinito</span> | <code>int01_ba_dj01</code> |
|  | <code>style02</code> | <code>int01_ba_dj02</code> |
|  | <code>style03</code> | <code>int01_ba_dj03</code> |
|  | <code>style04</code> | <code>int01_ba_dj04</code> |
|  | <code>palmstraxx</code> | <code>int01_ba_dj_palms_trax</code> |
|  | <code>keinemusik</code> | <code>int01_ba_dj_keinemusik</code> |
|  | <code>moodymann</code> | <code>int01_ba_dj_moodyman</code> |
| <code>droplets</code><br><span class="muted">Predefinito: nessuna</span> | <code>style01</code> | <code>dj_01_lights_01</code> |
|  | <code>style02</code> | <code>dj_02_lights_01</code> |
|  | <code>style03</code> | <code>dj_03_lights_01</code> |
|  | <code>style04</code> | <code>dj_04_lights_01</code> |
| <code>neons</code><br><span class="muted">Predefinito: nessuna</span> | <code>style01</code> | <code>dj_01_lights_02</code> |
|  | <code>style02</code> | <code>dj_02_lights_02</code> |
|  | <code>style03</code> | <code>dj_03_lights_02</code> |
|  | <code>style04</code> | <code>dj_04_lights_02</code> |
| <code>bands</code><br><span class="muted">Predefinito: nessuna</span> | <code>style01</code> | <code>dj_01_lights_03</code> |
|  | <code>style02</code> | <code>dj_02_lights_03</code> |
|  | <code>style03</code> | <code>dj_03_lights_03</code> |
|  | <code>style04</code> | <code>dj_04_lights_03</code> |
| <code>lasers</code> | <code>style01</code> | <code>dj_01_lights_04</code> |
|  | <code>style02</code> | <code>dj_02_lights_04</code> |
|  | <code>style03</code> | <code>dj_03_lights_04</code> |
|  | <code>style04</code> <span class="dd-tag">predefinito</span> | <code>dj_04_lights_04</code> |

</details>

**Opzioni**

| Opzione | Caricato di default | Entity set |
|---|---|---|
| <code>security</code> | Sì | <code>int01_ba_security_upgrade</code> |
| <code>podium</code> | Sì | <code>int01_ba_style02_podium</code> |
| <code>bar</code> | Sì | <code>int01_ba_bar_content</code> |
| <code>screen</code> | Sì | <code>int01_ba_screen</code> |
| <code>lightsscreen</code> | No | <code>int01_ba_lights_screen</code> |
| <code>poster_palmstraxx</code> | Sì | <code>h4_clubposter_palmstraxx</code> |
| <code>poster_moodymann</code> | Sì | <code>h4_clubposter_moodymann</code> |
| <code>poster_keinemusik</code> | Sì | <code>h4_clubposter_keinemusik</code> |
| <code>djlighting</code> | No | <code>EntitySet_DJ_Lighting</code> |

- Note: Which of int01_ba_screen / int01_ba_lights_screen is the front screen loaded by default in bob74: to check. EntitySet_DJ_Lighting: in the table of the DJ sets of am_mp_casino_nightclub (index 36); when the game turns it on is not traced, off by default.
- Fonti: <code>S2</code> <code>S6:bob74_ipl/dlc_cayoperico/nightclub</code> <code>S5:am_mp_casino_nightclub</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Music%20Locker" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
