---
title: "Auto Shop"
parent: "Los Santos Tuners"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/tuner.html"
permalink: "/pl/places/auto-shop.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Auto Shop



<p class="dd-place-sentence">Część „Los Santos Tuners” (Los Santos Tuners).</p>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt> <dd><span class="dd-code"><code>vector3(-1350.0, 160.0, -100.0)</code><button type="button" class="vcopy" data-copy="vector3(-1350.0, 160.0, -100.0)" data-done="Skopiowano" aria-label="Kopiuj vector3(-1350.0, 160.0, -100.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punkt wejścia</dt> <dd><span class="dd-code"><code>vector4(-1357.85, 165.96, -99.03, 184.9)</code><button type="button" class="vcopy" data-copy="vector4(-1357.85, 165.96, -99.03, 184.9)" data-done="Skopiowano" aria-label="Kopiuj vector4(-1357.85, 165.96, -99.03, 184.9)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punkt kandydujący z plików gry, jeszcze niezmierzony w grze</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>tuner.autoshop.main</code><button type="button" class="vcopy" data-copy="tuner.autoshop.main" data-done="Skopiowano" aria-label="Kopiuj tuner.autoshop.main" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Co możesz zmienić {#change}

### Włącz lub wyłącz

Ładowane domyślnie: Tak.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Każdy przycisk kopiuje kompletną linię, która działa sama (skrypt serwera, te same wybory co w config.lua). Pełny przykład poniżej łączy wszystko.

### Styl

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style1' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style1' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style2' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style2' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style3' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style3' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style4' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style4' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style5' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style5' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style6' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style6' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style7' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style7' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style8' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style8' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Style 9 <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Warianty

**Car lift**

<div class="dd-values"><span class="dd-value is-default">Default <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'default' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'default' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Cutscene<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'cutscene' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'cutscene' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Purchase<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'purchase' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'purchase' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bedroom**

<div class="dd-values"><span class="dd-value is-default">Furnished <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'furnished' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'furnished' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Empty<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'empty' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'empty' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opcje

<details markdown="1">
<summary>Opcje (22)</summary>

| Opcja | Ładowane domyślnie | Linia do skopiowania |
|---|---|---|
| Bombs | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Boxes | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cabinets | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chalkboard | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Container | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cut seats | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Default table | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drive | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| ECU | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| IAA files | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Jammers | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Laptop | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light box | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Meth lab equipment | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| License plate | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Scope | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Table | Nie | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thermal charges | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Tints | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Train | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Virus | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Tak | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['tuner.autoshop.main'] = {
    style = 'style9', -- Styl: 9 wartości
    variants = {
        carlift = 'default', -- Car lift: Default / Cutscene / Purchase
        bedroom = 'furnished', -- Bedroom: Furnished / Empty
    },
    options = {
        bombs = true, -- Bombs
        boxclutter = false, -- Boxes
        cabinets = false, -- Cabinets
        chalkboard = false, -- Chalkboard
        container = false, -- Container
        cutseats = false, -- Cut seats
        deftable = false, -- Default table
        drive = true, -- Drive
        ecu = true, -- ECU
        iaa = true, -- IAA files
        jammers = true, -- Jammers
        laptop = true, -- Laptop
        lightbox = true, -- Light box
        methlab = false, -- Meth lab equipment
        plate = true, -- License plate
        scope = true, -- Scope
        table = false, -- Table
        thermal = true, -- Thermal charges
        tints = true, -- Tints
        train = true, -- Train
        virus = true, -- Virus
        exteriors = true, -- Exterior
    },
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })

