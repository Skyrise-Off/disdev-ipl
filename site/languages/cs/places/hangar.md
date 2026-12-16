---
title: "Hangar"
parent: "Hangars"
grand_parent: "Místa"
nav_exclude: true
nav_url: "/cs/interiors/smuggler.html"
permalink: "/cs/places/hangar.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Hangar

<div class="dd-place-head"><p class="dd-place-sentence">Součást „Smuggler’s Run“ (Hangars).</p></div>

<p class="dd-warn-small">Ve hře zatím netestováno. Data pocházejí ze souborů hry a z bob74_ipl: nejprve to vyzkoušejte na testovacím serveru.</p>

## Kde to je {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Souřadnice</dt><dd><span class="dd-code"><code>vector3(-1267.0, -3013.135, -49.5)</code><button type="button" class="vcopy" data-copy="vector3(-1267.0, -3013.135, -49.5)" data-done="Zkopírováno" aria-label="Kopírovat vector3(-1267.0, -3013.135, -49.5)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Bod vstupu</dt><dd><span class="dd-code"><code>vector4(-1253.66, -2998.8, -48.49, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1253.66, -2998.8, -48.49, 0.0)" data-done="Zkopírováno" aria-label="Kopírovat vector4(-1253.66, -2998.8, -48.49, 0.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidátní bod ze souborů hry, zatím nezměřený ve hře</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>smuggler.hangar.main</code><button type="button" class="vcopy" data-copy="smuggler.hangar.main" data-done="Zkopírováno" aria-label="Kopírovat smuggler.hangar.main" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co můžete změnit {#change}

### Zapnout nebo vypnout

Načteno ve výchozím stavu: Ano.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" data-done="Zkopírováno" aria-label="Kopírovat exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Každý řádek níže je jedna volba. Vložte ji mezi složené závorky `Config.Interiors['id'] = { }` v `config.lua`; úplný příklad je spojuje.

### Odstín

hodnota 0 až 9, výchozí 1

<span class="dd-code"><code>tint = 1</code><button type="button" class="vcopy" data-copy="tint = 1" data-done="Zkopírováno" aria-label="Kopírovat tint = 1" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Skupiny odstínů

| Skupina | Hodnoty | Řádek ke zkopírování |
|---|---|---|
| Decal | hodnota 0 až 9, výchozí 1 | <span class="dd-code"><code>tints = { decal = 1 }</code><button type="button" class="vcopy" data-copy="tints = { decal = 1 }" data-done="Zkopírováno" aria-label="Kopírovat tints = { decal = 1 }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crane | hodnota 0 až 9, výchozí 1 | <span class="dd-code"><code>tints = { crane = 1 }</code><button type="button" class="vcopy" data-copy="tints = { crane = 1 }" data-done="Zkopírováno" aria-label="Kopírovat tints = { crane = 1 }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Workshop area | hodnota 0 až 9, výchozí 1 | <span class="dd-code"><code>tints = { modarea = 1 }</code><button type="button" class="vcopy" data-copy="tints = { modarea = 1 }" data-done="Zkopírováno" aria-label="Kopírovat tints = { modarea = 1 }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bedroom | hodnota 0 až 9, výchozí 1 | <span class="dd-code"><code>tints = { bedroom = 1 }</code><button type="button" class="vcopy" data-copy="tints = { bedroom = 1 }" data-done="Zkopírováno" aria-label="Kopírovat tints = { bedroom = 1 }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light fittings | hodnota 0 až 2, výchozí 2 | <span class="dd-code"><code>tints = { fakelights = 2 }</code><button type="button" class="vcopy" data-copy="tints = { fakelights = 2 }" data-done="Zkopírováno" aria-label="Kopírovat tints = { fakelights = 2 }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

### Varianty

**Floor**

