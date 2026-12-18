---
title: "Kortz Center sewers"
parent: "The Kortz Center Heist"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/kortz.html"
permalink: "/pl/places/kortz-center-sewers.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center sewers

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.sewers/1-full.webp' | relative_url }}" alt="Kortz Center sewers, zrzut ekranu z gry" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.sewers/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.sewers/2-card.webp' | relative_url }}" alt="Kortz Center sewers, widok 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.sewers/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.sewers/3-card.webp' | relative_url }}" alt="Kortz Center sewers, widok 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Zrzuty ekranu z gry wykonane przez DisDev. Zawartość gry © Rockstar Games / Take-Two Interactive. Te obrazy nie podlegają licencji MIT.</figcaption></figure>

<p class="dd-place-sentence">Część „The Kortz Center Heist” (The Kortz Center Heist).</p>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt> <dd><span class="dd-code"><code>vector3(2675.3, 5927.8, -65.6)</code><button type="button" class="vcopy" data-copy="vector3(2675.3, 5927.8, -65.6)" data-done="Skopiowano" aria-label="Kopiuj vector3(2675.3, 5927.8, -65.6)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punkt wejścia</dt> <dd><span class="dd-code"><code>vector4(2675.3, 5927.8, -65.6, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2675.3, 5927.8, -65.6, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(2675.3, 5927.8, -65.6, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.sewers</code><button type="button" class="vcopy" data-copy="kortz.interior.sewers" data-done="Skopiowano" aria-label="Kopiuj kortz.interior.sewers" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Co możesz zmienić {#change}

### Włącz lub wyłącz

To miejsce zawsze jest częścią mapy: nie ma przełącznika, aby je wyłączyć.

Każdy przycisk kopiuje kompletną linię, która działa sama (skrypt serwera, te same wybory co w config.lua). Pełny przykład poniżej łączy wszystko.

### Opcje

<details markdown="1">
<summary>Opcje (20)</summary>

| Opcja | Ładowane domyślnie | Linia do skopiowania |
|---|---|---|
| Gate 1A | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 1B | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 1C | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2A | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2B | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2C | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3A | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3B | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3C | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3D | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3E | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4B | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4C | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4E | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5A | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5C | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5E | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6C | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6D | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6E | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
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

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.sewers')

-- klient: umieść własne obiekty, gdy wnętrze jest gotowe
exports['disdev-ipl']:OnReady('kortz.interior.sewers', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt> <dd><code>online</code></dd> </div><div><dt>Paczka DLC</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Minimalny build</dt> <dd><code>3889</code></dd> </div><div><dt>Ładowane domyślnie</dt> <dd>Tak</dd> </div><div><dt>Można wyłączyć</dt> <dd>Nie <span class="muted">(zawsze jest częścią mapy)</span></dd> </div><div><dt>Archetyp</dt> <dd><code>m26_1_int_sewers_access</code></dd> </div><div><dt>Promień</dt> <dd><code>120</code></dd> </div><div><dt>Sprawdzone w grze</dt> <dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzSewers</code></dd> </div></dl>

<details markdown="1">
<summary>Opcje (20)</summary>

| Opcja | Ładowane domyślnie | Entity sety |
|---|---|---|
| <code>gate_01a</code> | Nie | <code>set_gate_01a</code> |
| <code>gate_01b</code> | Nie | <code>set_gate_01b</code> |
| <code>gate_01c</code> | Nie | <code>set_gate_01c</code> |
| <code>gate_02a</code> | Nie | <code>set_gate_02a</code> |
| <code>gate_02b</code> | Nie | <code>set_gate_02b</code> |
| <code>gate_02c</code> | Nie | <code>set_gate_02c</code> |
| <code>gate_03a</code> | Nie | <code>set_gate_03a</code> |
| <code>gate_03b</code> | Nie | <code>set_gate_03b</code> |
| <code>gate_03c</code> | Nie | <code>set_gate_03c</code> |
| <code>gate_03d</code> | Nie | <code>set_gate_03d</code> |
| <code>gate_03e</code> | Nie | <code>set_gate_03e</code> |
| <code>gate_04b</code> | Nie | <code>set_gate_04b</code> |
| <code>gate_04c</code> | Nie | <code>set_gate_04c</code> |
| <code>gate_04e</code> | Nie | <code>set_gate_04e</code> |
| <code>gate_05a</code> | Nie | <code>set_gate_05a</code> |
| <code>gate_05c</code> | Nie | <code>set_gate_05c</code> |
| <code>gate_05e</code> | Nie | <code>set_gate_05e</code> |
| <code>gate_06c</code> | Nie | <code>set_gate_06c</code> |
| <code>gate_06d</code> | Nie | <code>set_gate_06d</code> |
| <code>gate_06e</code> | Nie | <code>set_gate_06e</code> |

</details>

- Uwagi: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). bob74 has no LoadDefault here (no gate applied). Which gates make a sensible default route: to check in game or in S5 (fm_content_kortz_*).
- Źródła: <code>S5:freemode</code> <code>S6:bob74_ipl/dlc_kortz/sewers</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20sewers" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
