---
title: "Facility"
parent: "Facilities"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/doomsday.html"
permalink: "/pl/places/facility.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Facility



<p class="dd-place-sentence">Część „The Doomsday Heist” (Facilities).</p>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt> <dd><span class="dd-code"><code>vector3(345.0, 4842.0, -60.0)</code><button type="button" class="vcopy" data-copy="vector3(345.0, 4842.0, -60.0)" data-done="Skopiowano" aria-label="Kopiuj vector3(345.0, 4842.0, -60.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punkt wejścia</dt> <dd><span class="dd-code"><code>vector4(345.0, 4842.0, -60.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(345.0, 4842.0, -60.0, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(345.0, 4842.0, -60.0, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>doomsday.facility.main</code><button type="button" class="vcopy" data-copy="doomsday.facility.main" data-done="Skopiowano" aria-label="Kopiuj doomsday.facility.main" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Co możesz zmienić {#change}

### Włącz lub wyłącz

Ładowane domyślnie: Tak.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Każdy przycisk kopiuje kompletną linię, która działa sama (skrypt serwera, te same wybory co w config.lua). Pełny przykład poniżej łączy wszystko.

### Odcień

wartość od 0 do 9, domyślnie 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Warianty

**Decal**

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style01' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style01' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style02' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style02' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style03' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style03' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style04' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style04' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style05' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style05' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style06' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style06' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style07' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style07' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style08' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style08' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style09' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style09' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Lounge**

<div class="dd-values"><span class="dd-value">Utility<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'utility' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'utility' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Stealth<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'stealth' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'stealth' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Premier <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'premier' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'premier' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Sleeping quarters**

<div class="dd-values"><span class="dd-value">None<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'none' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'none' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Utility<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'utility' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'utility' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Stealth<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'stealth' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'stealth' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Premier <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'premier' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'premier' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Security**

<div class="dd-values"><span class="dd-value">No<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'off' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'off' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yes <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'on' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'on' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Orbital cannon**

<div class="dd-values"><span class="dd-value">No<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'off' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'off' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yes <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'on' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'on' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opcje

<details markdown="1">
<summary>Opcje (16)</summary>

| Opcja | Ładowane domyślnie | Linia do skopiowania |
|---|---|---|
| Shell | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Panther parts | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| RCV parts | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chernobog parts | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thruster parts | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Avenger parts | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Outfits | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Trophies | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 1 | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 2 | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 3 | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 4 | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 5 | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crew emblem | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Hatch cutscenes | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['doomsday.facility.main'] = {
    tint = 1, -- Odcień: 0-9
    variants = {
        decal = 'style01', -- Decal: 9 wartości
        lounge = 'premier', -- Lounge: Utility / Stealth / Premier
        sleeping = 'premier', -- Sleeping quarters: None / Utility / Stealth / Premier
        security = 'on', -- Security: No / Yes
        cannon = 'on', -- Orbital cannon: No / Yes
    },
    options = {
        shell = true, -- Shell
        parts_panther = false, -- Panther parts
        parts_riot = false, -- RCV parts
        parts_cheno = false, -- Chernobog parts
        parts_thruster = false, -- Thruster parts
        parts_avenger = true, -- Avenger parts
        outfits = true, -- Outfits
        trophies = true, -- Trophies
        clutter_1 = true, -- Clutter 1
        clutter_2 = true, -- Clutter 2
        clutter_3 = false, -- Clutter 3
        clutter_4 = false, -- Clutter 4
        clutter_5 = false, -- Clutter 5
        crewemblem = false, -- Crew emblem
        exteriors = true, -- Exterior
        hatchcutscenes = false, -- Hatch cutscenes
    },
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)

