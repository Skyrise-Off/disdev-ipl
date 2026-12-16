---
title: "Hangar"
parent: "Hangars"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/smuggler.html"
permalink: "/da/places/hangar.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Hangar



<p class="dd-place-sentence">Del af »Smuggler’s Run« (Hangars).</p>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(-1267.0, -3013.135, -49.5)</code><button type="button" class="vcopy" data-copy="vector3(-1267.0, -3013.135, -49.5)" data-done="Kopieret" aria-label="Kopiér vector3(-1267.0, -3013.135, -49.5)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Indgangspunkt</dt> <dd><span class="dd-code"><code>vector4(-1253.66, -2998.8, -48.49, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1253.66, -2998.8, -48.49, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(-1253.66, -2998.8, -48.49, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt fra spilfilerne, endnu ikke målt i spillet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>smuggler.hangar.main</code><button type="button" class="vcopy" data-copy="smuggler.hangar.main" data-done="Kopieret" aria-label="Kopiér smuggler.hangar.main" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Hvad du kan ændre {#change}

### Slå til eller fra

Indlæses som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Hver knap kopierer en komplet linje, der virker for sig selv (serverscript, samme valg som i config.lua). Det komplette eksempel nedenfor samler det hele.

### Farvetone

værdi 0 til 9, standard 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Farvetonegrupper

| Gruppe | Værdier | Linje til at kopiere |
|---|---|---|
| Decal | værdi 0 til 9, standard 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crane | værdi 0 til 9, standard 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Workshop area | værdi 0 til 9, standard 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bedroom | værdi 0 til 9, standard 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light fittings | værdi 0 til 2, standard 2 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

### Varianter

**Floor**

<div class="dd-values"><span class="dd-value is-default">Plain <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'plain' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'plain' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Raw<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'raw' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'raw' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Decal**

<div class="dd-values"><span class="dd-value is-default">Decal 1 <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal1' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal1' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal2' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal2' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal3' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal3' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal4' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal4' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal5' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal5' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal6' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal6' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal7' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal7' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal8' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal8' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal9' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal9' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Office**

<div class="dd-values"><span class="dd-value is-default">Basic <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'basic' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'basic' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Modern<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'modern' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'modern' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditional<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'traditional' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'traditional' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bedroom**

<div class="dd-values"><span class="dd-value is-default">Modern <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'modern' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'modern' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditional<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'traditional' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'traditional' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Blinds**

<div class="dd-values"><span class="dd-value is-default">Open <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'open' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'open' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Closed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'closed' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'closed' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Ceiling lights**

<div class="dd-values"><span class="dd-value is-default">Yellow <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'yellow' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'yellow' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'b' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'b' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">C<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'c' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'c' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Wall lights**

<div class="dd-values"><span class="dd-value is-default">Neutral <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'neutral' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'neutral' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint01' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint01' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint02' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint02' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint03' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint03' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint04' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint04' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint05' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint05' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint06' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint06' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint07' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint07' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint08' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint08' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint09' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint09' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Indstillinger

