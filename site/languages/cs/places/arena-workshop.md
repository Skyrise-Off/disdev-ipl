---
title: "Arena Workshop"
parent: "Arena War"
grand_parent: "Místa"
nav_exclude: true
nav_url: "/cs/interiors/arena.html"
permalink: "/cs/places/arena-workshop.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Arena Workshop

<div class="dd-place-head"><p class="dd-place-sentence">Součást „Arena War“ (Arena War).</p></div>

<p class="dd-warn-small">Ve hře zatím netestováno. Data pocházejí ze souborů hry a z bob74_ipl: nejprve to vyzkoušejte na testovacím serveru.</p>

## Kde to je {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Souřadnice</dt><dd><span class="dd-code"><code>vector3(205.0, 5180.0, -90.0)</code><button type="button" class="vcopy" data-copy="vector3(205.0, 5180.0, -90.0)" data-done="Zkopírováno" aria-label="Kopírovat vector3(205.0, 5180.0, -90.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Bod vstupu</dt><dd><span class="dd-code"><code>vector4(205.0, 5180.0, -90.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(205.0, 5180.0, -90.0, 0.0)" data-done="Zkopírováno" aria-label="Kopírovat vector4(205.0, 5180.0, -90.0, 0.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">zatím nezaznamenáno: tento vector4 používá heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>arena.workshop.main</code><button type="button" class="vcopy" data-copy="arena.workshop.main" data-done="Zkopírováno" aria-label="Kopírovat arena.workshop.main" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co můžete změnit {#change}

### Zapnout nebo vypnout

Načteno ve výchozím stavu: Ano.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)" data-done="Zkopírováno" aria-label="Kopírovat exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Každý řádek níže je jedna volba. Vložte ji mezi složené závorky `Config.Interiors['id'] = { }` v `config.lua`; úplný příklad je spojuje.

### Styl

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="style = 'style01'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style01'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="style = 'style02'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style02'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="style = 'style03'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style03'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="style = 'style04'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style04'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="style = 'style05'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style05'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="style = 'style06'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style06'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="style = 'style07'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style07'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="style = 'style08'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style08'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 9<button type="button" class="vcopy" data-copy="style = 'style09'" data-done="Zkopírováno" aria-label="Kopírovat style = 'style09'" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Odstín

hodnota 1 až 9, výchozí 1

<span class="dd-code"><code>tint = 1</code><button type="button" class="vcopy" data-copy="tint = 1" data-done="Zkopírováno" aria-label="Kopírovat tint = 1" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Varianty

