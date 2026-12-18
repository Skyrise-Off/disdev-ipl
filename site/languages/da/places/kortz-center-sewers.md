---
title: "Kortz Center sewers"
parent: "The Kortz Center Heist"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/kortz.html"
permalink: "/da/places/kortz-center-sewers.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center sewers

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.sewers/1-full.webp' | relative_url }}" alt="Kortz Center sewers, skærmbillede fra spillet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.sewers/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.sewers/2-card.webp' | relative_url }}" alt="Kortz Center sewers, visning 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.sewers/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.sewers/3-card.webp' | relative_url }}" alt="Kortz Center sewers, visning 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skærmbilleder fra spillet af DisDev. Spilindhold © Rockstar Games / Take-Two Interactive. Disse billeder er ikke under MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del af »The Kortz Center Heist« (The Kortz Center Heist).</p>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(2675.3, 5927.8, -65.6)</code><button type="button" class="vcopy" data-copy="vector3(2675.3, 5927.8, -65.6)" data-done="Kopieret" aria-label="Kopiér vector3(2675.3, 5927.8, -65.6)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Indgangspunkt</dt> <dd><span class="dd-code"><code>vector4(2675.3, 5927.8, -65.6, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2675.3, 5927.8, -65.6, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(2675.3, 5927.8, -65.6, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ikke registreret endnu: denne vector4 bruger heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.sewers</code><button type="button" class="vcopy" data-copy="kortz.interior.sewers" data-done="Kopieret" aria-label="Kopiér kortz.interior.sewers" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Hvad du kan ændre {#change}

### Slå til eller fra

Dette sted er altid en del af kortet: der er ingen kontakt til at slå det fra.

Hver knap kopierer en komplet linje, der virker for sig selv (serverscript, samme valg som i config.lua). Det komplette eksempel nedenfor samler det hele.

### Indstillinger

<details markdown="1">
<summary>Indstillinger (20)</summary>

| Indstilling | Indlæses som standard | Linje til at kopiere |
|---|---|---|
| Gate 1A | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 1B | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 1C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2A | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2B | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3A | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3B | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3D | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3E | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4B | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4E | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5A | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5E | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6C | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6D | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6E | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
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

-- server: samme valg for alle spillere, beholdes efter en genstart
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.sewers')

-- klient: placér dine egne objekter, når interiøren er klar
exports['disdev-ipl']:OnReady('kortz.interior.sewers', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-pakke</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Laveste build</dt> <dd><code>3889</code></dd> </div><div><dt>Indlæses som standard</dt> <dd>Ja</dd> </div><div><dt>Kan slås fra</dt> <dd>Nej <span class="muted">(altid en del af kortet)</span></dd> </div><div><dt>Archetype</dt> <dd><code>m26_1_int_sewers_access</code></dd> </div><div><dt>Radius</dt> <dd><code>120</code></dd> </div><div><dt>Kontrolleret i spillet</dt> <dd><span class="muted">Ikke testet i spillet endnu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzSewers</code></dd> </div></dl>

<details markdown="1">
<summary>Indstillinger (20)</summary>

| Indstilling | Indlæses som standard | Entity sets |
|---|---|---|
| <code>gate_01a</code> | Nej | <code>set_gate_01a</code> |
| <code>gate_01b</code> | Nej | <code>set_gate_01b</code> |
| <code>gate_01c</code> | Nej | <code>set_gate_01c</code> |
| <code>gate_02a</code> | Nej | <code>set_gate_02a</code> |
| <code>gate_02b</code> | Nej | <code>set_gate_02b</code> |
| <code>gate_02c</code> | Nej | <code>set_gate_02c</code> |
| <code>gate_03a</code> | Nej | <code>set_gate_03a</code> |
| <code>gate_03b</code> | Nej | <code>set_gate_03b</code> |
| <code>gate_03c</code> | Nej | <code>set_gate_03c</code> |
| <code>gate_03d</code> | Nej | <code>set_gate_03d</code> |
| <code>gate_03e</code> | Nej | <code>set_gate_03e</code> |
| <code>gate_04b</code> | Nej | <code>set_gate_04b</code> |
| <code>gate_04c</code> | Nej | <code>set_gate_04c</code> |
| <code>gate_04e</code> | Nej | <code>set_gate_04e</code> |
| <code>gate_05a</code> | Nej | <code>set_gate_05a</code> |
| <code>gate_05c</code> | Nej | <code>set_gate_05c</code> |
| <code>gate_05e</code> | Nej | <code>set_gate_05e</code> |
| <code>gate_06c</code> | Nej | <code>set_gate_06c</code> |
| <code>gate_06d</code> | Nej | <code>set_gate_06d</code> |
| <code>gate_06e</code> | Nej | <code>set_gate_06e</code> |

</details>

- Noter: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). bob74 has no LoadDefault here (no gate applied). Which gates make a sensible default route: to check in game or in S5 (fm_content_kortz_*).
- Kilder: <code>S5:freemode</code> <code>S6:bob74_ipl/dlc_kortz/sewers</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20sewers" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
