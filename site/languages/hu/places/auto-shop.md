---
title: "Auto Shop"
parent: "Los Santos Tuners"
grand_parent: "Helyek"
nav_exclude: true
nav_url: "/hu/interiors/tuner.html"
permalink: "/hu/places/auto-shop.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Auto Shop



<p class="dd-place-sentence">A(z) „Los Santos Tuners” része (Los Santos Tuners).</p>

<p class="dd-warn-small">A játékban még nem tesztelt. Az adatok a játékfájlokból és a bob74_ipl-ből származnak: próbáld ki először egy tesztszerveren.</p>

## Hol van {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordináták</dt> <dd><span class="dd-code"><code>vector3(-1350.0, 160.0, -100.0)</code><button type="button" class="vcopy" data-copy="vector3(-1350.0, 160.0, -100.0)" data-done="Másolva" aria-label="Másolás vector3(-1350.0, 160.0, -100.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Belépési pont</dt> <dd><span class="dd-code"><code>vector4(-1357.85, 165.96, -99.03, 184.9)</code><button type="button" class="vcopy" data-copy="vector4(-1357.85, 165.96, -99.03, 184.9)" data-done="Másolva" aria-label="Másolás vector4(-1357.85, 165.96, -99.03, 184.9)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">a játék fájljaiból vett jelölt pont, a játékban még nem mérték</span></dd> </div><div><dt>Azonosító</dt> <dd><span class="dd-code"><code>tuner.autoshop.main</code><button type="button" class="vcopy" data-copy="tuner.autoshop.main" data-done="Másolva" aria-label="Másolás tuner.autoshop.main" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Mit módosíthatsz {#change}

### Be- vagy kikapcsolás

Alapból betöltve: Igen.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Minden gomb egy teljes, önmagában működő sort másol (szerverszkript, ugyanazok a választások, mint a config.lua-ban). Az alábbi teljes példa mindent összefog.

### Stílus

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style1' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style1' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style2' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style2' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style3' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style3' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style4' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style4' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style5' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style5' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style6' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style6' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style7' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style7' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style8' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style8' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Style 9 <span class="dd-tag">alapértelmezett</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Változatok

**Car lift**

<div class="dd-values"><span class="dd-value is-default">Default <span class="dd-tag">alapértelmezett</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'default' } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'default' } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Cutscene<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'cutscene' } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'cutscene' } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Purchase<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'purchase' } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'purchase' } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bedroom**

<div class="dd-values"><span class="dd-value is-default">Furnished <span class="dd-tag">alapértelmezett</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'furnished' } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'furnished' } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Empty<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'empty' } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'empty' } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opciók

<details markdown="1">
<summary>Opciók (22)</summary>

