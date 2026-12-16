---
title: "Arena Workshop"
parent: "Arena War"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/arena.html"
permalink: "/pl/places/arena-workshop.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Arena Workshop

<div class="dd-place-head"><p class="dd-place-sentence">Część „Arena War” (Arena War).</p></div>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt><dd><span class="dd-code"><code>vector3(205.0, 5180.0, -90.0)</code><button type="button" class="vcopy" data-copy="vector3(205.0, 5180.0, -90.0)" data-done="Skopiowano" aria-label="Kopiuj vector3(205.0, 5180.0, -90.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punkt wejścia</dt><dd><span class="dd-code"><code>vector4(205.0, 5180.0, -90.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(205.0, 5180.0, -90.0, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(205.0, 5180.0, -90.0, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>arena.workshop.main</code><button type="button" class="vcopy" data-copy="arena.workshop.main" data-done="Skopiowano" aria-label="Kopiuj arena.workshop.main" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co możesz zmienić {#change}

### Włącz lub wyłącz

Ładowane domyślnie: Tak.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Każda linia poniżej to jeden wybór. Wstaw ją między nawiasy klamrowe `Config.Interiors['id'] = { }` w `config.lua`; pełny przykład je łączy.

### Styl

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="style = 'style01'" data-done="Skopiowano" aria-label="Kopiuj style = 'style01'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="style = 'style02'" data-done="Skopiowano" aria-label="Kopiuj style = 'style02'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="style = 'style03'" data-done="Skopiowano" aria-label="Kopiuj style = 'style03'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="style = 'style04'" data-done="Skopiowano" aria-label="Kopiuj style = 'style04'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="style = 'style05'" data-done="Skopiowano" aria-label="Kopiuj style = 'style05'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="style = 'style06'" data-done="Skopiowano" aria-label="Kopiuj style = 'style06'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="style = 'style07'" data-done="Skopiowano" aria-label="Kopiuj style = 'style07'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="style = 'style08'" data-done="Skopiowano" aria-label="Kopiuj style = 'style08'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 9<button type="button" class="vcopy" data-copy="style = 'style09'" data-done="Skopiowano" aria-label="Kopiuj style = 'style09'" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Odcień

wartość od 1 do 9, domyślnie 1

<span class="dd-code"><code>tint = 1</code><button type="button" class="vcopy" data-copy="tint = 1" data-done="Skopiowano" aria-label="Kopiuj tint = 1" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Warianty