-- klient: umieść własne obiekty, gdy wnętrze jest gotowe
exports['disdev-ipl']:OnReady('tuner.autoshop.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt> <dd><code>online</code></dd> </div><div><dt>Paczka DLC</dt> <dd><code>mptuner</code> <span class="muted">Los Santos Tuners</span></dd> </div><div><dt>Minimalny build</dt> <dd><code>2372</code></dd> </div><div><dt>Ładowane domyślnie</dt> <dd>Tak</dd> </div><div><dt>Można wyłączyć</dt> <dd>Tak</dd> </div><div><dt>Archetyp</dt> <dd><code>tr_tuner_mod_garage</code></dd> </div><div><dt>Promień</dt> <dd><code>80</code></dd> </div><div><dt>Sprawdzone w grze</dt> <dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetTunerGarageObject</code></dd> </div></dl>

**IPL-e**

- Pomieszczenie ładowane przez grę (usuwane po wyłączeniu): <code>tr_int_placement_tr_interior_0_tuner_mod_garage_milo_</code>

**Style**

| Styl | Entity sety |
|---|---|
| <code>style1</code> | <code>entity_set_style_1</code> |
| <code>style2</code> | <code>entity_set_style_2</code> |
| <code>style3</code> | <code>entity_set_style_3</code> |
| <code>style4</code> | <code>entity_set_style_4</code> |
| <code>style5</code> | <code>entity_set_style_5</code> |
| <code>style6</code> | <code>entity_set_style_6</code> |
| <code>style7</code> | <code>entity_set_style_7</code> |
| <code>style8</code> | <code>entity_set_style_8</code> |
| <code>style9</code> <span class="dd-tag">domyślny</span> | <code>entity_set_style_9</code> |

**Warianty**

| Grupa | Wartości | Entity sety |
|---|---|---|
| <code>carlift</code> | <code>default</code> <span class="dd-tag">domyślny</span> | <code>entity_set_car_lift_default</code> |
|  | <code>cutscene</code> | <code>entity_set_car_lift_cutscene</code> |
|  | <code>purchase</code> | <code>entity_set_car_lift_purchase</code> |
| <code>bedroom</code> | <code>furnished</code> <span class="dd-tag">domyślny</span> | <code>entity_set_bedroom</code> |
|  | <code>empty</code> | <code>entity_set_bedroom_empty</code> |

<details markdown="1">
<summary>Opcje (22)</summary>

| Opcja | Ładowane domyślnie | Entity sety |
|---|---|---|
| <code>bombs</code> | Tak | <code>entity_set_bombs</code> |
| <code>boxclutter</code> | Nie | <code>entity_set_box_clutter</code> |
| <code>cabinets</code> | Nie | <code>entity_set_cabinets</code> |
| <code>chalkboard</code> | Nie | <code>entity_set_chalkboard</code> |
| <code>container</code> | Nie | <code>entity_set_container</code> |
| <code>cutseats</code> | Nie | <code>entity_set_cut_seats</code> |
| <code>deftable</code> | Nie | <code>entity_set_def_table</code> |
| <code>drive</code> | Tak | <code>entity_set_drive</code> |
| <code>ecu</code> | Tak | <code>entity_set_ecu</code> |
| <code>iaa</code> | Tak | <code>entity_set_IAA</code> |
| <code>jammers</code> | Tak | <code>entity_set_jammers</code> |
| <code>laptop</code> | Tak | <code>entity_set_laptop</code> |
| <code>lightbox</code> | Tak | <code>entity_set_lightbox</code> |
| <code>methlab</code> | Nie | <code>entity_set_methLab</code> |
| <code>plate</code> | Tak | <code>entity_set_plate</code> |
| <code>scope</code> | Tak | <code>entity_set_scope</code> |
| <code>table</code> | Nie | <code>entity_set_table</code> |
| <code>thermal</code> | Tak | <code>entity_set_thermal</code> |
| <code>tints</code> | Tak | <code>entity_set_tints</code> |
| <code>train</code> | Tak | <code>entity_set_train</code> |
| <code>virus</code> | Tak | <code>entity_set_virus</code> |
| <code>exteriors</code> | Tak | IPL-e: <code>tr_tuner_shop_burton</code> <code>tr_tuner_shop_mesa</code> <code>tr_tuner_shop_mission</code> <code>tr_tuner_shop_rancho</code> <code>tr_tuner_shop_strawberry</code> |

</details>

- Uwagi: bob74 enables the three car lift sets together (bug); here one at a time.
- Źródła: <code>S2</code> <code>S1</code> <code>S6:bob74_ipl/dlc_tuner/garage</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Auto%20shop" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
