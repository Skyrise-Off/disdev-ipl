---
title: "Facility"
parent: "Facilities"
grand_parent: "Plekken"
nav_exclude: true
nav_url: "/nl/interiors/doomsday.html"
permalink: "/nl/places/facility.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Facility

<div class="dd-place-head"><p class="dd-place-sentence">Onderdeel van &quot;The Doomsday Heist&quot; (Facilities).</p></div>

<p class="dd-warn-small">Nog niet getest in het spel. De gegevens komen uit de spelbestanden en uit bob74_ipl: probeer het eerst op een testserver.</p>

## Waar het is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coördinaten</dt><dd><span class="dd-code"><code>vector3(345.0, 4842.0, -60.0)</code><button type="button" class="vcopy" data-copy="vector3(345.0, 4842.0, -60.0)" data-done="Gekopieerd" aria-label="Kopiëren vector3(345.0, 4842.0, -60.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Ingangspunt</dt><dd><span class="dd-code"><code>vector4(345.0, 4842.0, -60.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(345.0, 4842.0, -60.0, 0.0)" data-done="Gekopieerd" aria-label="Kopiëren vector4(345.0, 4842.0, -60.0, 0.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">nog niet vastgelegd: deze vector4 gebruikt heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>doomsday.facility.main</code><button type="button" class="vcopy" data-copy="doomsday.facility.main" data-done="Gekopieerd" aria-label="Kopiëren doomsday.facility.main" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Wat je kunt wijzigen {#change}

### Aan of uit zetten

Standaard geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)" data-done="Gekopieerd" aria-label="Kopiëren exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Elke regel hieronder is één keuze. Zet hem tussen de accolades van `Config.Interiors['id'] = { }` in `config.lua`; het volledige voorbeeld voegt ze samen.

### Tint

waarde 0 tot 9, standaard 1

<span class="dd-code"><code>tint = 1</code><button type="button" class="vcopy" data-copy="tint = 1" data-done="Gekopieerd" aria-label="Kopiëren tint = 1" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Varianten