**Workshop**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="variants = { booth = 'standard' }" data-done="Skopiowano" aria-label="Kopiuj variants = { booth = 'standard' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Benny’s<button type="button" class="vcopy" data-copy="variants = { booth = 'benny' }" data-done="Skopiowano" aria-label="Kopiuj variants = { booth = 'benny' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Weapons<button type="button" class="vcopy" data-copy="variants = { booth = 'weapons' }" data-done="Skopiowano" aria-label="Kopiuj variants = { booth = 'weapons' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Benny’s and weapons<button type="button" class="vcopy" data-copy="variants = { booth = 'combo' }" data-done="Skopiowano" aria-label="Kopiuj variants = { booth = 'combo' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Crowd**

<div class="dd-values"><span class="dd-value">Yes<button type="button" class="vcopy" data-copy="variants = { crowd = 'on' }" data-done="Skopiowano" aria-label="Kopiuj variants = { crowd = 'on' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">No <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="variants = { crowd = 'off' }" data-done="Skopiowano" aria-label="Kopiuj variants = { crowd = 'off' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Office**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="variants = { office = 'standard' }" data-done="Skopiowano" aria-label="Kopiuj variants = { office = 'standard' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Industrial<button type="button" class="vcopy" data-copy="variants = { office = 'industrial' }" data-done="Skopiowano" aria-label="Kopiuj variants = { office = 'industrial' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">High-tech<button type="button" class="vcopy" data-copy="variants = { office = 'hitech' }" data-done="Skopiowano" aria-label="Kopiuj variants = { office = 'hitech' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opcje

<details markdown="1">
<summary>Opcje (32)</summary>

| Opcja | Ładowane domyślnie | Linia do skopiowania |
|---|---|---|
| Bedroom closed | Tak | <span class="dd-code"><code>options = { bedroomblocker = false }</code><button type="button" class="vcopy" data-copy="options = { bedroomblocker = false }" data-done="Skopiowano" aria-label="Kopiuj options = { bedroomblocker = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 1 | Nie | <span class="dd-code"><code>options = { construction_01 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_01 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { construction_01 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 2 | Nie | <span class="dd-code"><code>options = { construction_02 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_02 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { construction_02 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 3 | Nie | <span class="dd-code"><code>options = { construction_03 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_03 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { construction_03 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| RC Bandito station | Nie | <span class="dd-code"><code>options = { bandito_rc = true }</code><button type="button" class="vcopy" data-copy="options = { bandito_rc = true }" data-done="Skopiowano" aria-label="Kopiuj options = { bandito_rc = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Christmas | Nie | <span class="dd-code"><code>options = { xmas = true }</code><button type="button" class="vcopy" data-copy="options = { xmas = true }" data-done="Skopiowano" aria-label="Kopiuj options = { xmas = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket01 | Nie | <span class="dd-code"><code>options = { trinket01 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket01 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trinket01 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket02 | Nie | <span class="dd-code"><code>options = { trinket02 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket02 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trinket02 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket03 | Nie | <span class="dd-code"><code>options = { trinket03 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket03 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trinket03 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket04 | Nie | <span class="dd-code"><code>options = { trinket04 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket04 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trinket04 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket06 | Nie | <span class="dd-code"><code>options = { trinket06 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket06 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trinket06 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket07 | Nie | <span class="dd-code"><code>options = { trinket07 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket07 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trinket07 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy01 | Nie | <span class="dd-code"><code>options = { trophy01 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy01 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy01 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy02 | Nie | <span class="dd-code"><code>options = { trophy02 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy02 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy02 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy03 | Nie | <span class="dd-code"><code>options = { trophy03 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy03 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy03 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy04 | Nie | <span class="dd-code"><code>options = { trophy04 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy04 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy04 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy05 | Nie | <span class="dd-code"><code>options = { trophy05 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy05 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy05 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy06 | Nie | <span class="dd-code"><code>options = { trophy06 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy06 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy06 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy07 | Nie | <span class="dd-code"><code>options = { trophy07 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy07 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy07 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy08 | Nie | <span class="dd-code"><code>options = { trophy08 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy08 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy08 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy09 | Nie | <span class="dd-code"><code>options = { trophy09 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy09 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy09 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy10 | Nie | <span class="dd-code"><code>options = { trophy10 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy10 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy10 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy11 | Nie | <span class="dd-code"><code>options = { trophy11 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy11 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy11 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy12 | Nie | <span class="dd-code"><code>options = { trophy12 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy12 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy12 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy13 | Nie | <span class="dd-code"><code>options = { trophy13 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy13 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy13 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy14 | Nie | <span class="dd-code"><code>options = { trophy14 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy14 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy14 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy15 | Nie | <span class="dd-code"><code>options = { trophy15 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy15 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy15 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy16 | Nie | <span class="dd-code"><code>options = { trophy16 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy16 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy16 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy17 | Nie | <span class="dd-code"><code>options = { trophy17 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy17 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy17 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy18 | Nie | <span class="dd-code"><code>options = { trophy18 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy18 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy18 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy19 | Nie | <span class="dd-code"><code>options = { trophy19 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy19 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy19 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy20 | Nie | <span class="dd-code"><code>options = { trophy20 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy20 = true }" data-done="Skopiowano" aria-label="Kopiuj options = { trophy20 = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['arena.workshop.main'] = {
    style = 'style01', -- Styl: Style 1 / Style 2 / Style 3 / Style 4 / Style 5 / Style 6 / Style 7 / Style 8 / Style 9
    tint = 1, -- Odcień: 1-9
    variants = {
        booth = 'standard', -- Workshop: Standard / Benny’s / Weapons / Benny’s and weapons
        crowd = 'off', -- Crowd: Yes / No
        office = 'standard', -- Office: Standard / Industrial / High-tech
    },
    options = {
        bedroomblocker = true, -- Bedroom closed
        construction_01 = false, -- Construction stage 1
        construction_02 = false, -- Construction stage 2
        construction_03 = false, -- Construction stage 3
        bandito_rc = false, -- RC Bandito station
        xmas = false, -- Christmas
        trinket01 = false, -- trinket01
        trinket02 = false, -- trinket02
        trinket03 = false, -- trinket03
        trinket04 = false, -- trinket04
        trinket06 = false, -- trinket06
        trinket07 = false, -- trinket07
        trophy01 = false, -- trophy01
        trophy02 = false, -- trophy02
        trophy03 = false, -- trophy03
        trophy04 = false, -- trophy04
        trophy05 = false, -- trophy05
        trophy06 = false, -- trophy06
        trophy07 = false, -- trophy07
        trophy08 = false, -- trophy08
        trophy09 = false, -- trophy09
        trophy10 = false, -- trophy10
        trophy11 = false, -- trophy11
        trophy12 = false, -- trophy12
        trophy13 = false, -- trophy13
        trophy14 = false, -- trophy14
        trophy15 = false, -- trophy15
        trophy16 = false, -- trophy16
        trophy17 = false, -- trophy17
        trophy18 = false, -- trophy18
        trophy19 = false, -- trophy19
        trophy20 = false, -- trophy20
    },
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
exports['disdev-ipl']:SetStyle('arena.workshop.main', { style = 'style01' })

-- klient: umieść własne obiekty, gdy wnętrze jest gotowe
exports['disdev-ipl']:OnReady('arena.workshop.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt><dd><code>online</code></dd></div><div><dt>Paczka DLC</dt><dd><code>mpchristmas2018</code> <span class="muted">Arena War</span></dd></div><div><dt>Minimalny build</dt><dd><code>1604</code></dd></div><div><dt>Ładowane domyślnie</dt><dd>Tak</dd></div><div><dt>Można wyłączyć</dt><dd>Tak</dd></div><div><dt>Archetyp</dt><dd><code>xs_x18_int_mod</code></dd></div><div><dt>Promień</dt><dd><code>120</code></dd></div><div><dt>Sprawdzone w grze</dt><dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">brak w bob74_ipl</span></dd></div></dl>

**IPL-e**

- Zawsze ładowane: <code>xs_arena_interior_mod</code>

**Style**

| Styl | Entity sety |
|---|---|
| <code>style01</code> <span class="dd-tag">domyślny</span> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_01</code> |
| <code>style02</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_02</code> |
| <code>style03</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_03</code> |
| <code>style04</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_04</code> |
| <code>style05</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_05</code> |
| <code>style06</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_06</code> |
| <code>style07</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_07</code> |
| <code>style08</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_08</code> |
| <code>style09</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_09</code> |

**Odcień**: <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Int_MOD_BOOTH_DEF</code> <code>Set_Int_MOD_BOOTH_BEN</code> <code>Set_Int_MOD_BOOTH_WP</code> <code>Set_Int_MOD_BOOTH_COMBO</code> <code>SET_OFFICE_STANDARD</code> <code>SET_OFFICE_INDUSTRIAL</code> <code>SET_OFFICE_HITECH</code> <code>Set_Mod1_Style_01</code> <code>Set_Mod1_Style_02</code> <code>Set_Mod1_Style_03</code> <code>Set_Mod1_Style_04</code> <code>Set_Mod1_Style_05</code> <code>Set_Mod1_Style_06</code> <code>Set_Mod1_Style_07</code> <code>Set_Mod1_Style_08</code> <code>Set_Mod1_Style_09</code> (wartość od 1 do 9, domyślnie 1)

**Warianty**

| Grupa | Wartości | Entity sety |
|---|---|---|
| <code>booth</code> | <code>standard</code> <span class="dd-tag">domyślny</span> | <code>Set_Int_MOD_BOOTH_DEF</code> |
|  | <code>benny</code> | <code>Set_Int_MOD_BOOTH_BEN</code> |
|  | <code>weapons</code> | <code>Set_Int_MOD_BOOTH_WP</code> |
|  | <code>combo</code> | <code>Set_Int_MOD_BOOTH_COMBO</code> |
| <code>crowd</code> | <code>on</code> | <code>set_arena_peds</code> |
|  | <code>off</code> <span class="dd-tag">domyślny</span> | <code>set_arena_no peds</code> |
| <code>office</code> | <code>standard</code> <span class="dd-tag">domyślny</span> | <code>SET_OFFICE_STANDARD</code> |
|  | <code>industrial</code> | <code>SET_OFFICE_INDUSTRIAL</code> |
|  | <code>hitech</code> | <code>SET_OFFICE_HITECH</code> |

<details markdown="1">
<summary>Opcje (32)</summary>

| Opcja | Ładowane domyślnie | Entity sety |
|---|---|---|
| <code>bedroomblocker</code> | Tak | <code>Set_Int_MOD_BEDROOM_BLOCKER</code> |
| <code>construction_01</code> | Nie | <code>Set_Int_MOD_CONSTRUCTION_01</code> |
| <code>construction_02</code> | Nie | <code>Set_Int_MOD_CONSTRUCTION_02</code> |
| <code>construction_03</code> | Nie | <code>Set_Int_MOD_CONSTRUCTION_03</code> |
| <code>bandito_rc</code> | Nie | <code>SET_BANDITO_RC</code> |
| <code>xmas</code> | Nie | <code>SET_XMAS_DECORATIONS</code> |
| <code>trinket01</code> | Nie | <code>SET_OFFICE_TRINKET_01</code> |
| <code>trinket02</code> | Nie | <code>SET_OFFICE_TRINKET_02</code> |
| <code>trinket03</code> | Nie | <code>SET_OFFICE_TRINKET_03</code> |
| <code>trinket04</code> | Nie | <code>SET_OFFICE_TRINKET_04</code> |
| <code>trinket06</code> | Nie | <code>SET_OFFICE_TRINKET_06</code> |
| <code>trinket07</code> | Nie | <code>SET_OFFICE_TRINKET_07</code> |
| <code>trophy01</code> | Nie | <code>Set_Int_MOD_TROPHY_CAREER</code> |
| <code>trophy02</code> | Nie | <code>Set_Int_MOD_TROPHY_SCORE</code> |
| <code>trophy03</code> | Nie | <code>Set_Int_MOD_TROPHY_WAGEWORKER</code> |
| <code>trophy04</code> | Nie | <code>Set_Int_MOD_TROPHY_TIME_SERVED</code> |
| <code>trophy05</code> | Nie | <code>Set_Int_MOD_TROPHY_GOT_ONE</code> |
| <code>trophy06</code> | Nie | <code>Set_Int_MOD_TROPHY_OUTTA_HERE</code> |
| <code>trophy07</code> | Nie | <code>Set_Int_MOD_TROPHY_SHUNT</code> |
| <code>trophy08</code> | Nie | <code>Set_Int_MOD_TROPHY_BOBBY</code> |
| <code>trophy09</code> | Nie | <code>Set_Int_MOD_TROPHY_KILLED</code> |
| <code>trophy10</code> | Nie | <code>Set_Int_MOD_TROPHY_CROWD</code> |
| <code>trophy11</code> | Nie | <code>Set_Int_MOD_TROPHY_DUCK</code> |
| <code>trophy12</code> | Nie | <code>Set_Int_MOD_TROPHY_BANDITO</code> |
| <code>trophy13</code> | Nie | <code>Set_Int_MOD_TROPHY_SPINNER</code> |
| <code>trophy14</code> | Nie | <code>Set_Int_MOD_TROPHY_LENS</code> |
| <code>trophy15</code> | Nie | <code>Set_Int_MOD_TROPHY_WAR</code> |
| <code>trophy16</code> | Nie | <code>Set_Int_MOD_TROPHY_UNSTOPPABLE</code> |
| <code>trophy17</code> | Nie | <code>Set_Int_MOD_TROPHY_CONTACT</code> |
| <code>trophy18</code> | Nie | <code>Set_Int_MOD_TROPHY_TOWER</code> |
| <code>trophy19</code> | Nie | <code>Set_Int_MOD_TROPHY_STEP</code> |
| <code>trophy20</code> | Nie | <code>Set_Int_MOD_TROPHY_PEGASUS</code> |

</details>

- Uwagi: Not in bob74. S5 (am_mp_arena_garage, level 0 = xs_x18_int_mod): the shell set is always on, then one booth (default, Benny, weapons or both upgrades), the bedroom blocker without the bedroom upgrade, an office when bought (on by default here: without it the office level is bare), one of nine styles (Set_Mod1_Style_01..09), and set_arena_peds or &quot;set_arena_no peds&quot; (the game always activates one of them). The game always tints the shell, booth, office and style with the colour chosen on arenawar.tv (1 to 9, 1 when none) and never leaves them at 0, so the tint is 1 to 9 here (tint 0 is the likely cause of the untextured office seen in game on 14/12). Choices mirror the arenawar.tv upgrades (S8): booth (mechanic, Benny's, weapons), office, personal quarters (bedroom blocker off), style and colour. Extras (S5 am_mp_arena_garage): the RC Bandito station, the Christmas decorations, six office trinkets (05 does not exist) and the 20 career trophies (Set_Int_MOD_TROPHY_*, in the order of the game table), each shown when won. Unknown: set_bench_clutter, one hash-only set.
- Źródła: <code>S1</code> <code>S2</code> <code>S5:am_mp_arena_garage</code> <code>S8:arenawar.tv</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Arena%20workshop" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
