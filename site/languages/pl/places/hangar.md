---
title: "Hangar"
parent: "Hangars"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/smuggler.html"
permalink: "/pl/places/hangar.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Hangar



<p class="dd-place-sentence">Część „Smuggler’s Run” (Hangars).</p>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt><dd><span class="dd-code"><code>vector3(-1267.0, -3013.135, -49.5)</code><button type="button" class="vcopy" data-copy="vector3(-1267.0, -3013.135, -49.5)" data-done="Skopiowano" aria-label="Kopiuj vector3(-1267.0, -3013.135, -49.5)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punkt wejścia</dt><dd><span class="dd-code"><code>vector4(-1253.66, -2998.8, -48.49, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1253.66, -2998.8, -48.49, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(-1253.66, -2998.8, -48.49, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punkt kandydujący z plików gry, jeszcze niezmierzony w grze</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>smuggler.hangar.main</code><button type="button" class="vcopy" data-copy="smuggler.hangar.main" data-done="Skopiowano" aria-label="Kopiuj smuggler.hangar.main" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co możesz zmienić {#change}

### Włącz lub wyłącz

Ładowane domyślnie: Tak.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Każdy przycisk kopiuje kompletną linię, która działa sama (skrypt serwera, te same wybory co w config.lua). Pełny przykład poniżej łączy wszystko.

### Odcień

wartość od 0 do 9, domyślnie 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Grupy odcieni

| Grupa | Wartości | Linia do skopiowania |
|---|---|---|
| Decal | wartość od 0 do 9, domyślnie 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crane | wartość od 0 do 9, domyślnie 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Workshop area | wartość od 0 do 9, domyślnie 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bedroom | wartość od 0 do 9, domyślnie 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light fittings | wartość od 0 do 2, domyślnie 2 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

### Warianty

**Floor**

<div class="dd-values"><span class="dd-value is-default">Plain <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'plain' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'plain' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Raw<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'raw' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'raw' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Decal**

<div class="dd-values"><span class="dd-value is-default">Decal 1 <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal1' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal1' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal2' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal2' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal3' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal3' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal4' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal4' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal5' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal5' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal6' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal6' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal7' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal7' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal8' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal8' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal9' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal9' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Office**

<div class="dd-values"><span class="dd-value is-default">Basic <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'basic' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'basic' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Modern<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'modern' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'modern' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditional<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'traditional' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'traditional' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bedroom**

<div class="dd-values"><span class="dd-value is-default">Modern <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'modern' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'modern' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditional<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'traditional' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'traditional' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Blinds**

<div class="dd-values"><span class="dd-value is-default">Open <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'open' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'open' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Closed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'closed' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'closed' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Ceiling lights**

<div class="dd-values"><span class="dd-value is-default">Yellow <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'yellow' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'yellow' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'b' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'b' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">C<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'c' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'c' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Wall lights**

<div class="dd-values"><span class="dd-value is-default">Neutral <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'neutral' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'neutral' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint01' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint01' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint02' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint02' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint03' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint03' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint04' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint04' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint05' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint05' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint06' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint06' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint07' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint07' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint08' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint08' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint09' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint09' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opcje