<div class="dd-values"><span class="dd-value is-default">Plain <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { floor = 'plain' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { floor = 'plain' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Raw<button type="button" class="vcopy" data-copy="variants = { floor = 'raw' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { floor = 'raw' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Decal**

<div class="dd-values"><span class="dd-value is-default">Decal 1 <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { decal = 'decal1' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal1' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 2<button type="button" class="vcopy" data-copy="variants = { decal = 'decal2' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal2' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 3<button type="button" class="vcopy" data-copy="variants = { decal = 'decal3' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal3' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 4<button type="button" class="vcopy" data-copy="variants = { decal = 'decal4' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal4' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 5<button type="button" class="vcopy" data-copy="variants = { decal = 'decal5' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal5' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 6<button type="button" class="vcopy" data-copy="variants = { decal = 'decal6' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal6' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 7<button type="button" class="vcopy" data-copy="variants = { decal = 'decal7' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal7' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 8<button type="button" class="vcopy" data-copy="variants = { decal = 'decal8' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal8' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Decal 9<button type="button" class="vcopy" data-copy="variants = { decal = 'decal9' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { decal = 'decal9' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Office**

<div class="dd-values"><span class="dd-value is-default">Basic <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { office = 'basic' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { office = 'basic' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Modern<button type="button" class="vcopy" data-copy="variants = { office = 'modern' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { office = 'modern' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditional<button type="button" class="vcopy" data-copy="variants = { office = 'traditional' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { office = 'traditional' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bedroom**

<div class="dd-values"><span class="dd-value is-default">Modern <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { bedroom = 'modern' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { bedroom = 'modern' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditional<button type="button" class="vcopy" data-copy="variants = { bedroom = 'traditional' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { bedroom = 'traditional' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Blinds**

<div class="dd-values"><span class="dd-value is-default">Open <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { blinds = 'open' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { blinds = 'open' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Closed<button type="button" class="vcopy" data-copy="variants = { blinds = 'closed' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { blinds = 'closed' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Ceiling lights**

<div class="dd-values"><span class="dd-value is-default">Yellow <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { ceilinglights = 'yellow' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { ceilinglights = 'yellow' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B<button type="button" class="vcopy" data-copy="variants = { ceilinglights = 'b' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { ceilinglights = 'b' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">C<button type="button" class="vcopy" data-copy="variants = { ceilinglights = 'c' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { ceilinglights = 'c' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Wall lights**

<div class="dd-values"><span class="dd-value is-default">Neutral <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { walllights = 'neutral' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'neutral' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 1<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint01' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint01' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 2<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint02' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint02' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 3<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint03' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint03' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 4<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint04' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint04' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 5<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint05' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint05' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 6<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint06' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint06' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 7<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint07' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint07' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 8<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint08' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint08' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Tint 9<button type="button" class="vcopy" data-copy="variants = { walllights = 'tint09' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { walllights = 'tint09' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Volby

| Volba | Načteno ve výchozím stavu | Řádek ke zkopírování |
|---|---|---|
| Shell | Ano | <span class="dd-code"><code>options = { shell = false }</code><button type="button" class="vcopy" data-copy="options = { shell = false }" data-done="Zkopírováno" aria-label="Kopírovat options = { shell = false }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crane | Ano | <span class="dd-code"><code>options = { crane = false }</code><button type="button" class="vcopy" data-copy="options = { crane = false }" data-done="Zkopírováno" aria-label="Kopírovat options = { crane = false }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Workshop area | Ano | <span class="dd-code"><code>options = { modarea = false }</code><button type="button" class="vcopy" data-copy="options = { modarea = false }" data-done="Zkopírováno" aria-label="Kopírovat options = { modarea = false }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Bedroom tint | Ano | <span class="dd-code"><code>options = { bedroomtint = false }</code><button type="button" class="vcopy" data-copy="options = { bedroomtint = false }" data-done="Zkopírováno" aria-label="Kopírovat options = { bedroomtint = false }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light fittings | Ano | <span class="dd-code"><code>options = { fakelights = false }</code><button type="button" class="vcopy" data-copy="options = { fakelights = false }" data-done="Zkopírováno" aria-label="Kopírovat options = { fakelights = false }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter | Ne | <span class="dd-code"><code>options = { clutter = true }</code><button type="button" class="vcopy" data-copy="options = { clutter = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { clutter = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Úplný příklad {#example}

```lua
-- config.lua: vaše volby, použité při každém startu
Config.Interiors['smuggler.hangar.main'] = {
    tint = 1, -- Odstín: 0-9
    tints = {
        decal = 1, -- Decal: 0-9
        crane = 1, -- Crane: 0-9
        modarea = 1, -- Workshop area: 0-9
        bedroom = 1, -- Bedroom: 0-9
        fakelights = 2, -- Light fittings: 0-2
    },
    variants = {
        floor = 'plain', -- Floor: Plain / Raw
        decal = 'decal1', -- Decal: 9 hodnoty
        office = 'basic', -- Office: Basic / Modern / Traditional
        bedroom = 'modern', -- Bedroom: Modern / Traditional
        blinds = 'open', -- Blinds: Open / Closed
        ceilinglights = 'yellow', -- Ceiling lights: Yellow / B / C
        walllights = 'neutral', -- Wall lights: 10 hodnoty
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

-- server: stejné volby pro každého hráče, uchované po restartu
exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)

-- klient: umísti vlastní objekty, až bude interiér připraven
exports['disdev-ipl']:OnReady('smuggler.hangar.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technické podrobnosti</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Skupina</dt><dd><code>online</code></dd></div><div><dt>Balíček DLC</dt><dd><code>mpsmuggler</code> <span class="muted">Smuggler’s Run</span></dd></div><div><dt>Minimální build</dt><dd><code>1604</code></dd></div><div><dt>Načteno ve výchozím stavu</dt><dd>Ano</dd></div><div><dt>Lze vypnout</dt><dd>Ano</dd></div><div><dt>Archetyp</dt><dd><code>sm_smugdlc_int_01</code></dd></div><div><dt>Poloměr</dt><dd><code>120</code></dd></div><div><dt>Ověřeno ve hře</dt><dd><span class="muted">Ještě netestováno ve hře</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetSmugglerHangarObject</code></dd></div></dl>

**IPL**

- Vždy načteno: <code>sm_smugdlc_interior_placement_interior_0_smugdlc_int_01_milo_</code>

**Odstín**: <code>set_tint_shell</code> (hodnota 0 až 9, výchozí 1)

**Skupiny odstínů**

| Skupina | Entity sety |
|---|---|
| <code>decal</code> | <code>set_floor_decal_1</code> <code>set_floor_decal_2</code> <code>set_floor_decal_3</code> <code>set_floor_decal_4</code> <code>set_floor_decal_5</code> <code>set_floor_decal_6</code> <code>set_floor_decal_7</code> <code>set_floor_decal_8</code> <code>set_floor_decal_9</code> (hodnota 0 až 9, výchozí 1) |
| <code>crane</code> | <code>set_crane_tint</code> (hodnota 0 až 9, výchozí 1) |
| <code>modarea</code> | <code>set_modarea</code> (hodnota 0 až 9, výchozí 1) |
| <code>bedroom</code> | <code>set_bedroom_tint</code> (hodnota 0 až 9, výchozí 1) |
| <code>fakelights</code> | <code>set_lighting_tint_props</code> (hodnota 0 až 2, výchozí 2) |

<details markdown="1">
<summary>Varianty (31)</summary>

| Skupina | Hodnoty | Entity sety |
|---|---|---|
| <code>floor</code> | <code>plain</code> <span class="dd-tag">výchozí</span> | <code>set_floor_1</code> |
|  | <code>raw</code> | <code>set_floor_2</code> |
| <code>decal</code> | <code>decal1</code> <span class="dd-tag">výchozí</span> | <code>set_floor_decal_1</code> |
|  | <code>decal2</code> | <code>set_floor_decal_2</code> |
|  | <code>decal3</code> | <code>set_floor_decal_3</code> |
|  | <code>decal4</code> | <code>set_floor_decal_4</code> |
|  | <code>decal5</code> | <code>set_floor_decal_5</code> |
|  | <code>decal6</code> | <code>set_floor_decal_6</code> |
|  | <code>decal7</code> | <code>set_floor_decal_7</code> |
|  | <code>decal8</code> | <code>set_floor_decal_8</code> |
|  | <code>decal9</code> | <code>set_floor_decal_9</code> |
| <code>office</code> | <code>basic</code> <span class="dd-tag">výchozí</span> | <code>set_office_basic</code> |
|  | <code>modern</code> | <code>set_office_modern</code> |
|  | <code>traditional</code> | <code>set_office_traditional</code> |
| <code>bedroom</code> | <code>modern</code> <span class="dd-tag">výchozí</span> | <code>set_bedroom_modern</code> |
|  | <code>traditional</code> | <code>set_bedroom_traditional</code> |
| <code>blinds</code> | <code>open</code> <span class="dd-tag">výchozí</span> | <code>set_bedroom_blinds_open</code> |
|  | <code>closed</code> | <code>set_bedroom_blinds_closed</code> |
| <code>ceilinglights</code> | <code>yellow</code> <span class="dd-tag">výchozí</span> | <code>set_lighting_hangar_a</code> |
|  | <code>b</code> | <code>set_lighting_hangar_b</code> |
|  | <code>c</code> | <code>set_lighting_hangar_c</code> |
| <code>walllights</code> | <code>neutral</code> <span class="dd-tag">výchozí</span> | <code>set_lighting_wall_neutral</code> |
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

**Volby**

| Volba | Načteno ve výchozím stavu | Entity sety |
|---|---|---|
| <code>shell</code> | Ano | <code>set_tint_shell</code> |
| <code>crane</code> | Ano | <code>set_crane_tint</code> |
| <code>modarea</code> | Ano | <code>set_modarea</code> |
| <code>bedroomtint</code> | Ano | <code>set_bedroom_tint</code> |
| <code>fakelights</code> | Ano | <code>set_lighting_tint_props</code> |
| <code>clutter</code> | Ne | <code>set_bedroom_clutter</code> |

- Poznámky: Shell tint default not recorded from bob74 (1 used). Which floor set is 'plain' to check in game.
- Zdroje: <code>S2</code> <code>S6:bob74_ipl/dlc_smuggler/hangar</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20hangar" target="_blank" rel="noopener">Obrázky na GTA Wiki</a>

</details>
