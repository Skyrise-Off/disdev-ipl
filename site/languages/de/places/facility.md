---
title: "Facility"
parent: "Facilities"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/doomsday.html"
permalink: "/de/places/facility.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Facility



<p class="dd-place-sentence">Teil von „The Doomsday Heist“ (Facilities).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(345.0, 4842.0, -60.0)</code><button type="button" class="vcopy" data-copy="vector3(345.0, 4842.0, -60.0)" data-done="Kopiert" aria-label="Kopieren vector3(345.0, 4842.0, -60.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(345.0, 4842.0, -60.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(345.0, 4842.0, -60.0, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(345.0, 4842.0, -60.0, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">noch nicht erfasst: dieser vector4 nutzt Heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>doomsday.facility.main</code><button type="button" class="vcopy" data-copy="doomsday.facility.main" data-done="Kopiert" aria-label="Kopieren doomsday.facility.main" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Jeder Button kopiert eine vollständige Zeile, die allein funktioniert (Server-Skript, dieselben Auswahlen wie in config.lua). Das vollständige Beispiel unten fasst alles zusammen.

### Farbton

Wert 0 bis 9, Standard 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Varianten

**Decal**

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style01' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style01' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style02' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style02' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style03' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style03' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style04' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style04' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style05' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style05' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style06' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style06' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style07' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style07' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style08' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style08' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style09' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style09' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Lounge**

<div class="dd-values"><span class="dd-value">Utility<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'utility' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'utility' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Stealth<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'stealth' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'stealth' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Premier <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'premier' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'premier' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Sleeping quarters**

<div class="dd-values"><span class="dd-value">None<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'none' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'none' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Utility<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'utility' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'utility' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Stealth<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'stealth' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'stealth' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Premier <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'premier' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'premier' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Security**

<div class="dd-values"><span class="dd-value">No<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'off' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'off' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yes <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'on' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'on' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Orbital cannon**

<div class="dd-values"><span class="dd-value">No<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'off' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'off' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yes <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'on' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'on' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Optionen

<details markdown="1">
<summary>Optionen (16)</summary>