**Workshop**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { booth = 'standard' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { booth = 'standard' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Benny’s<button type="button" class="vcopy" data-copy="variants = { booth = 'benny' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { booth = 'benny' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Weapons<button type="button" class="vcopy" data-copy="variants = { booth = 'weapons' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { booth = 'weapons' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Benny’s and weapons<button type="button" class="vcopy" data-copy="variants = { booth = 'combo' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { booth = 'combo' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Crowd**

<div class="dd-values"><span class="dd-value">Yes<button type="button" class="vcopy" data-copy="variants = { crowd = 'on' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { crowd = 'on' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">No <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { crowd = 'off' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { crowd = 'off' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Office**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">výchozí</span><button type="button" class="vcopy" data-copy="variants = { office = 'standard' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { office = 'standard' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Industrial<button type="button" class="vcopy" data-copy="variants = { office = 'industrial' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { office = 'industrial' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">High-tech<button type="button" class="vcopy" data-copy="variants = { office = 'hitech' }" data-done="Zkopírováno" aria-label="Kopírovat variants = { office = 'hitech' }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Volby

<details markdown="1">
<summary>Volby (32)</summary>

| Volba | Načteno ve výchozím stavu | Řádek ke zkopírování |
|---|---|---|
| Bedroom closed | Ano | <span class="dd-code"><code>options = { bedroomblocker = false }</code><button type="button" class="vcopy" data-copy="options = { bedroomblocker = false }" data-done="Zkopírováno" aria-label="Kopírovat options = { bedroomblocker = false }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 1 | Ne | <span class="dd-code"><code>options = { construction_01 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_01 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { construction_01 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 2 | Ne | <span class="dd-code"><code>options = { construction_02 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_02 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { construction_02 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 3 | Ne | <span class="dd-code"><code>options = { construction_03 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_03 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { construction_03 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| RC Bandito station | Ne | <span class="dd-code"><code>options = { bandito_rc = true }</code><button type="button" class="vcopy" data-copy="options = { bandito_rc = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { bandito_rc = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Christmas | Ne | <span class="dd-code"><code>options = { xmas = true }</code><button type="button" class="vcopy" data-copy="options = { xmas = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { xmas = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket01 | Ne | <span class="dd-code"><code>options = { trinket01 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket01 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trinket01 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket02 | Ne | <span class="dd-code"><code>options = { trinket02 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket02 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trinket02 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket03 | Ne | <span class="dd-code"><code>options = { trinket03 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket03 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trinket03 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket04 | Ne | <span class="dd-code"><code>options = { trinket04 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket04 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trinket04 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket06 | Ne | <span class="dd-code"><code>options = { trinket06 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket06 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trinket06 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket07 | Ne | <span class="dd-code"><code>options = { trinket07 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket07 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trinket07 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy01 | Ne | <span class="dd-code"><code>options = { trophy01 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy01 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy01 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy02 | Ne | <span class="dd-code"><code>options = { trophy02 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy02 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy02 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy03 | Ne | <span class="dd-code"><code>options = { trophy03 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy03 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy03 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy04 | Ne | <span class="dd-code"><code>options = { trophy04 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy04 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy04 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy05 | Ne | <span class="dd-code"><code>options = { trophy05 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy05 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy05 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy06 | Ne | <span class="dd-code"><code>options = { trophy06 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy06 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy06 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy07 | Ne | <span class="dd-code"><code>options = { trophy07 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy07 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy07 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy08 | Ne | <span class="dd-code"><code>options = { trophy08 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy08 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy08 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy09 | Ne | <span class="dd-code"><code>options = { trophy09 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy09 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy09 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy10 | Ne | <span class="dd-code"><code>options = { trophy10 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy10 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy10 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy11 | Ne | <span class="dd-code"><code>options = { trophy11 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy11 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy11 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy12 | Ne | <span class="dd-code"><code>options = { trophy12 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy12 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy12 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy13 | Ne | <span class="dd-code"><code>options = { trophy13 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy13 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy13 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy14 | Ne | <span class="dd-code"><code>options = { trophy14 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy14 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy14 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy15 | Ne | <span class="dd-code"><code>options = { trophy15 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy15 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy15 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy16 | Ne | <span class="dd-code"><code>options = { trophy16 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy16 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy16 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy17 | Ne | <span class="dd-code"><code>options = { trophy17 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy17 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy17 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy18 | Ne | <span class="dd-code"><code>options = { trophy18 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy18 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy18 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy19 | Ne | <span class="dd-code"><code>options = { trophy19 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy19 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy19 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy20 | Ne | <span class="dd-code"><code>options = { trophy20 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy20 = true }" data-done="Zkopírováno" aria-label="Kopírovat options = { trophy20 = true }" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Úplný příklad {#example}

```lua
-- config.lua: vaše volby, použité při každém startu
Config.Interiors['arena.workshop.main'] = {
    style = 'style01', -- Styl: Style 1 / Style 2 / Style 3 / Style 4 / Style 5 / Style 6 / Style 7 / Style 8 / Style 9
    tint = 1, -- Odstín: 1-9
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

-- server: stejné volby pro každého hráče, uchované po restartu
exports['disdev-ipl']:SetStyle('arena.workshop.main', { style = 'style01' })

-- klient: umísti vlastní objekty, až bude interiér připraven
exports['disdev-ipl']:OnReady('arena.workshop.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technické podrobnosti</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Skupina</dt><dd><code>online</code></dd></div><div><dt>Balíček DLC</dt><dd><code>mpchristmas2018</code> <span class="muted">Arena War</span></dd></div><div><dt>Minimální build</dt><dd><code>1604</code></dd></div><div><dt>Načteno ve výchozím stavu</dt><dd>Ano</dd></div><div><dt>Lze vypnout</dt><dd>Ano</dd></div><div><dt>Archetyp</dt><dd><code>xs_x18_int_mod</code></dd></div><div><dt>Poloměr</dt><dd><code>120</code></dd></div><div><dt>Ověřeno ve hře</dt><dd><span class="muted">Ještě netestováno ve hře</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">není v bob74_ipl</span></dd></div></dl>

**IPL**

- Vždy načteno: <code>xs_arena_interior_mod</code>

**Styly**

| Styl | Entity sety |
|---|---|
| <code>style01</code> <span class="dd-tag">výchozí</span> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_01</code> |
| <code>style02</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_02</code> |
| <code>style03</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_03</code> |
| <code>style04</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_04</code> |
| <code>style05</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_05</code> |
| <code>style06</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_06</code> |
| <code>style07</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_07</code> |
| <code>style08</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_08</code> |
| <code>style09</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_09</code> |

**Odstín**: <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Int_MOD_BOOTH_DEF</code> <code>Set_Int_MOD_BOOTH_BEN</code> <code>Set_Int_MOD_BOOTH_WP</code> <code>Set_Int_MOD_BOOTH_COMBO</code> <code>SET_OFFICE_STANDARD</code> <code>SET_OFFICE_INDUSTRIAL</code> <code>SET_OFFICE_HITECH</code> <code>Set_Mod1_Style_01</code> <code>Set_Mod1_Style_02</code> <code>Set_Mod1_Style_03</code> <code>Set_Mod1_Style_04</code> <code>Set_Mod1_Style_05</code> <code>Set_Mod1_Style_06</code> <code>Set_Mod1_Style_07</code> <code>Set_Mod1_Style_08</code> <code>Set_Mod1_Style_09</code> (hodnota 1 až 9, výchozí 1)

**Varianty**

| Skupina | Hodnoty | Entity sety |
|---|---|---|
| <code>booth</code> | <code>standard</code> <span class="dd-tag">výchozí</span> | <code>Set_Int_MOD_BOOTH_DEF</code> |
|  | <code>benny</code> | <code>Set_Int_MOD_BOOTH_BEN</code> |
|  | <code>weapons</code> | <code>Set_Int_MOD_BOOTH_WP</code> |
|  | <code>combo</code> | <code>Set_Int_MOD_BOOTH_COMBO</code> |
| <code>crowd</code> | <code>on</code> | <code>set_arena_peds</code> |
|  | <code>off</code> <span class="dd-tag">výchozí</span> | <code>set_arena_no peds</code> |
| <code>office</code> | <code>standard</code> <span class="dd-tag">výchozí</span> | <code>SET_OFFICE_STANDARD</code> |
|  | <code>industrial</code> | <code>SET_OFFICE_INDUSTRIAL</code> |
|  | <code>hitech</code> | <code>SET_OFFICE_HITECH</code> |

<details markdown="1">
<summary>Volby (32)</summary>

| Volba | Načteno ve výchozím stavu | Entity sety |
|---|---|---|
| <code>bedroomblocker</code> | Ano | <code>Set_Int_MOD_BEDROOM_BLOCKER</code> |
| <code>construction_01</code> | Ne | <code>Set_Int_MOD_CONSTRUCTION_01</code> |
| <code>construction_02</code> | Ne | <code>Set_Int_MOD_CONSTRUCTION_02</code> |
| <code>construction_03</code> | Ne | <code>Set_Int_MOD_CONSTRUCTION_03</code> |
| <code>bandito_rc</code> | Ne | <code>SET_BANDITO_RC</code> |
| <code>xmas</code> | Ne | <code>SET_XMAS_DECORATIONS</code> |
| <code>trinket01</code> | Ne | <code>SET_OFFICE_TRINKET_01</code> |
| <code>trinket02</code> | Ne | <code>SET_OFFICE_TRINKET_02</code> |
| <code>trinket03</code> | Ne | <code>SET_OFFICE_TRINKET_03</code> |
| <code>trinket04</code> | Ne | <code>SET_OFFICE_TRINKET_04</code> |
| <code>trinket06</code> | Ne | <code>SET_OFFICE_TRINKET_06</code> |
| <code>trinket07</code> | Ne | <code>SET_OFFICE_TRINKET_07</code> |
| <code>trophy01</code> | Ne | <code>Set_Int_MOD_TROPHY_CAREER</code> |
| <code>trophy02</code> | Ne | <code>Set_Int_MOD_TROPHY_SCORE</code> |
| <code>trophy03</code> | Ne | <code>Set_Int_MOD_TROPHY_WAGEWORKER</code> |
| <code>trophy04</code> | Ne | <code>Set_Int_MOD_TROPHY_TIME_SERVED</code> |
| <code>trophy05</code> | Ne | <code>Set_Int_MOD_TROPHY_GOT_ONE</code> |
| <code>trophy06</code> | Ne | <code>Set_Int_MOD_TROPHY_OUTTA_HERE</code> |
| <code>trophy07</code> | Ne | <code>Set_Int_MOD_TROPHY_SHUNT</code> |
| <code>trophy08</code> | Ne | <code>Set_Int_MOD_TROPHY_BOBBY</code> |
| <code>trophy09</code> | Ne | <code>Set_Int_MOD_TROPHY_KILLED</code> |
| <code>trophy10</code> | Ne | <code>Set_Int_MOD_TROPHY_CROWD</code> |
| <code>trophy11</code> | Ne | <code>Set_Int_MOD_TROPHY_DUCK</code> |
| <code>trophy12</code> | Ne | <code>Set_Int_MOD_TROPHY_BANDITO</code> |
| <code>trophy13</code> | Ne | <code>Set_Int_MOD_TROPHY_SPINNER</code> |
| <code>trophy14</code> | Ne | <code>Set_Int_MOD_TROPHY_LENS</code> |
| <code>trophy15</code> | Ne | <code>Set_Int_MOD_TROPHY_WAR</code> |
| <code>trophy16</code> | Ne | <code>Set_Int_MOD_TROPHY_UNSTOPPABLE</code> |
| <code>trophy17</code> | Ne | <code>Set_Int_MOD_TROPHY_CONTACT</code> |
| <code>trophy18</code> | Ne | <code>Set_Int_MOD_TROPHY_TOWER</code> |
| <code>trophy19</code> | Ne | <code>Set_Int_MOD_TROPHY_STEP</code> |
| <code>trophy20</code> | Ne | <code>Set_Int_MOD_TROPHY_PEGASUS</code> |

</details>

- Poznámky: Not in bob74. S5 (am_mp_arena_garage, level 0 = xs_x18_int_mod): the shell set is always on, then one booth (default, Benny, weapons or both upgrades), the bedroom blocker without the bedroom upgrade, an office when bought (on by default here: without it the office level is bare), one of nine styles (Set_Mod1_Style_01..09), and set_arena_peds or &quot;set_arena_no peds&quot; (the game always activates one of them). The game always tints the shell, booth, office and style with the colour chosen on arenawar.tv (1 to 9, 1 when none) and never leaves them at 0, so the tint is 1 to 9 here (tint 0 is the likely cause of the untextured office seen in game on 14/12). Choices mirror the arenawar.tv upgrades (S8): booth (mechanic, Benny's, weapons), office, personal quarters (bedroom blocker off), style and colour. Extras (S5 am_mp_arena_garage): the RC Bandito station, the Christmas decorations, six office trinkets (05 does not exist) and the 20 career trophies (Set_Int_MOD_TROPHY_*, in the order of the game table), each shown when won. Unknown: set_bench_clutter, one hash-only set.
- Zdroje: <code>S1</code> <code>S2</code> <code>S5:am_mp_arena_garage</code> <code>S8:arenawar.tv</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Arena%20workshop" target="_blank" rel="noopener">Obrázky na GTA Wiki</a>

</details>
