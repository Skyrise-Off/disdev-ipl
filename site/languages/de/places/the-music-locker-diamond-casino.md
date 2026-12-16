---
title: "The Music Locker (Diamond Casino)"
parent: "Cayo Perico"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/cayoperico.html"
permalink: "/de/places/the-music-locker-diamond-casino.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Music Locker (Diamond Casino)

<div class="dd-place-head"><p class="dd-place-sentence">Teil von „The Cayo Perico Heist“ (Cayo Perico).</p></div>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt><dd><span class="dd-code"><code>vector3(1550.0, 250.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(1550.0, 250.0, -50.0)" data-done="Kopiert" aria-label="Kopieren vector3(1550.0, 250.0, -50.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Eingangspunkt</dt><dd><span class="dd-code"><code>vector4(1569.25, 248.98, -45.38, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1569.25, 248.98, -45.38, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(1569.25, 248.98, -45.38, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">Kandidatenpunkt aus den Spieldateien, noch nicht im Spiel gemessen</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>cayoperico.musiclocker.main</code><button type="button" class="vcopy" data-copy="cayoperico.musiclocker.main" data-done="Kopiert" aria-label="Kopieren cayoperico.musiclocker.main" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Was Sie ändern können {#change}

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('cayoperico.musiclocker.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('cayoperico.musiclocker.main', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('cayoperico.musiclocker.main', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Jede Zeile unten ist eine Auswahl. Setzen Sie sie in die geschweiften Klammern von `Config.Interiors['id'] = { }` in der `config.lua`; das vollständige Beispiel fasst sie zusammen.

### Varianten

**Sound system**

<div class="dd-values"><span class="dd-value is-default">Basic <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="variants = { speakers = 'basic' }" data-done="Kopiert" aria-label="Kopieren variants = { speakers = 'basic' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Upgraded<button type="button" class="vcopy" data-copy="variants = { speakers = 'upgrade' }" data-done="Kopiert" aria-label="Kopieren variants = { speakers = 'upgrade' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**DJ decks**

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="variants = { turntables = 'style01' }" data-done="Kopiert" aria-label="Kopieren variants = { turntables = 'style01' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { turntables = 'style02' }" data-done="Kopiert" aria-label="Kopieren variants = { turntables = 'style02' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { turntables = 'style03' }" data-done="Kopiert" aria-label="Kopieren variants = { turntables = 'style03' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { turntables = 'style04' }" data-done="Kopiert" aria-label="Kopieren variants = { turntables = 'style04' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Palms Trax<button type="button" class="vcopy" data-copy="variants = { turntables = 'palmstraxx' }" data-done="Kopiert" aria-label="Kopieren variants = { turntables = 'palmstraxx' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Keinemusik<button type="button" class="vcopy" data-copy="variants = { turntables = 'keinemusik' }" data-done="Kopiert" aria-label="Kopieren variants = { turntables = 'keinemusik' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Moodymann<button type="button" class="vcopy" data-copy="variants = { turntables = 'moodymann' }" data-done="Kopiert" aria-label="Kopieren variants = { turntables = 'moodymann' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Droplet lights**

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="variants = { droplets = 'style01' }" data-done="Kopiert" aria-label="Kopieren variants = { droplets = 'style01' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { droplets = 'style02' }" data-done="Kopiert" aria-label="Kopieren variants = { droplets = 'style02' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { droplets = 'style03' }" data-done="Kopiert" aria-label="Kopieren variants = { droplets = 'style03' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { droplets = 'style04' }" data-done="Kopiert" aria-label="Kopieren variants = { droplets = 'style04' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Keine <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="variants = { droplets = false }" data-done="Kopiert" aria-label="Kopieren variants = { droplets = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Neon tubes**

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="variants = { neons = 'style01' }" data-done="Kopiert" aria-label="Kopieren variants = { neons = 'style01' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { neons = 'style02' }" data-done="Kopiert" aria-label="Kopieren variants = { neons = 'style02' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { neons = 'style03' }" data-done="Kopiert" aria-label="Kopieren variants = { neons = 'style03' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { neons = 'style04' }" data-done="Kopiert" aria-label="Kopieren variants = { neons = 'style04' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Keine <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="variants = { neons = false }" data-done="Kopiert" aria-label="Kopieren variants = { neons = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Light bands**

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="variants = { bands = 'style01' }" data-done="Kopiert" aria-label="Kopieren variants = { bands = 'style01' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { bands = 'style02' }" data-done="Kopiert" aria-label="Kopieren variants = { bands = 'style02' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { bands = 'style03' }" data-done="Kopiert" aria-label="Kopieren variants = { bands = 'style03' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { bands = 'style04' }" data-done="Kopiert" aria-label="Kopieren variants = { bands = 'style04' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Keine <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="variants = { bands = false }" data-done="Kopiert" aria-label="Kopieren variants = { bands = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Lasers**

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="variants = { lasers = 'style01' }" data-done="Kopiert" aria-label="Kopieren variants = { lasers = 'style01' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { lasers = 'style02' }" data-done="Kopiert" aria-label="Kopieren variants = { lasers = 'style02' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { lasers = 'style03' }" data-done="Kopiert" aria-label="Kopieren variants = { lasers = 'style03' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Style 4 <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="variants = { lasers = 'style04' }" data-done="Kopiert" aria-label="Kopieren variants = { lasers = 'style04' }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Optionen

| Option | Standardmäßig geladen | Zeile zum Kopieren |
|---|---|---|
| Security | Ja | <span class="dd-code"><code>options = { security = false }</code><button type="button" class="vcopy" data-copy="options = { security = false }" data-done="Kopiert" aria-label="Kopieren options = { security = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Podium | Ja | <span class="dd-code"><code>options = { podium = false }</code><button type="button" class="vcopy" data-copy="options = { podium = false }" data-done="Kopiert" aria-label="Kopieren options = { podium = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bar | Ja | <span class="dd-code"><code>options = { bar = false }</code><button type="button" class="vcopy" data-copy="options = { bar = false }" data-done="Kopiert" aria-label="Kopieren options = { bar = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Screen | Ja | <span class="dd-code"><code>options = { screen = false }</code><button type="button" class="vcopy" data-copy="options = { screen = false }" data-done="Kopiert" aria-label="Kopieren options = { screen = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Screen lights | Nein | <span class="dd-code"><code>options = { lightsscreen = true }</code><button type="button" class="vcopy" data-copy="options = { lightsscreen = true }" data-done="Kopiert" aria-label="Kopieren options = { lightsscreen = true }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Palms Trax poster | Ja | <span class="dd-code"><code>options = { poster_palmstraxx = false }</code><button type="button" class="vcopy" data-copy="options = { poster_palmstraxx = false }" data-done="Kopiert" aria-label="Kopieren options = { poster_palmstraxx = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Moodymann poster | Ja | <span class="dd-code"><code>options = { poster_moodymann = false }</code><button type="button" class="vcopy" data-copy="options = { poster_moodymann = false }" data-done="Kopiert" aria-label="Kopieren options = { poster_moodymann = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Keinemusik poster | Ja | <span class="dd-code"><code>options = { poster_keinemusik = false }</code><button type="button" class="vcopy" data-copy="options = { poster_keinemusik = false }" data-done="Kopiert" aria-label="Kopieren options = { poster_keinemusik = false }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| DJ lighting | Nein | <span class="dd-code"><code>options = { djlighting = true }</code><button type="button" class="vcopy" data-copy="options = { djlighting = true }" data-done="Kopiert" aria-label="Kopieren options = { djlighting = true }" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['cayoperico.musiclocker.main'] = {
    variants = {
        speakers = 'basic', -- Sound system: Basic / Upgraded
        turntables = 'style01', -- DJ decks: 7 werte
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

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('cayoperico.musiclocker.main', false)

-- Client: eigene Objekte platzieren, sobald das Interior bereit ist
exports['disdev-ipl']:OnReady('cayoperico.musiclocker.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt><dd><code>online</code></dd></div><div><dt>DLC-Paket</dt><dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd></div><div><dt>Minimaler Build</dt><dd><code>2189</code></dd></div><div><dt>Standardmäßig geladen</dt><dd>Ja</dd></div><div><dt>Abschaltbar</dt><dd>Ja</dd></div><div><dt>Archetyp</dt><dd><code>h4_dlc_int_02_h4</code></dd></div><div><dt>Radius</dt><dd><code>80</code></dd></div><div><dt>Im Spiel geprüft</dt><dd><span class="muted">Noch nicht im Spiel getestet</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetCayoPericoNightclub</code></dd></div></dl>

**IPLs**

- Vom Spiel geladener Raum (entfernt beim Ausschalten): <code>h4_int_placement_h4_interior_1_dlc_int_02_h4_milo_</code>

<details markdown="1">
<summary>Varianten (25)</summary>

| Gruppe | Werte | Entity Sets |
|---|---|---|
| <code>speakers</code> | <code>basic</code> <span class="dd-tag">Standard</span> | <code>int01_ba_equipment_setup</code> |
|  | <code>upgrade</code> | <code>int01_ba_equipment_setup</code> <code>int01_ba_equipment_upgrade</code> |
| <code>turntables</code> | <code>style01</code> <span class="dd-tag">Standard</span> | <code>int01_ba_dj01</code> |
|  | <code>style02</code> | <code>int01_ba_dj02</code> |
|  | <code>style03</code> | <code>int01_ba_dj03</code> |
|  | <code>style04</code> | <code>int01_ba_dj04</code> |
|  | <code>palmstraxx</code> | <code>int01_ba_dj_palms_trax</code> |
|  | <code>keinemusik</code> | <code>int01_ba_dj_keinemusik</code> |
|  | <code>moodymann</code> | <code>int01_ba_dj_moodyman</code> |
| <code>droplets</code><br><span class="muted">Standard: keine</span> | <code>style01</code> | <code>dj_01_lights_01</code> |
|  | <code>style02</code> | <code>dj_02_lights_01</code> |
|  | <code>style03</code> | <code>dj_03_lights_01</code> |
|  | <code>style04</code> | <code>dj_04_lights_01</code> |
| <code>neons</code><br><span class="muted">Standard: keine</span> | <code>style01</code> | <code>dj_01_lights_02</code> |
|  | <code>style02</code> | <code>dj_02_lights_02</code> |
|  | <code>style03</code> | <code>dj_03_lights_02</code> |
|  | <code>style04</code> | <code>dj_04_lights_02</code> |
| <code>bands</code><br><span class="muted">Standard: keine</span> | <code>style01</code> | <code>dj_01_lights_03</code> |
|  | <code>style02</code> | <code>dj_02_lights_03</code> |
|  | <code>style03</code> | <code>dj_03_lights_03</code> |
|  | <code>style04</code> | <code>dj_04_lights_03</code> |
| <code>lasers</code> | <code>style01</code> | <code>dj_01_lights_04</code> |
|  | <code>style02</code> | <code>dj_02_lights_04</code> |
|  | <code>style03</code> | <code>dj_03_lights_04</code> |
|  | <code>style04</code> <span class="dd-tag">Standard</span> | <code>dj_04_lights_04</code> |

</details>

**Optionen**

| Option | Standardmäßig geladen | Entity Sets |
|---|---|---|
| <code>security</code> | Ja | <code>int01_ba_security_upgrade</code> |
| <code>podium</code> | Ja | <code>int01_ba_style02_podium</code> |
| <code>bar</code> | Ja | <code>int01_ba_bar_content</code> |
| <code>screen</code> | Ja | <code>int01_ba_screen</code> |
| <code>lightsscreen</code> | Nein | <code>int01_ba_lights_screen</code> |
| <code>poster_palmstraxx</code> | Ja | <code>h4_clubposter_palmstraxx</code> |
| <code>poster_moodymann</code> | Ja | <code>h4_clubposter_moodymann</code> |
| <code>poster_keinemusik</code> | Ja | <code>h4_clubposter_keinemusik</code> |
| <code>djlighting</code> | Nein | <code>EntitySet_DJ_Lighting</code> |

- Hinweise: Which of int01_ba_screen / int01_ba_lights_screen is the front screen loaded by default in bob74: to check. EntitySet_DJ_Lighting: in the table of the DJ sets of am_mp_casino_nightclub (index 36); when the game turns it on is not traced, off by default.
- Quellen: <code>S2</code> <code>S6:bob74_ipl/dlc_cayoperico/nightclub</code> <code>S5:am_mp_casino_nightclub</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Music%20Locker" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