| Option | Standardmäßig geladen | Zeile zum Kopieren |
|---|---|---|
| Shell | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Panther parts | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| RCV parts | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chernobog parts | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thruster parts | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Avenger parts | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Outfits | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Trophies | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 1 | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 2 | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 3 | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 4 | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 5 | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crew emblem | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Hatch cutscenes | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['doomsday.facility.main'] = {
    tint = 1, -- Farbton: 0-9
    variants = {
        decal = 'style01', -- Decal: 9 werte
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

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)

-- Client: eigene Objekte platzieren, sobald das Interior bereit ist
exports['disdev-ipl']:OnReady('doomsday.facility.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>mpchristmas2017</code> <span class="muted">The Doomsday Heist</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>1604</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Ja</dd> </div><div><dt>Abschaltbar</dt> <dd>Ja</dd> </div><div><dt>Archetyp</dt> <dd><code>xm_x17dlc_int_02</code></dd> </div><div><dt>Radius</dt> <dd><code>150</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDoomsdayFacilityObject</code></dd> </div></dl>

**IPLs**

- Immer geladen: <code>xm_x17dlc_int_placement_interior_33_x17dlc_int_02_milo_</code>

**Farbton**: <code>set_int_02_shell</code> <code>set_int_02_lounge1</code> <code>set_int_02_lounge2</code> <code>set_int_02_lounge3</code> <code>set_int_02_sleep</code> <code>set_int_02_sleep2</code> <code>set_int_02_sleep3</code> <code>set_int_02_security</code> <code>set_int_02_cannon</code> <code>set_int_02_trophy1</code> <code>set_int_02_trophy_iaa</code> <code>set_int_02_trophy_sub</code> (Wert 0 bis 9, Standard 1)

<details markdown="1">
<summary>Varianten (20)</summary>

| Gruppe | Werte | Entity Sets |
|---|---|---|
| <code>decal</code> | <code>style01</code> <span class="dd-tag">Standard</span> | <code>set_int_02_decal_01</code> |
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
|  | <code>premier</code> <span class="dd-tag">Standard</span> | <code>set_int_02_lounge3</code> |
| <code>sleeping</code> | <code>none</code> | <code>set_int_02_no_sleep</code> |
|  | <code>utility</code> | <code>set_int_02_sleep</code> |
|  | <code>stealth</code> | <code>set_int_02_sleep2</code> |
|  | <code>premier</code> <span class="dd-tag">Standard</span> | <code>set_int_02_sleep3</code> |
| <code>security</code> | <code>off</code> | <code>set_int_02_no_security</code> |
|  | <code>on</code> <span class="dd-tag">Standard</span> | <code>set_int_02_security</code> |
| <code>cannon</code> | <code>off</code> | <code>set_int_02_no_cannon</code> |
|  | <code>on</code> <span class="dd-tag">Standard</span> | <code>set_int_02_cannon</code> |

</details>

<details markdown="1">
<summary>Optionen (16)</summary>

| Option | Standardmäßig geladen | Entity Sets |
|---|---|---|
| <code>shell</code> | Ja | <code>set_int_02_shell</code> |
| <code>parts_panther</code> | Nein | <code>Set_Int_02_Parts_Panther1</code> <code>Set_Int_02_Parts_Panther2</code> <code>Set_Int_02_Parts_Panther3</code> |
| <code>parts_riot</code> | Nein | <code>Set_Int_02_Parts_Riot1</code> <code>Set_Int_02_Parts_Riot2</code> <code>Set_Int_02_Parts_Riot3</code> |
| <code>parts_cheno</code> | Nein | <code>Set_Int_02_Parts_Cheno1</code> <code>Set_Int_02_Parts_Cheno2</code> <code>Set_Int_02_Parts_Cheno3</code> |
| <code>parts_thruster</code> | Nein | <code>Set_Int_02_Parts_Thruster1</code> <code>Set_Int_02_Parts_Thruster2</code> <code>Set_Int_02_Parts_Thruster3</code> |
| <code>parts_avenger</code> | Ja | <code>Set_Int_02_Parts_Avenger1</code> <code>Set_Int_02_Parts_Avenger2</code> <code>Set_Int_02_Parts_Avenger3</code> |
| <code>outfits</code> | Ja | <code>Set_Int_02_outfit_paramedic</code> <code>Set_Int_02_outfit_morgue</code> <code>Set_Int_02_outfit_serverfarm</code> <code>Set_Int_02_outfit_iaa</code> <code>Set_Int_02_outfit_steal_avenger</code> <code>Set_Int_02_outfit_foundry</code> <code>Set_Int_02_outfit_riot_van</code> <code>Set_Int_02_outfit_stromberg</code> <code>Set_Int_02_outfit_sub_finale</code> <code>Set_Int_02_outfit_predator</code> <code>Set_Int_02_outfit_khanjali</code> <code>Set_Int_02_outfit_volatol</code> |
| <code>trophies</code> | Ja | <code>set_int_02_trophy1</code> <code>set_int_02_trophy_iaa</code> <code>set_int_02_trophy_sub</code> |
| <code>clutter_1</code> | Ja | <code>set_int_02_clutter1</code> |
| <code>clutter_2</code> | Ja | <code>set_int_02_clutter2</code> |
| <code>clutter_3</code> | Nein | <code>set_int_02_clutter3</code> |
| <code>clutter_4</code> | Nein | <code>set_int_02_clutter4</code> |
| <code>clutter_5</code> | Nein | <code>set_int_02_clutter5</code> |
| <code>crewemblem</code> | Nein | <code>set_int_02_crewemblem</code> |
| <code>exteriors</code> | Ja | IPLs: <code>xm_hatch_closed</code> <code>xm_siloentranceclosed_x17</code> <code>xm_bunkerentrance_door</code> <code>xm_hatches_terrain</code> <code>xm_hatches_terrain_lod</code> |
| <code>hatchcutscenes</code> | Nein | IPLs: <code>xm_hatch_01_cutscene</code> <code>xm_hatch_02_cutscene</code> <code>xm_hatch_03_cutscene</code> <code>xm_hatch_04_cutscene</code> <code>xm_hatch_06_cutscene</code> <code>xm_hatch_07_cutscene</code> <code>xm_hatch_08_cutscene</code> <code>xm_hatch_09_cutscene</code> <code>xm_hatch_10_cutscene</code> |

</details>

- Besonderes Verhalten: <code>object:xm_prop_x17_tem_control_01@372.115,4827.504,-58.47,0</code> <code>object:xm_prop_x17_tem_control_01@367.317,4846.729,-58.448,-16</code>
- Hinweise: One colour for the whole facility (bob74 applies the same colour index to shell, lounge, sleeping, security, cannon, trophies; 1 = utility ... 9 = supremacy). bob74 loads the hatch cutscene IPLs with the exteriors; off here (cutscene state). Privacy glass: the two wall remotes (xm_prop_x17_tem_control_01, bedroom and lounge) are placed as bob74 does by default (special object); the frosted glass itself (xm_prop_x17_l_glass_* created half transparent, without collision, over the frames) needs engine support and is not handled.
- Quellen: <code>S2</code> <code>S6:bob74_ipl/dlc_doomsday/facility</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Doomsday%20facility" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