| Opcja | Ładowane domyślnie | Linia do skopiowania |
|---|---|---|
| Shell | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crane | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Workshop area | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bedroom tint | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light fittings | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['smuggler.hangar.main'] = {
    tint = 1, -- Odcień: 0-9
    tints = {
        decal = 1, -- Decal: 0-9
        crane = 1, -- Crane: 0-9
        modarea = 1, -- Workshop area: 0-9
        bedroom = 1, -- Bedroom: 0-9
        fakelights = 2, -- Light fittings: 0-2
    },
    variants = {
        floor = 'plain', -- Floor: Plain / Raw
        decal = 'decal1', -- Decal: 9 wartości
        office = 'basic', -- Office: Basic / Modern / Traditional
        bedroom = 'modern', -- Bedroom: Modern / Traditional
        blinds = 'open', -- Blinds: Open / Closed
        ceilinglights = 'yellow', -- Ceiling lights: Yellow / B / C
        walllights = 'neutral', -- Wall lights: 10 wartości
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

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)

-- klient: umieść własne obiekty, gdy wnętrze jest gotowe
exports['disdev-ipl']:OnReady('smuggler.hangar.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt><dd><code>online</code></dd></div><div><dt>Paczka DLC</dt><dd><code>mpsmuggler</code> <span class="muted">Smuggler’s Run</span></dd></div><div><dt>Minimalny build</dt><dd><code>1604</code></dd></div><div><dt>Ładowane domyślnie</dt><dd>Tak</dd></div><div><dt>Można wyłączyć</dt><dd>Tak</dd></div><div><dt>Archetyp</dt><dd><code>sm_smugdlc_int_01</code></dd></div><div><dt>Promień</dt><dd><code>120</code></dd></div><div><dt>Sprawdzone w grze</dt><dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetSmugglerHangarObject</code></dd></div></dl>

**IPL-e**

- Zawsze ładowane: <code>sm_smugdlc_interior_placement_interior_0_smugdlc_int_01_milo_</code>

**Odcień**: <code>set_tint_shell</code> (wartość od 0 do 9, domyślnie 1)

**Grupy odcieni**

| Grupa | Entity sety |
|---|---|
| <code>decal</code> | <code>set_floor_decal_1</code> <code>set_floor_decal_2</code> <code>set_floor_decal_3</code> <code>set_floor_decal_4</code> <code>set_floor_decal_5</code> <code>set_floor_decal_6</code> <code>set_floor_decal_7</code> <code>set_floor_decal_8</code> <code>set_floor_decal_9</code> (wartość od 0 do 9, domyślnie 1) |
| <code>crane</code> | <code>set_crane_tint</code> (wartość od 0 do 9, domyślnie 1) |
| <code>modarea</code> | <code>set_modarea</code> (wartość od 0 do 9, domyślnie 1) |
| <code>bedroom</code> | <code>set_bedroom_tint</code> (wartość od 0 do 9, domyślnie 1) |
| <code>fakelights</code> | <code>set_lighting_tint_props</code> (wartość od 0 do 2, domyślnie 2) |

<details markdown="1">
<summary>Warianty (31)</summary>

| Grupa | Wartości | Entity sety |
|---|---|---|
| <code>floor</code> | <code>plain</code> <span class="dd-tag">domyślny</span> | <code>set_floor_1</code> |
|  | <code>raw</code> | <code>set_floor_2</code> |
| <code>decal</code> | <code>decal1</code> <span class="dd-tag">domyślny</span> | <code>set_floor_decal_1</code> |
|  | <code>decal2</code> | <code>set_floor_decal_2</code> |
|  | <code>decal3</code> | <code>set_floor_decal_3</code> |
|  | <code>decal4</code> | <code>set_floor_decal_4</code> |
|  | <code>decal5</code> | <code>set_floor_decal_5</code> |
|  | <code>decal6</code> | <code>set_floor_decal_6</code> |
|  | <code>decal7</code> | <code>set_floor_decal_7</code> |
|  | <code>decal8</code> | <code>set_floor_decal_8</code> |
|  | <code>decal9</code> | <code>set_floor_decal_9</code> |
| <code>office</code> | <code>basic</code> <span class="dd-tag">domyślny</span> | <code>set_office_basic</code> |
|  | <code>modern</code> | <code>set_office_modern</code> |
|  | <code>traditional</code> | <code>set_office_traditional</code> |
| <code>bedroom</code> | <code>modern</code> <span class="dd-tag">domyślny</span> | <code>set_bedroom_modern</code> |
|  | <code>traditional</code> | <code>set_bedroom_traditional</code> |
| <code>blinds</code> | <code>open</code> <span class="dd-tag">domyślny</span> | <code>set_bedroom_blinds_open</code> |
|  | <code>closed</code> | <code>set_bedroom_blinds_closed</code> |
| <code>ceilinglights</code> | <code>yellow</code> <span class="dd-tag">domyślny</span> | <code>set_lighting_hangar_a</code> |
|  | <code>b</code> | <code>set_lighting_hangar_b</code> |
|  | <code>c</code> | <code>set_lighting_hangar_c</code> |
| <code>walllights</code> | <code>neutral</code> <span class="dd-tag">domyślny</span> | <code>set_lighting_wall_neutral</code> |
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

**Opcje**

| Opcja | Ładowane domyślnie | Entity sety |
|---|---|---|
| <code>shell</code> | Tak | <code>set_tint_shell</code> |
| <code>crane</code> | Tak | <code>set_crane_tint</code> |
| <code>modarea</code> | Tak | <code>set_modarea</code> |
| <code>bedroomtint</code> | Tak | <code>set_bedroom_tint</code> |
| <code>fakelights</code> | Tak | <code>set_lighting_tint_props</code> |
| <code>clutter</code> | Nie | <code>set_bedroom_clutter</code> |

- Uwagi: Shell tint default not recorded from bob74 (1 used). Which floor set is 'plain' to check in game.
- Źródła: <code>S2</code> <code>S6:bob74_ipl/dlc_smuggler/hangar</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20hangar" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
