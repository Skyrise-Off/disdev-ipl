---
title: "Auto Shop"
parent: "Los Santos Tuners"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/tuner.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Auto Shop



<p class="dd-place-sentence">Part of &quot;Los Santos Tuners&quot; (Los Santos Tuners).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-1350.0, 160.0, -100.0)</code><button type="button" class="vcopy" data-copy="vector3(-1350.0, 160.0, -100.0)" data-done="Copied" aria-label="Copy vector3(-1350.0, 160.0, -100.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-1357.85, 165.96, -99.03, 184.9)</code><button type="button" class="vcopy" data-copy="vector4(-1357.85, 165.96, -99.03, 184.9)" data-done="Copied" aria-label="Copy vector4(-1357.85, 165.96, -99.03, 184.9)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>tuner.autoshop.main</code><button type="button" class="vcopy" data-copy="tuner.autoshop.main" data-done="Copied" aria-label="Copy tuner.autoshop.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Style

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style1' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style1' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style2' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style2' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style3' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style3' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style4' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style4' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style5' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style5' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style6' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style6' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style7' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style7' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style8' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style8' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Style 9 <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Variants

**Car lift**

<div class="dd-values"><span class="dd-value is-default">Default <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'default' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'default' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Cutscene<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'cutscene' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'cutscene' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Purchase<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'purchase' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'purchase' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bedroom**

<div class="dd-values"><span class="dd-value is-default">Furnished <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'furnished' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'furnished' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Empty<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'empty' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'empty' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

<details markdown="1">
<summary>Options (22)</summary>

| Option | Loaded by default | Line to copy |
|---|---|---|
| Bombs | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Boxes | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cabinets | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chalkboard | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Container | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cut seats | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Default table | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drive | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| ECU | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| IAA files | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Jammers | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Laptop | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light box | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Meth lab equipment | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| License plate | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Scope | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Table | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thermal charges | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Tints | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Train | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Virus | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['tuner.autoshop.main'] = {
    style = 'style9', -- Style: 9 values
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

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('tuner.autoshop.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mptuner</code> <span class="muted">Los Santos Tuners</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2372</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>tr_tuner_mod_garage</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetTunerGarageObject</code></dd> </div></dl>

**IPLs**

- Room loaded by the game (removed when switched off): <code>tr_int_placement_tr_interior_0_tuner_mod_garage_milo_</code>

**Styles**

| Style | Entity sets |
|---|---|
| <code>style1</code> | <code>entity_set_style_1</code> |
| <code>style2</code> | <code>entity_set_style_2</code> |
| <code>style3</code> | <code>entity_set_style_3</code> |
| <code>style4</code> | <code>entity_set_style_4</code> |
| <code>style5</code> | <code>entity_set_style_5</code> |
| <code>style6</code> | <code>entity_set_style_6</code> |
| <code>style7</code> | <code>entity_set_style_7</code> |
| <code>style8</code> | <code>entity_set_style_8</code> |
| <code>style9</code> <span class="dd-tag">default</span> | <code>entity_set_style_9</code> |

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>carlift</code> | <code>default</code> <span class="dd-tag">default</span> | <code>entity_set_car_lift_default</code> |
|  | <code>cutscene</code> | <code>entity_set_car_lift_cutscene</code> |
|  | <code>purchase</code> | <code>entity_set_car_lift_purchase</code> |
| <code>bedroom</code> | <code>furnished</code> <span class="dd-tag">default</span> | <code>entity_set_bedroom</code> |
|  | <code>empty</code> | <code>entity_set_bedroom_empty</code> |

<details markdown="1">
<summary>Options (22)</summary>

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>bombs</code> | Yes | <code>entity_set_bombs</code> |
| <code>boxclutter</code> | No | <code>entity_set_box_clutter</code> |
| <code>cabinets</code> | No | <code>entity_set_cabinets</code> |
| <code>chalkboard</code> | No | <code>entity_set_chalkboard</code> |
| <code>container</code> | No | <code>entity_set_container</code> |
| <code>cutseats</code> | No | <code>entity_set_cut_seats</code> |
| <code>deftable</code> | No | <code>entity_set_def_table</code> |
| <code>drive</code> | Yes | <code>entity_set_drive</code> |
| <code>ecu</code> | Yes | <code>entity_set_ecu</code> |
| <code>iaa</code> | Yes | <code>entity_set_IAA</code> |
| <code>jammers</code> | Yes | <code>entity_set_jammers</code> |
| <code>laptop</code> | Yes | <code>entity_set_laptop</code> |
| <code>lightbox</code> | Yes | <code>entity_set_lightbox</code> |
| <code>methlab</code> | No | <code>entity_set_methLab</code> |
| <code>plate</code> | Yes | <code>entity_set_plate</code> |
| <code>scope</code> | Yes | <code>entity_set_scope</code> |
| <code>table</code> | No | <code>entity_set_table</code> |
| <code>thermal</code> | Yes | <code>entity_set_thermal</code> |
| <code>tints</code> | Yes | <code>entity_set_tints</code> |
| <code>train</code> | Yes | <code>entity_set_train</code> |
| <code>virus</code> | Yes | <code>entity_set_virus</code> |
| <code>exteriors</code> | Yes | IPLs: <code>tr_tuner_shop_burton</code> <code>tr_tuner_shop_mesa</code> <code>tr_tuner_shop_mission</code> <code>tr_tuner_shop_rancho</code> <code>tr_tuner_shop_strawberry</code> |

</details>

- Notes: bob74 enables the three car lift sets together (bug); here one at a time.
- Sources: <code>S2</code> <code>S1</code> <code>S6:bob74_ipl/dlc_tuner/garage</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Auto%20shop" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