| Indstilling | Indlæses som standard | Linje til at kopiere |
|---|---|---|
| Shell | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crane | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Workshop area | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bedroom tint | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light fittings | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
Config.Interiors['smuggler.hangar.main'] = {
    tint = 1, -- Farvetone: 0-9
    tints = {
        decal = 1, -- Decal: 0-9
        crane = 1, -- Crane: 0-9
        modarea = 1, -- Workshop area: 0-9
        bedroom = 1, -- Bedroom: 0-9
        fakelights = 2, -- Light fittings: 0-2
    },
    variants = {
        floor = 'plain', -- Floor: Plain / Raw
        decal = 'decal1', -- Decal: 9 værdier
        office = 'basic', -- Office: Basic / Modern / Traditional
        bedroom = 'modern', -- Bedroom: Modern / Traditional
        blinds = 'open', -- Blinds: Open / Closed
        ceilinglights = 'yellow', -- Ceiling lights: Yellow / B / C
        walllights = 'neutral', -- Wall lights: 10 værdier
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

-- server: samme valg for alle spillere, beholdes efter en genstart
exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)

-- klient: placér dine egne objekter, når interiøren er klar
exports['disdev-ipl']:OnReady('smuggler.hangar.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-pakke</dt> <dd><code>mpsmuggler</code> <span class="muted">Smuggler’s Run</span></dd> </div><div><dt>Laveste build</dt> <dd><code>1604</code></dd> </div><div><dt>Indlæses som standard</dt> <dd>Ja</dd> </div><div><dt>Kan slås fra</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>sm_smugdlc_int_01</code></dd> </div><div><dt>Radius</dt> <dd><code>120</code></dd> </div><div><dt>Kontrolleret i spillet</dt> <dd><span class="muted">Ikke testet i spillet endnu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetSmugglerHangarObject</code></dd> </div></dl>

**IPL'er**

- Altid indlæst: <code>sm_smugdlc_interior_placement_interior_0_smugdlc_int_01_milo_</code>

**Farvetone**: <code>set_tint_shell</code> (værdi 0 til 9, standard 1)

**Farvetonegrupper**

| Gruppe | Entity sets |
|---|---|
| <code>decal</code> | <code>set_floor_decal_1</code> <code>set_floor_decal_2</code> <code>set_floor_decal_3</code> <code>set_floor_decal_4</code> <code>set_floor_decal_5</code> <code>set_floor_decal_6</code> <code>set_floor_decal_7</code> <code>set_floor_decal_8</code> <code>set_floor_decal_9</code> (værdi 0 til 9, standard 1) |
| <code>crane</code> | <code>set_crane_tint</code> (værdi 0 til 9, standard 1) |
| <code>modarea</code> | <code>set_modarea</code> (værdi 0 til 9, standard 1) |
| <code>bedroom</code> | <code>set_bedroom_tint</code> (værdi 0 til 9, standard 1) |
| <code>fakelights</code> | <code>set_lighting_tint_props</code> (værdi 0 til 2, standard 2) |

<details markdown="1">
<summary>Varianter (31)</summary>

| Gruppe | Værdier | Entity sets |
|---|---|---|
| <code>floor</code> | <code>plain</code> <span class="dd-tag">standard</span> | <code>set_floor_1</code> |
|  | <code>raw</code> | <code>set_floor_2</code> |
| <code>decal</code> | <code>decal1</code> <span class="dd-tag">standard</span> | <code>set_floor_decal_1</code> |
|  | <code>decal2</code> | <code>set_floor_decal_2</code> |
|  | <code>decal3</code> | <code>set_floor_decal_3</code> |
|  | <code>decal4</code> | <code>set_floor_decal_4</code> |
|  | <code>decal5</code> | <code>set_floor_decal_5</code> |
|  | <code>decal6</code> | <code>set_floor_decal_6</code> |
|  | <code>decal7</code> | <code>set_floor_decal_7</code> |
|  | <code>decal8</code> | <code>set_floor_decal_8</code> |
|  | <code>decal9</code> | <code>set_floor_decal_9</code> |
| <code>office</code> | <code>basic</code> <span class="dd-tag">standard</span> | <code>set_office_basic</code> |
|  | <code>modern</code> | <code>set_office_modern</code> |
|  | <code>traditional</code> | <code>set_office_traditional</code> |
| <code>bedroom</code> | <code>modern</code> <span class="dd-tag">standard</span> | <code>set_bedroom_modern</code> |
|  | <code>traditional</code> | <code>set_bedroom_traditional</code> |
| <code>blinds</code> | <code>open</code> <span class="dd-tag">standard</span> | <code>set_bedroom_blinds_open</code> |
|  | <code>closed</code> | <code>set_bedroom_blinds_closed</code> |
| <code>ceilinglights</code> | <code>yellow</code> <span class="dd-tag">standard</span> | <code>set_lighting_hangar_a</code> |
|  | <code>b</code> | <code>set_lighting_hangar_b</code> |
|  | <code>c</code> | <code>set_lighting_hangar_c</code> |
| <code>walllights</code> | <code>neutral</code> <span class="dd-tag">standard</span> | <code>set_lighting_wall_neutral</code> |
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

**Indstillinger**

| Indstilling | Indlæses som standard | Entity sets |
|---|---|---|
| <code>shell</code> | Ja | <code>set_tint_shell</code> |
| <code>crane</code> | Ja | <code>set_crane_tint</code> |
| <code>modarea</code> | Ja | <code>set_modarea</code> |
| <code>bedroomtint</code> | Ja | <code>set_bedroom_tint</code> |
| <code>fakelights</code> | Ja | <code>set_lighting_tint_props</code> |
| <code>clutter</code> | Nej | <code>set_bedroom_clutter</code> |

- Noter: Shell tint default not recorded from bob74 (1 used). Which floor set is 'plain' to check in game.
- Kilder: <code>S2</code> <code>S6:bob74_ipl/dlc_smuggler/hangar</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20hangar" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