| Opció | Alapból betöltve | Másolható sor |
|---|---|---|
| Bombs | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Boxes | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cabinets | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chalkboard | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Container | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cut seats | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Default table | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drive | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| ECU | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| IAA files | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Jammers | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Laptop | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light box | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Meth lab equipment | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| License plate | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Scope | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Table | Nem | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thermal charges | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Tints | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Train | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Virus | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Igen | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })" data-done="Másolva" aria-label="Másolás exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Teljes példa {#example}

```lua
-- config.lua: a választásaid, minden indításkor alkalmazva
Config.Interiors['tuner.autoshop.main'] = {
    style = 'style9', -- Stílus: 9 értékek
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

-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })

-- kliens: helyezd el a saját objektumaidat, amint a belső tér kész
exports['disdev-ipl']:OnReady('tuner.autoshop.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technikai részletek</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Csoport</dt> <dd><code>online</code></dd> </div><div><dt>DLC-csomag</dt> <dd><code>mptuner</code> <span class="muted">Los Santos Tuners</span></dd> </div><div><dt>Minimális build</dt> <dd><code>2372</code></dd> </div><div><dt>Alapból betöltve</dt> <dd>Igen</dd> </div><div><dt>Kikapcsolható</dt> <dd>Igen</dd> </div><div><dt>Archetype</dt> <dd><code>tr_tuner_mod_garage</code></dd> </div><div><dt>Sugár</dt> <dd><code>80</code></dd> </div><div><dt>Játékban ellenőrizve</dt> <dd><span class="muted">Játékban még nem tesztelve</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetTunerGarageObject</code></dd> </div></dl>

**IPL-ek**

- A játék által betöltött szoba (kikapcsoláskor eltávolítva): <code>tr_int_placement_tr_interior_0_tuner_mod_garage_milo_</code>

**Stílusok**

| Stílus | Entity setek |
|---|---|
| <code>style1</code> | <code>entity_set_style_1</code> |
| <code>style2</code> | <code>entity_set_style_2</code> |
| <code>style3</code> | <code>entity_set_style_3</code> |
| <code>style4</code> | <code>entity_set_style_4</code> |
| <code>style5</code> | <code>entity_set_style_5</code> |
| <code>style6</code> | <code>entity_set_style_6</code> |
| <code>style7</code> | <code>entity_set_style_7</code> |
| <code>style8</code> | <code>entity_set_style_8</code> |
| <code>style9</code> <span class="dd-tag">alapértelmezett</span> | <code>entity_set_style_9</code> |

**Változatok**

| Csoport | Értékek | Entity setek |
|---|---|---|
| <code>carlift</code> | <code>default</code> <span class="dd-tag">alapértelmezett</span> | <code>entity_set_car_lift_default</code> |
|  | <code>cutscene</code> | <code>entity_set_car_lift_cutscene</code> |
|  | <code>purchase</code> | <code>entity_set_car_lift_purchase</code> |
| <code>bedroom</code> | <code>furnished</code> <span class="dd-tag">alapértelmezett</span> | <code>entity_set_bedroom</code> |
|  | <code>empty</code> | <code>entity_set_bedroom_empty</code> |

<details markdown="1">
<summary>Opciók (22)</summary>

| Opció | Alapból betöltve | Entity setek |
|---|---|---|
| <code>bombs</code> | Igen | <code>entity_set_bombs</code> |
| <code>boxclutter</code> | Nem | <code>entity_set_box_clutter</code> |
| <code>cabinets</code> | Nem | <code>entity_set_cabinets</code> |
| <code>chalkboard</code> | Nem | <code>entity_set_chalkboard</code> |
| <code>container</code> | Nem | <code>entity_set_container</code> |
| <code>cutseats</code> | Nem | <code>entity_set_cut_seats</code> |
| <code>deftable</code> | Nem | <code>entity_set_def_table</code> |
| <code>drive</code> | Igen | <code>entity_set_drive</code> |
| <code>ecu</code> | Igen | <code>entity_set_ecu</code> |
| <code>iaa</code> | Igen | <code>entity_set_IAA</code> |
| <code>jammers</code> | Igen | <code>entity_set_jammers</code> |
| <code>laptop</code> | Igen | <code>entity_set_laptop</code> |
| <code>lightbox</code> | Igen | <code>entity_set_lightbox</code> |
| <code>methlab</code> | Nem | <code>entity_set_methLab</code> |
| <code>plate</code> | Igen | <code>entity_set_plate</code> |
| <code>scope</code> | Igen | <code>entity_set_scope</code> |
| <code>table</code> | Nem | <code>entity_set_table</code> |
| <code>thermal</code> | Igen | <code>entity_set_thermal</code> |
| <code>tints</code> | Igen | <code>entity_set_tints</code> |
| <code>train</code> | Igen | <code>entity_set_train</code> |
| <code>virus</code> | Igen | <code>entity_set_virus</code> |
| <code>exteriors</code> | Igen | IPL-ek: <code>tr_tuner_shop_burton</code> <code>tr_tuner_shop_mesa</code> <code>tr_tuner_shop_mission</code> <code>tr_tuner_shop_rancho</code> <code>tr_tuner_shop_strawberry</code> |

</details>

- Megjegyzések: bob74 enables the three car lift sets together (bug); here one at a time.
- Források: <code>S2</code> <code>S1</code> <code>S6:bob74_ipl/dlc_tuner/garage</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Auto%20shop" target="_blank" rel="noopener">Képek a GTA Wikin</a>

</details>