-- klient: umieść własne obiekty, gdy wnętrze jest gotowe
exports['disdev-ipl']:OnReady('doomsday.facility.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt> <dd><code>online</code></dd> </div><div><dt>Paczka DLC</dt> <dd><code>mpchristmas2017</code> <span class="muted">The Doomsday Heist</span></dd> </div><div><dt>Minimalny build</dt> <dd><code>1604</code></dd> </div><div><dt>Ładowane domyślnie</dt> <dd>Tak</dd> </div><div><dt>Można wyłączyć</dt> <dd>Tak</dd> </div><div><dt>Archetyp</dt> <dd><code>xm_x17dlc_int_02</code></dd> </div><div><dt>Promień</dt> <dd><code>150</code></dd> </div><div><dt>Sprawdzone w grze</dt> <dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDoomsdayFacilityObject</code></dd> </div></dl>

**IPL-e**

- Zawsze ładowane: <code>xm_x17dlc_int_placement_interior_33_x17dlc_int_02_milo_</code>

**Odcień**: <code>set_int_02_shell</code> <code>set_int_02_lounge1</code> <code>set_int_02_lounge2</code> <code>set_int_02_lounge3</code> <code>set_int_02_sleep</code> <code>set_int_02_sleep2</code> <code>set_int_02_sleep3</code> <code>set_int_02_security</code> <code>set_int_02_cannon</code> <code>set_int_02_trophy1</code> <code>set_int_02_trophy_iaa</code> <code>set_int_02_trophy_sub</code> (wartość od 0 do 9, domyślnie 1)

<details markdown="1">
<summary>Warianty (20)</summary>

| Grupa | Wartości | Entity sety |
|---|---|---|
| <code>decal</code> | <code>style01</code> <span class="dd-tag">domyślny</span> | <code>set_int_02_decal_01</code> |
|  | <code>style02</code> | <code>set_int_02_decal_02</code> |
|  | <code>style03</code> | <code>set_int_02_decal_03</code> |
|  | <code>style04</code> | <code>set_int_02_decal_04</code> |
|  | <code>style05</code> | <code>set_int_02_decal_05</code> |
|  | <code>style06</code> | <code>set_int_02_decal_06</code> |
|  | <code>style07</code> | <code>set_int_02_decal_07</code> |
|  | <code>style08</code> | <code>set_int_02_decal_08</code> |
|  | <code>style09</code> | <code>set_int_02_decal_09</code> |
| <code>lounge</code> | <code>utility</code> | <code>set_int_02_lounge1</code> |
|  | <code>stealth</code> | <code>set_int_02_lounge2</code> |
|  | <code>premier</code> <span class="dd-tag">domyślny</span> | <code>set_int_02_lounge3</code> |
| <code>sleeping</code> | <code>none</code> | <code>set_int_02_no_sleep</code> |
|  | <code>utility</code> | <code>set_int_02_sleep</code> |
|  | <code>stealth</code> | <code>set_int_02_sleep2</code> |
|  | <code>premier</code> <span class="dd-tag">domyślny</span> | <code>set_int_02_sleep3</code> |
| <code>security</code> | <code>off</code> | <code>set_int_02_no_security</code> |
|  | <code>on</code> <span class="dd-tag">domyślny</span> | <code>set_int_02_security</code> |
| <code>cannon</code> | <code>off</code> | <code>set_int_02_no_cannon</code> |
|  | <code>on</code> <span class="dd-tag">domyślny</span> | <code>set_int_02_cannon</code> |

</details>

<details markdown="1">
<summary>Opcje (16)</summary>

| Opcja | Ładowane domyślnie | Entity sety |
|---|---|---|
| <code>shell</code> | Tak | <code>set_int_02_shell</code> |
| <code>parts_panther</code> | Nie | <code>Set_Int_02_Parts_Panther1</code> <code>Set_Int_02_Parts_Panther2</code> <code>Set_Int_02_Parts_Panther3</code> |
| <code>parts_riot</code> | Nie | <code>Set_Int_02_Parts_Riot1</code> <code>Set_Int_02_Parts_Riot2</code> <code>Set_Int_02_Parts_Riot3</code> |
| <code>parts_cheno</code> | Nie | <code>Set_Int_02_Parts_Cheno1</code> <code>Set_Int_02_Parts_Cheno2</code> <code>Set_Int_02_Parts_Cheno3</code> |
| <code>parts_thruster</code> | Nie | <code>Set_Int_02_Parts_Thruster1</code> <code>Set_Int_02_Parts_Thruster2</code> <code>Set_Int_02_Parts_Thruster3</code> |
| <code>parts_avenger</code> | Tak | <code>Set_Int_02_Parts_Avenger1</code> <code>Set_Int_02_Parts_Avenger2</code> <code>Set_Int_02_Parts_Avenger3</code> |
| <code>outfits</code> | Tak | <code>Set_Int_02_outfit_paramedic</code> <code>Set_Int_02_outfit_morgue</code> <code>Set_Int_02_outfit_serverfarm</code> <code>Set_Int_02_outfit_iaa</code> <code>Set_Int_02_outfit_steal_avenger</code> <code>Set_Int_02_outfit_foundry</code> <code>Set_Int_02_outfit_riot_van</code> <code>Set_Int_02_outfit_stromberg</code> <code>Set_Int_02_outfit_sub_finale</code> <code>Set_Int_02_outfit_predator</code> <code>Set_Int_02_outfit_khanjali</code> <code>Set_Int_02_outfit_volatol</code> |
| <code>trophies</code> | Tak | <code>set_int_02_trophy1</code> <code>set_int_02_trophy_iaa</code> <code>set_int_02_trophy_sub</code> |
| <code>clutter_1</code> | Tak | <code>set_int_02_clutter1</code> |
| <code>clutter_2</code> | Tak | <code>set_int_02_clutter2</code> |
| <code>clutter_3</code> | Nie | <code>set_int_02_clutter3</code> |
| <code>clutter_4</code> | Nie | <code>set_int_02_clutter4</code> |
| <code>clutter_5</code> | Nie | <code>set_int_02_clutter5</code> |
| <code>crewemblem</code> | Nie | <code>set_int_02_crewemblem</code> |
| <code>exteriors</code> | Tak | IPL-e: <code>xm_hatch_closed</code> <code>xm_siloentranceclosed_x17</code> <code>xm_bunkerentrance_door</code> <code>xm_hatches_terrain</code> <code>xm_hatches_terrain_lod</code> |
| <code>hatchcutscenes</code> | Nie | IPL-e: <code>xm_hatch_01_cutscene</code> <code>xm_hatch_02_cutscene</code> <code>xm_hatch_03_cutscene</code> <code>xm_hatch_04_cutscene</code> <code>xm_hatch_06_cutscene</code> <code>xm_hatch_07_cutscene</code> <code>xm_hatch_08_cutscene</code> <code>xm_hatch_09_cutscene</code> <code>xm_hatch_10_cutscene</code> |

</details>

- Zachowanie specjalne: <code>object:xm_prop_x17_tem_control_01@372.115,4827.504,-58.47,0</code> <code>object:xm_prop_x17_tem_control_01@367.317,4846.729,-58.448,-16</code>
- Uwagi: One colour for the whole facility (bob74 applies the same colour index to shell, lounge, sleeping, security, cannon, trophies; 1 = utility ... 9 = supremacy). bob74 loads the hatch cutscene IPLs with the exteriors; off here (cutscene state). Privacy glass: the two wall remotes (xm_prop_x17_tem_control_01, bedroom and lounge) are placed as bob74 does by default (special object); the frosted glass itself (xm_prop_x17_l_glass_* created half transparent, without collision, over the frames) needs engine support and is not handled.
- Źródła: <code>S2</code> <code>S6:bob74_ipl/dlc_doomsday/facility</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Doomsday%20facility" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
