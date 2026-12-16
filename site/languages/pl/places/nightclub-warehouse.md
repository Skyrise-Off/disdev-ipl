---
title: "Nightclub warehouse"
parent: "Nightclubs"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/afterhours.html"
permalink: "/pl/places/nightclub-warehouse.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Nightclub warehouse

<div class="dd-place-head"><p class="dd-place-sentence">Część „After Hours” (Nightclubs).</p></div>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt><dd><span class="dd-code"><code>vector3(-1505.783, -3012.587, -80.0)</code><button type="button" class="vcopy" data-copy="vector3(-1505.783, -3012.587, -80.0)" data-done="Skopiowano" aria-label="Kopiuj vector3(-1505.783, -3012.587, -80.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punkt wejścia</dt><dd><span class="dd-code"><code>vector4(-1505.783, -3012.587, -80.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1505.783, -3012.587, -80.0, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(-1505.783, -3012.587, -80.0, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>afterhours.warehouse.main</code><button type="button" class="vcopy" data-copy="afterhours.warehouse.main" data-done="Skopiowano" aria-label="Kopiuj afterhours.warehouse.main" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co możesz zmienić {#change}

### Włącz lub wyłącz

Ładowane domyślnie: Tak.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('afterhours.warehouse.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('afterhours.warehouse.main', false)" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetEnabled('afterhours.warehouse.main', false)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Każda linia poniżej to jeden wybór. Wstaw ją między nawiasy klamrowe `Config.Interiors['id'] = { }` w `config.lua`; pełny przykład je łączy.

### Warianty

**Floor shown**

<div class="dd-values"><span class="dd-value is-default">Level 1 <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="variants = { level = 'level1' }" data-done="Skopiowano" aria-label="Kopiuj variants = { level = 'level1' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Level 2<button type="button" class="vcopy" data-copy="variants = { level = 'level2' }" data-done="Skopiowano" aria-label="Kopiuj variants = { level = 'level2' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Level 3<button type="button" class="vcopy" data-copy="variants = { level = 'level3' }" data-done="Skopiowano" aria-label="Kopiuj variants = { level = 'level3' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Level 4<button type="button" class="vcopy" data-copy="variants = { level = 'level4' }" data-done="Skopiowano" aria-label="Kopiuj variants = { level = 'level4' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Level 5<button type="button" class="vcopy" data-copy="variants = { level = 'level5' }" data-done="Skopiowano" aria-label="Kopiuj variants = { level = 'level5' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Equipment**

<div class="dd-values"><span class="dd-value is-default">Upgraded <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="variants = { equipment = 'upgrade' }" data-done="Skopiowano" aria-label="Kopiuj variants = { equipment = 'upgrade' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Basic<button type="button" class="vcopy" data-copy="variants = { equipment = 'basic' }" data-done="Skopiowano" aria-label="Kopiuj variants = { equipment = 'basic' }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opcje

<details markdown="1">
<summary>Opcje (52)</summary>

| Opcja | Ładowane domyślnie | Linia do skopiowania |
|---|---|---|
| Clutter | Tak | <span class="dd-code"><code>options = { clutter = false }</code><button type="button" class="vcopy" data-copy="options = { clutter = false }" data-done="Skopiowano" aria-label="Kopiuj options = { clutter = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Security | Tak | <span class="dd-code"><code>options = { security = false }</code><button type="button" class="vcopy" data-copy="options = { security = false }" data-done="Skopiowano" aria-label="Kopiuj options = { security = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Terrorbyte workshop | Nie | <span class="dd-code"><code>options = { truckmod = true }</code><button type="button" class="vcopy" data-copy="options = { truckmod = true }" data-done="Skopiowano" aria-label="Kopiuj options = { truckmod = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Storage closed | Nie | <span class="dd-code"><code>options = { storageblocker = true }</code><button type="button" class="vcopy" data-copy="options = { storageblocker = true }" data-done="Skopiowano" aria-label="Kopiuj options = { storageblocker = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Garage closed | Nie | <span class="dd-code"><code>options = { garageblocker = true }</code><button type="button" class="vcopy" data-copy="options = { garageblocker = true }" data-done="Skopiowano" aria-label="Kopiuj options = { garageblocker = true }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Equipment: cocaine | Tak | <span class="dd-code"><code>options = { coke_eqp = false }</code><button type="button" class="vcopy" data-copy="options = { coke_eqp = false }" data-done="Skopiowano" aria-label="Kopiuj options = { coke_eqp = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| coke01 | Tak | <span class="dd-code"><code>options = { coke01 = false }</code><button type="button" class="vcopy" data-copy="options = { coke01 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { coke01 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| coke02 | Tak | <span class="dd-code"><code>options = { coke02 = false }</code><button type="button" class="vcopy" data-copy="options = { coke02 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { coke02 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Equipment: meth | Tak | <span class="dd-code"><code>options = { meth_eqp = false }</code><button type="button" class="vcopy" data-copy="options = { meth_eqp = false }" data-done="Skopiowano" aria-label="Kopiuj options = { meth_eqp = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| meth01 | Tak | <span class="dd-code"><code>options = { meth01 = false }</code><button type="button" class="vcopy" data-copy="options = { meth01 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { meth01 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| meth02 | Tak | <span class="dd-code"><code>options = { meth02 = false }</code><button type="button" class="vcopy" data-copy="options = { meth02 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { meth02 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| meth03 | Tak | <span class="dd-code"><code>options = { meth03 = false }</code><button type="button" class="vcopy" data-copy="options = { meth03 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { meth03 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| meth04 | Tak | <span class="dd-code"><code>options = { meth04 = false }</code><button type="button" class="vcopy" data-copy="options = { meth04 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { meth04 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Equipment: weed | Tak | <span class="dd-code"><code>options = { weed_eqp = false }</code><button type="button" class="vcopy" data-copy="options = { weed_eqp = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed_eqp = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed01 | Tak | <span class="dd-code"><code>options = { weed01 = false }</code><button type="button" class="vcopy" data-copy="options = { weed01 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed01 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed02 | Tak | <span class="dd-code"><code>options = { weed02 = false }</code><button type="button" class="vcopy" data-copy="options = { weed02 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed02 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed03 | Tak | <span class="dd-code"><code>options = { weed03 = false }</code><button type="button" class="vcopy" data-copy="options = { weed03 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed03 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed04 | Tak | <span class="dd-code"><code>options = { weed04 = false }</code><button type="button" class="vcopy" data-copy="options = { weed04 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed04 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed05 | Tak | <span class="dd-code"><code>options = { weed05 = false }</code><button type="button" class="vcopy" data-copy="options = { weed05 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed05 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed06 | Tak | <span class="dd-code"><code>options = { weed06 = false }</code><button type="button" class="vcopy" data-copy="options = { weed06 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed06 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed07 | Tak | <span class="dd-code"><code>options = { weed07 = false }</code><button type="button" class="vcopy" data-copy="options = { weed07 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed07 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed08 | Tak | <span class="dd-code"><code>options = { weed08 = false }</code><button type="button" class="vcopy" data-copy="options = { weed08 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed08 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed09 | Tak | <span class="dd-code"><code>options = { weed09 = false }</code><button type="button" class="vcopy" data-copy="options = { weed09 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed09 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed10 | Tak | <span class="dd-code"><code>options = { weed10 = false }</code><button type="button" class="vcopy" data-copy="options = { weed10 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed10 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed11 | Tak | <span class="dd-code"><code>options = { weed11 = false }</code><button type="button" class="vcopy" data-copy="options = { weed11 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed11 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed12 | Tak | <span class="dd-code"><code>options = { weed12 = false }</code><button type="button" class="vcopy" data-copy="options = { weed12 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed12 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed13 | Tak | <span class="dd-code"><code>options = { weed13 = false }</code><button type="button" class="vcopy" data-copy="options = { weed13 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed13 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed14 | Tak | <span class="dd-code"><code>options = { weed14 = false }</code><button type="button" class="vcopy" data-copy="options = { weed14 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed14 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed15 | Tak | <span class="dd-code"><code>options = { weed15 = false }</code><button type="button" class="vcopy" data-copy="options = { weed15 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed15 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| weed16 | Tak | <span class="dd-code"><code>options = { weed16 = false }</code><button type="button" class="vcopy" data-copy="options = { weed16 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { weed16 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Equipment: forged documents | Tak | <span class="dd-code"><code>options = { forged_eqp = false }</code><button type="button" class="vcopy" data-copy="options = { forged_eqp = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged_eqp = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged01 | Tak | <span class="dd-code"><code>options = { forged01 = false }</code><button type="button" class="vcopy" data-copy="options = { forged01 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged01 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged02 | Tak | <span class="dd-code"><code>options = { forged02 = false }</code><button type="button" class="vcopy" data-copy="options = { forged02 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged02 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged03 | Tak | <span class="dd-code"><code>options = { forged03 = false }</code><button type="button" class="vcopy" data-copy="options = { forged03 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged03 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged04 | Tak | <span class="dd-code"><code>options = { forged04 = false }</code><button type="button" class="vcopy" data-copy="options = { forged04 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged04 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged05 | Tak | <span class="dd-code"><code>options = { forged05 = false }</code><button type="button" class="vcopy" data-copy="options = { forged05 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged05 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged06 | Tak | <span class="dd-code"><code>options = { forged06 = false }</code><button type="button" class="vcopy" data-copy="options = { forged06 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged06 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged07 | Tak | <span class="dd-code"><code>options = { forged07 = false }</code><button type="button" class="vcopy" data-copy="options = { forged07 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged07 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged08 | Tak | <span class="dd-code"><code>options = { forged08 = false }</code><button type="button" class="vcopy" data-copy="options = { forged08 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged08 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged09 | Tak | <span class="dd-code"><code>options = { forged09 = false }</code><button type="button" class="vcopy" data-copy="options = { forged09 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged09 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged10 | Tak | <span class="dd-code"><code>options = { forged10 = false }</code><button type="button" class="vcopy" data-copy="options = { forged10 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged10 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged11 | Tak | <span class="dd-code"><code>options = { forged11 = false }</code><button type="button" class="vcopy" data-copy="options = { forged11 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged11 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| forged12 | Tak | <span class="dd-code"><code>options = { forged12 = false }</code><button type="button" class="vcopy" data-copy="options = { forged12 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { forged12 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Equipment: counterfeit cash | Tak | <span class="dd-code"><code>options = { cash_eqp = false }</code><button type="button" class="vcopy" data-copy="options = { cash_eqp = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash_eqp = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| cash01 | Tak | <span class="dd-code"><code>options = { cash01 = false }</code><button type="button" class="vcopy" data-copy="options = { cash01 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash01 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| cash02 | Tak | <span class="dd-code"><code>options = { cash02 = false }</code><button type="button" class="vcopy" data-copy="options = { cash02 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash02 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| cash03 | Tak | <span class="dd-code"><code>options = { cash03 = false }</code><button type="button" class="vcopy" data-copy="options = { cash03 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash03 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| cash04 | Tak | <span class="dd-code"><code>options = { cash04 = false }</code><button type="button" class="vcopy" data-copy="options = { cash04 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash04 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| cash05 | Tak | <span class="dd-code"><code>options = { cash05 = false }</code><button type="button" class="vcopy" data-copy="options = { cash05 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash05 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| cash06 | Tak | <span class="dd-code"><code>options = { cash06 = false }</code><button type="button" class="vcopy" data-copy="options = { cash06 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash06 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| cash07 | Tak | <span class="dd-code"><code>options = { cash07 = false }</code><button type="button" class="vcopy" data-copy="options = { cash07 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash07 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| cash08 | Tak | <span class="dd-code"><code>options = { cash08 = false }</code><button type="button" class="vcopy" data-copy="options = { cash08 = false }" data-done="Skopiowano" aria-label="Kopiuj options = { cash08 = false }" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['afterhours.warehouse.main'] = {
    variants = {
        level = 'level1', -- Floor shown: Level 1 / Level 2 / Level 3 / Level 4 / Level 5
        equipment = 'upgrade', -- Equipment: Upgraded / Basic
    },
    options = {
        clutter = true, -- Clutter
        security = true, -- Security
        truckmod = false, -- Terrorbyte workshop
        storageblocker = false, -- Storage closed
        garageblocker = false, -- Garage closed
        coke_eqp = true, -- Equipment: cocaine
        coke01 = true, -- coke01
        coke02 = true, -- coke02
        meth_eqp = true, -- Equipment: meth
        meth01 = true, -- meth01
        meth02 = true, -- meth02
        meth03 = true, -- meth03
        meth04 = true, -- meth04
        weed_eqp = true, -- Equipment: weed
        weed01 = true, -- weed01
        weed02 = true, -- weed02
        weed03 = true, -- weed03
        weed04 = true, -- weed04
        weed05 = true, -- weed05
        weed06 = true, -- weed06
        weed07 = true, -- weed07
        weed08 = true, -- weed08
        weed09 = true, -- weed09
        weed10 = true, -- weed10
        weed11 = true, -- weed11
        weed12 = true, -- weed12
        weed13 = true, -- weed13
        weed14 = true, -- weed14
        weed15 = true, -- weed15
        weed16 = true, -- weed16
        forged_eqp = true, -- Equipment: forged documents
        forged01 = true, -- forged01
        forged02 = true, -- forged02
        forged03 = true, -- forged03
        forged04 = true, -- forged04
        forged05 = true, -- forged05
        forged06 = true, -- forged06
        forged07 = true, -- forged07
        forged08 = true, -- forged08
        forged09 = true, -- forged09
        forged10 = true, -- forged10
        forged11 = true, -- forged11
        forged12 = true, -- forged12
        cash_eqp = true, -- Equipment: counterfeit cash
        cash01 = true, -- cash01
        cash02 = true, -- cash02
        cash03 = true, -- cash03
        cash04 = true, -- cash04
        cash05 = true, -- cash05
        cash06 = true, -- cash06
        cash07 = true, -- cash07
        cash08 = true, -- cash08
    },
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
exports['disdev-ipl']:SetEnabled('afterhours.warehouse.main', false)

-- klient: umieść własne obiekty, gdy wnętrze jest gotowe
exports['disdev-ipl']:OnReady('afterhours.warehouse.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt><dd><code>online</code></dd></div><div><dt>Paczka DLC</dt><dd><code>mpbattle</code> <span class="muted">After Hours</span></dd></div><div><dt>Minimalny build</dt><dd><code>1604</code></dd></div><div><dt>Ładowane domyślnie</dt><dd>Tak</dd></div><div><dt>Można wyłączyć</dt><dd>Tak</dd></div><div><dt>Archetyp</dt><dd><code>ba_dlc_int_02_ba</code></dd></div><div><dt>Promień</dt><dd><code>80</code></dd></div><div><dt>Sprawdzone w grze</dt><dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">brak w bob74_ipl</span></dd></div></dl>

**IPL-e**

- Zawsze ładowane: <code>ba_int_placement_ba_interior_1_dlc_int_02_ba_milo_</code>

**Warianty**

| Grupa | Wartości | Entity sety |
|---|---|---|
| <code>level</code> | <code>level1</code> <span class="dd-tag">domyślny</span> | <code>Int02_ba_floor01</code> <code>Int02_ba_DeskPC</code> <code>Int02_ba_sec_desks_L1</code> |
|  | <code>level2</code> | <code>Int02_ba_floor02</code> <code>Int02_ba_sec_desks_L2345</code> |
|  | <code>level3</code> | <code>Int02_ba_floor03</code> <code>Int02_ba_sec_desks_L2345</code> |
|  | <code>level4</code> | <code>Int02_ba_floor04</code> <code>Int02_ba_sec_desks_L2345</code> |
|  | <code>level5</code> | <code>Int02_ba_floor05</code> <code>Int02_ba_sec_desks_L2345</code> |
| <code>equipment</code> | <code>upgrade</code> <span class="dd-tag">domyślny</span> | <code>Int02_ba_equipment_upgrade</code> |
|  | <code>basic</code> | <code>Int02_ba_FanBlocker01</code> |

<details markdown="1">
<summary>Opcje (52)</summary>

| Opcja | Ładowane domyślnie | Entity sety |
|---|---|---|
| <code>clutter</code> | Tak | <code>Int02_ba_clutterstuff</code> |
| <code>security</code> | Tak | <code>Int02_ba_sec_upgrade_desk</code> <code>Int02_ba_sec_upgrade_strg</code> <code>Int02_ba_sec_upgrade_grg</code> |
| <code>truckmod</code> | Nie | <code>Int02_ba_truckmod</code> |
| <code>storageblocker</code> | Nie | <code>Int02_ba_storage_blocker</code> |
| <code>garageblocker</code> | Nie | <code>Int02_ba_garage_blocker</code> |
| <code>coke_eqp</code> | Tak | <code>Int02_ba_coke_EQP</code> |
| <code>coke01</code> | Tak | <code>Int02_ba_coke01</code> |
| <code>coke02</code> | Tak | <code>Int02_ba_coke02</code> |
| <code>meth_eqp</code> | Tak | <code>Int02_ba_meth_EQP</code> |
| <code>meth01</code> | Tak | <code>Int02_ba_meth01</code> |
| <code>meth02</code> | Tak | <code>Int02_ba_meth02</code> |
| <code>meth03</code> | Tak | <code>Int02_ba_meth03</code> |
| <code>meth04</code> | Tak | <code>Int02_ba_meth04</code> |
| <code>weed_eqp</code> | Tak | <code>Int02_ba_Weed_EQP</code> |
| <code>weed01</code> | Tak | <code>Int02_ba_Weed01</code> |
| <code>weed02</code> | Tak | <code>Int02_ba_Weed02</code> |
| <code>weed03</code> | Tak | <code>Int02_ba_Weed03</code> |
| <code>weed04</code> | Tak | <code>Int02_ba_Weed04</code> |
| <code>weed05</code> | Tak | <code>Int02_ba_Weed05</code> |
| <code>weed06</code> | Tak | <code>Int02_ba_Weed06</code> |
| <code>weed07</code> | Tak | <code>Int02_ba_Weed07</code> |
| <code>weed08</code> | Tak | <code>Int02_ba_Weed08</code> |
| <code>weed09</code> | Tak | <code>Int02_ba_Weed09</code> |
| <code>weed10</code> | Tak | <code>Int02_ba_Weed10</code> |
| <code>weed11</code> | Tak | <code>Int02_ba_Weed11</code> |
| <code>weed12</code> | Tak | <code>Int02_ba_Weed12</code> |
| <code>weed13</code> | Tak | <code>Int02_ba_Weed13</code> |
| <code>weed14</code> | Tak | <code>Int02_ba_Weed14</code> |
| <code>weed15</code> | Tak | <code>Int02_ba_Weed15</code> |
| <code>weed16</code> | Tak | <code>Int02_ba_Weed16</code> |
| <code>forged_eqp</code> | Tak | <code>Int02_ba_Forged_EQP</code> |
| <code>forged01</code> | Tak | <code>Int02_ba_Forged01</code> |
| <code>forged02</code> | Tak | <code>Int02_ba_Forged02</code> |
| <code>forged03</code> | Tak | <code>Int02_ba_Forged03</code> |
| <code>forged04</code> | Tak | <code>Int02_ba_Forged04</code> |
| <code>forged05</code> | Tak | <code>Int02_ba_Forged05</code> |
| <code>forged06</code> | Tak | <code>Int02_ba_Forged06</code> |
| <code>forged07</code> | Tak | <code>Int02_ba_Forged07</code> |
| <code>forged08</code> | Tak | <code>Int02_ba_Forged08</code> |
| <code>forged09</code> | Tak | <code>Int02_ba_Forged09</code> |
| <code>forged10</code> | Tak | <code>Int02_ba_Forged10</code> |
| <code>forged11</code> | Tak | <code>Int02_ba_Forged11</code> |
| <code>forged12</code> | Tak | <code>Int02_ba_Forged12</code> |
| <code>cash_eqp</code> | Tak | <code>Int02_ba_Cash_EQP</code> |
| <code>cash01</code> | Tak | <code>Int02_ba_Cash01</code> |
| <code>cash02</code> | Tak | <code>Int02_ba_Cash02</code> |
| <code>cash03</code> | Tak | <code>Int02_ba_Cash03</code> |
| <code>cash04</code> | Tak | <code>Int02_ba_Cash04</code> |
| <code>cash05</code> | Tak | <code>Int02_ba_Cash05</code> |
| <code>cash06</code> | Tak | <code>Int02_ba_Cash06</code> |
| <code>cash07</code> | Tak | <code>Int02_ba_Cash07</code> |
| <code>cash08</code> | Tak | <code>Int02_ba_Cash08</code> |

</details>

- Uwagi: Not in bob74. S5 (am_mp_business_hub): one interior shows the five storage floors under the club; Int02_ba_floor01..05 = the floor being viewed, the PC desk and the level 1 desks on floor 1, the level 2-5 desks on the others. Equipment upgrade or the fan blocker, clutter always on. Security upgrade: the game uses sec_upgrade_desk02 instead of sec_upgrade_desk on floors 2 to 5 (not mirrored here). Storage and garage blockers close the areas not bought; truckmod = the Terrorbyte workshop (floor 5). Goods: equipment of each business and stock slots filled one by one (numbered options).
- Źródła: <code>S2</code> <code>S9</code> <code>S5:am_mp_business_hub</code> <code>S5:am_mp_nightclub</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Nightclub%20warehouse" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