**Decal**

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">standaard</span><button type="button" class="vcopy" data-copy="variants = { decal = 'style01' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style01' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="variants = { decal = 'style02' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style02' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="variants = { decal = 'style03' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style03' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="variants = { decal = 'style04' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style04' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="variants = { decal = 'style05' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style05' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="variants = { decal = 'style06' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style06' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="variants = { decal = 'style07' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style07' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="variants = { decal = 'style08' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style08' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 9<button type="button" class="vcopy" data-copy="variants = { decal = 'style09' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { decal = 'style09' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Lounge**

<div class="dd-values"><span class="dd-value">Utility<button type="button" class="vcopy" data-copy="variants = { lounge = 'utility' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { lounge = 'utility' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Stealth<button type="button" class="vcopy" data-copy="variants = { lounge = 'stealth' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { lounge = 'stealth' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Premier <span class="dd-tag">standaard</span><button type="button" class="vcopy" data-copy="variants = { lounge = 'premier' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { lounge = 'premier' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Sleeping quarters**

<div class="dd-values"><span class="dd-value">None<button type="button" class="vcopy" data-copy="variants = { sleeping = 'none' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { sleeping = 'none' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Utility<button type="button" class="vcopy" data-copy="variants = { sleeping = 'utility' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { sleeping = 'utility' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Stealth<button type="button" class="vcopy" data-copy="variants = { sleeping = 'stealth' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { sleeping = 'stealth' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Premier <span class="dd-tag">standaard</span><button type="button" class="vcopy" data-copy="variants = { sleeping = 'premier' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { sleeping = 'premier' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Security**

<div class="dd-values"><span class="dd-value">No<button type="button" class="vcopy" data-copy="variants = { security = 'off' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { security = 'off' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yes <span class="dd-tag">standaard</span><button type="button" class="vcopy" data-copy="variants = { security = 'on' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { security = 'on' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Orbital cannon**

<div class="dd-values"><span class="dd-value">No<button type="button" class="vcopy" data-copy="variants = { cannon = 'off' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { cannon = 'off' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yes <span class="dd-tag">standaard</span><button type="button" class="vcopy" data-copy="variants = { cannon = 'on' }" data-done="Gekopieerd" aria-label="Kopiëren variants = { cannon = 'on' }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opties

| Optie | Standaard geladen | Regel om te kopiëren |
|---|---|---|
| Shell | Ja | <span class="dd-code"><code>options = { shell = false }</code><button type="button" class="vcopy" data-copy="options = { shell = false }" data-done="Gekopieerd" aria-label="Kopiëren options = { shell = false }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Panther parts | Nee | <span class="dd-code"><code>options = { parts_panther = true }</code><button type="button" class="vcopy" data-copy="options = { parts_panther = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { parts_panther = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| RCV parts | Nee | <span class="dd-code"><code>options = { parts_riot = true }</code><button type="button" class="vcopy" data-copy="options = { parts_riot = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { parts_riot = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chernobog parts | Nee | <span class="dd-code"><code>options = { parts_cheno = true }</code><button type="button" class="vcopy" data-copy="options = { parts_cheno = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { parts_cheno = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thruster parts | Nee | <span class="dd-code"><code>options = { parts_thruster = true }</code><button type="button" class="vcopy" data-copy="options = { parts_thruster = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { parts_thruster = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Avenger parts | Ja | <span class="dd-code"><code>options = { parts_avenger = false }</code><button type="button" class="vcopy" data-copy="options = { parts_avenger = false }" data-done="Gekopieerd" aria-label="Kopiëren options = { parts_avenger = false }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Outfits | Ja | <span class="dd-code"><code>options = { outfits = false }</code><button type="button" class="vcopy" data-copy="options = { outfits = false }" data-done="Gekopieerd" aria-label="Kopiëren options = { outfits = false }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Trophies | Ja | <span class="dd-code"><code>options = { trophies = false }</code><button type="button" class="vcopy" data-copy="options = { trophies = false }" data-done="Gekopieerd" aria-label="Kopiëren options = { trophies = false }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 1 | Ja | <span class="dd-code"><code>options = { clutter_1 = false }</code><button type="button" class="vcopy" data-copy="options = { clutter_1 = false }" data-done="Gekopieerd" aria-label="Kopiëren options = { clutter_1 = false }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 2 | Ja | <span class="dd-code"><code>options = { clutter_2 = false }</code><button type="button" class="vcopy" data-copy="options = { clutter_2 = false }" data-done="Gekopieerd" aria-label="Kopiëren options = { clutter_2 = false }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 3 | Nee | <span class="dd-code"><code>options = { clutter_3 = true }</code><button type="button" class="vcopy" data-copy="options = { clutter_3 = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { clutter_3 = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 4 | Nee | <span class="dd-code"><code>options = { clutter_4 = true }</code><button type="button" class="vcopy" data-copy="options = { clutter_4 = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { clutter_4 = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 5 | Nee | <span class="dd-code"><code>options = { clutter_5 = true }</code><button type="button" class="vcopy" data-copy="options = { clutter_5 = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { clutter_5 = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crew emblem | Nee | <span class="dd-code"><code>options = { crewemblem = true }</code><button type="button" class="vcopy" data-copy="options = { crewemblem = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { crewemblem = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Ja | <span class="dd-code"><code>options = { exteriors = false }</code><button type="button" class="vcopy" data-copy="options = { exteriors = false }" data-done="Gekopieerd" aria-label="Kopiëren options = { exteriors = false }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Hatch cutscenes | Nee | <span class="dd-code"><code>options = { hatchcutscenes = true }</code><button type="button" class="vcopy" data-copy="options = { hatchcutscenes = true }" data-done="Gekopieerd" aria-label="Kopiëren options = { hatchcutscenes = true }" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Volledig voorbeeld {#example}

```lua
-- config.lua: jouw keuzes, bij elke start toegepast
Config.Interiors['doomsday.facility.main'] = {
    tint = 1, -- Tint: 0-9
    variants = {
        decal = 'style01', -- Decal: 9 waarden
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

-- server: dezelfde keuzes voor elke speler, bewaard na een herstart
exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)

-- client: plaats je eigen objecten zodra de interior gereed is
exports['disdev-ipl']:OnReady('doomsday.facility.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technische details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groep</dt><dd><code>online</code></dd></div><div><dt>DLC-pakket</dt><dd><code>mpchristmas2017</code> <span class="muted">The Doomsday Heist</span></dd></div><div><dt>Minimale build</dt><dd><code>1604</code></dd></div><div><dt>Standaard geladen</dt><dd>Ja</dd></div><div><dt>Kan worden uitgezet</dt><dd>Ja</dd></div><div><dt>Archetype</dt><dd><code>xm_x17dlc_int_02</code></dd></div><div><dt>Straal</dt><dd><code>150</code></dd></div><div><dt>In de game gecontroleerd</dt><dd><span class="muted">Nog niet getest in de game</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetDoomsdayFacilityObject</code></dd></div></dl>

**IPLs**

- Altijd geladen: <code>xm_x17dlc_int_placement_interior_33_x17dlc_int_02_milo_</code>

**Tint**: <code>set_int_02_shell</code> <code>set_int_02_lounge1</code> <code>set_int_02_lounge2</code> <code>set_int_02_lounge3</code> <code>set_int_02_sleep</code> <code>set_int_02_sleep2</code> <code>set_int_02_sleep3</code> <code>set_int_02_security</code> <code>set_int_02_cannon</code> <code>set_int_02_trophy1</code> <code>set_int_02_trophy_iaa</code> <code>set_int_02_trophy_sub</code> (waarde 0 tot 9, standaard 1)

<details markdown="1">
<summary>Varianten (20)</summary>

| Groep | Waarden | Entity sets |
|---|---|---|
| <code>decal</code> | <code>style01</code> <span class="dd-tag">standaard</span> | <code>set_int_02_decal_01</code> |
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
|  | <code>premier</code> <span class="dd-tag">standaard</span> | <code>set_int_02_lounge3</code> |
| <code>sleeping</code> | <code>none</code> | <code>set_int_02_no_sleep</code> |
|  | <code>utility</code> | <code>set_int_02_sleep</code> |
|  | <code>stealth</code> | <code>set_int_02_sleep2</code> |
|  | <code>premier</code> <span class="dd-tag">standaard</span> | <code>set_int_02_sleep3</code> |
| <code>security</code> | <code>off</code> | <code>set_int_02_no_security</code> |
|  | <code>on</code> <span class="dd-tag">standaard</span> | <code>set_int_02_security</code> |
| <code>cannon</code> | <code>off</code> | <code>set_int_02_no_cannon</code> |
|  | <code>on</code> <span class="dd-tag">standaard</span> | <code>set_int_02_cannon</code> |

</details>

<details markdown="1">
<summary>Opties (16)</summary>

| Optie | Standaard geladen | Entity sets |
|---|---|---|
| <code>shell</code> | Ja | <code>set_int_02_shell</code> |
| <code>parts_panther</code> | Nee | <code>Set_Int_02_Parts_Panther1</code> <code>Set_Int_02_Parts_Panther2</code> <code>Set_Int_02_Parts_Panther3</code> |
| <code>parts_riot</code> | Nee | <code>Set_Int_02_Parts_Riot1</code> <code>Set_Int_02_Parts_Riot2</code> <code>Set_Int_02_Parts_Riot3</code> |
| <code>parts_cheno</code> | Nee | <code>Set_Int_02_Parts_Cheno1</code> <code>Set_Int_02_Parts_Cheno2</code> <code>Set_Int_02_Parts_Cheno3</code> |
| <code>parts_thruster</code> | Nee | <code>Set_Int_02_Parts_Thruster1</code> <code>Set_Int_02_Parts_Thruster2</code> <code>Set_Int_02_Parts_Thruster3</code> |
| <code>parts_avenger</code> | Ja | <code>Set_Int_02_Parts_Avenger1</code> <code>Set_Int_02_Parts_Avenger2</code> <code>Set_Int_02_Parts_Avenger3</code> |
| <code>outfits</code> | Ja | <code>Set_Int_02_outfit_paramedic</code> <code>Set_Int_02_outfit_morgue</code> <code>Set_Int_02_outfit_serverfarm</code> <code>Set_Int_02_outfit_iaa</code> <code>Set_Int_02_outfit_steal_avenger</code> <code>Set_Int_02_outfit_foundry</code> <code>Set_Int_02_outfit_riot_van</code> <code>Set_Int_02_outfit_stromberg</code> <code>Set_Int_02_outfit_sub_finale</code> <code>Set_Int_02_outfit_predator</code> <code>Set_Int_02_outfit_khanjali</code> <code>Set_Int_02_outfit_volatol</code> |
| <code>trophies</code> | Ja | <code>set_int_02_trophy1</code> <code>set_int_02_trophy_iaa</code> <code>set_int_02_trophy_sub</code> |
| <code>clutter_1</code> | Ja | <code>set_int_02_clutter1</code> |
| <code>clutter_2</code> | Ja | <code>set_int_02_clutter2</code> |
| <code>clutter_3</code> | Nee | <code>set_int_02_clutter3</code> |
| <code>clutter_4</code> | Nee | <code>set_int_02_clutter4</code> |
| <code>clutter_5</code> | Nee | <code>set_int_02_clutter5</code> |
| <code>crewemblem</code> | Nee | <code>set_int_02_crewemblem</code> |
| <code>exteriors</code> | Ja | IPLs: <code>xm_hatch_closed</code> <code>xm_siloentranceclosed_x17</code> <code>xm_bunkerentrance_door</code> <code>xm_hatches_terrain</code> <code>xm_hatches_terrain_lod</code> |
| <code>hatchcutscenes</code> | Nee | IPLs: <code>xm_hatch_01_cutscene</code> <code>xm_hatch_02_cutscene</code> <code>xm_hatch_03_cutscene</code> <code>xm_hatch_04_cutscene</code> <code>xm_hatch_06_cutscene</code> <code>xm_hatch_07_cutscene</code> <code>xm_hatch_08_cutscene</code> <code>xm_hatch_09_cutscene</code> <code>xm_hatch_10_cutscene</code> |

</details>

- Bijzonder gedrag: <code>object:xm_prop_x17_tem_control_01@372.115,4827.504,-58.47,0</code> <code>object:xm_prop_x17_tem_control_01@367.317,4846.729,-58.448,-16</code>
- Opmerkingen: One colour for the whole facility (bob74 applies the same colour index to shell, lounge, sleeping, security, cannon, trophies; 1 = utility ... 9 = supremacy). bob74 loads the hatch cutscene IPLs with the exteriors; off here (cutscene state). Privacy glass: the two wall remotes (xm_prop_x17_tem_control_01, bedroom and lounge) are placed as bob74 does by default (special object); the frosted glass itself (xm_prop_x17_l_glass_* created half transparent, without collision, over the frames) needs engine support and is not handled.
- Bronnen: <code>S2</code> <code>S6:bob74_ipl/dlc_doomsday/facility</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Doomsday%20facility" target="_blank" rel="noopener">Afbeeldingen op de GTA Wiki</a>

</details>
