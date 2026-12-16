---
title: "Facility"
parent: "Facilities"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/doomsday.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Facility



<p class="dd-place-sentence">Part of &quot;The Doomsday Heist&quot; (Facilities).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(345.0, 4842.0, -60.0)</code><button type="button" class="vcopy" data-copy="vector3(345.0, 4842.0, -60.0)" data-done="Copied" aria-label="Copy vector3(345.0, 4842.0, -60.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(345.0, 4842.0, -60.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(345.0, 4842.0, -60.0, 0.0)" data-done="Copied" aria-label="Copy vector4(345.0, 4842.0, -60.0, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>doomsday.facility.main</code><button type="button" class="vcopy" data-copy="doomsday.facility.main" data-done="Copied" aria-label="Copy doomsday.facility.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Tint

value 0 to 9, default 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { tint = 1 })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Variants

**Decal**

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style01' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style01' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style02' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style02' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style03' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style03' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style04' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style04' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style05' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style05' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style06' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style06' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style07' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style07' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style08' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style08' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style09' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { decal = 'style09' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Lounge**

<div class="dd-values"><span class="dd-value">Utility<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'utility' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'utility' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Stealth<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'stealth' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'stealth' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Premier <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'premier' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { lounge = 'premier' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Sleeping quarters**

<div class="dd-values"><span class="dd-value">None<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'none' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'none' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Utility<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'utility' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'utility' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Stealth<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'stealth' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'stealth' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Premier <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'premier' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { sleeping = 'premier' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Security**

<div class="dd-values"><span class="dd-value">No<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'off' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'off' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yes <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'on' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { security = 'on' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Orbital cannon**

<div class="dd-values"><span class="dd-value">No<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'off' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'off' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yes <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'on' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { variants = { cannon = 'on' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

<details markdown="1">
<summary>Options (16)</summary>

| Option | Loaded by default | Line to copy |
|---|---|---|
| Shell | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { shell = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Panther parts | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_panther = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| RCV parts | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_riot = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chernobog parts | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_cheno = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thruster parts | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_thruster = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Avenger parts | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { parts_avenger = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Outfits | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { outfits = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Trophies | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { trophies = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 1 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_1 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 2 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_2 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 3 | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_3 = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 4 | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_4 = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Clutter 5 | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { clutter_5 = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Crew emblem | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { crewemblem = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { exteriors = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Hatch cutscenes | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('doomsday.facility.main', { options = { hatchcutscenes = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['doomsday.facility.main'] = {
    tint = 1, -- Tint: 0-9
    variants = {
        decal = 'style01', -- Decal: 9 values
        lounge = 'premier', -- Lounge: Utility / Stealth / Premier
        sleeping = 'premier', -- Sleeping quarters: None / Utility / Stealth / Premier
        security = 'on', -- Security: No / Yes
        cannon = 'on', -- Orbital cannon: No / Yes
    },
    options = {
        shell = true, -- Shell
        parts_panther = false, -- Panther parts
        parts_riot = false, -- RCV parts
        parts_cheno = false, -- Chernobog parts
        parts_thruster = false, -- Thruster parts
        parts_avenger = true, -- Avenger parts
        outfits = true, -- Outfits
        trophies = true, -- Trophies
        clutter_1 = true, -- Clutter 1
        clutter_2 = true, -- Clutter 2
        clutter_3 = false, -- Clutter 3
        clutter_4 = false, -- Clutter 4
        clutter_5 = false, -- Clutter 5
        crewemblem = false, -- Crew emblem
        exteriors = true, -- Exterior
        hatchcutscenes = false, -- Hatch cutscenes
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('doomsday.facility.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('doomsday.facility.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpchristmas2017</code> <span class="muted">The Doomsday Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1604</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>xm_x17dlc_int_02</code></dd> </div><div><dt>Radius</dt> <dd><code>150</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDoomsdayFacilityObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>xm_x17dlc_int_placement_interior_33_x17dlc_int_02_milo_</code>

**Tint**: <code>set_int_02_shell</code> <code>set_int_02_lounge1</code> <code>set_int_02_lounge2</code> <code>set_int_02_lounge3</code> <code>set_int_02_sleep</code> <code>set_int_02_sleep2</code> <code>set_int_02_sleep3</code> <code>set_int_02_security</code> <code>set_int_02_cannon</code> <code>set_int_02_trophy1</code> <code>set_int_02_trophy_iaa</code> <code>set_int_02_trophy_sub</code> (value 0 to 9, default 1)

<details markdown="1">
<summary>Variants (20)</summary>

| Group | Values | Entity sets |
|---|---|---|
| <code>decal</code> | <code>style01</code> <span class="dd-tag">default</span> | <code>set_int_02_decal_01</code> |
|  | <code>style02</code> | <code>set_int_02_decal_02</code> |
|  | <code>style03</code> | <code>set_int_02_decal_03</code> |
|  | <code>style04</code> | <code>set_int_02_decal_04</code> |
|  | <code>style05</code> | <code>set_int_02_decal_05</code> |
|  | <code>style06</code> | <code>set_int_02_decal_06</code> |
|  | <code>style07</code> | <code>set_int_02_decal_07</code> |
|  | <code>style08</code> | <code>set_int_02_decal_08</code> |
|  | <code>style09</code> | <code>set_int_02_decal_09</code> |
| <code>lounge</code> | <code>utility</code> | <code>set_int_02_lounge1</code> |
|  | <code>stealth</code> | <code>set_int_02_lounge2</code> |
|  | <code>premier</code> <span class="dd-tag">default</span> | <code>set_int_02_lounge3</code> |
| <code>sleeping</code> | <code>none</code> | <code>set_int_02_no_sleep</code> |
|  | <code>utility</code> | <code>set_int_02_sleep</code> |
|  | <code>stealth</code> | <code>set_int_02_sleep2</code> |
|  | <code>premier</code> <span class="dd-tag">default</span> | <code>set_int_02_sleep3</code> |
| <code>security</code> | <code>off</code> | <code>set_int_02_no_security</code> |
|  | <code>on</code> <span class="dd-tag">default</span> | <code>set_int_02_security</code> |
| <code>cannon</code> | <code>off</code> | <code>set_int_02_no_cannon</code> |
|  | <code>on</code> <span class="dd-tag">default</span> | <code>set_int_02_cannon</code> |

</details>

<details markdown="1">
<summary>Options (16)</summary>

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>shell</code> | Yes | <code>set_int_02_shell</code> |
| <code>parts_panther</code> | No | <code>Set_Int_02_Parts_Panther1</code> <code>Set_Int_02_Parts_Panther2</code> <code>Set_Int_02_Parts_Panther3</code> |
| <code>parts_riot</code> | No | <code>Set_Int_02_Parts_Riot1</code> <code>Set_Int_02_Parts_Riot2</code> <code>Set_Int_02_Parts_Riot3</code> |
| <code>parts_cheno</code> | No | <code>Set_Int_02_Parts_Cheno1</code> <code>Set_Int_02_Parts_Cheno2</code> <code>Set_Int_02_Parts_Cheno3</code> |
| <code>parts_thruster</code> | No | <code>Set_Int_02_Parts_Thruster1</code> <code>Set_Int_02_Parts_Thruster2</code> <code>Set_Int_02_Parts_Thruster3</code> |
| <code>parts_avenger</code> | Yes | <code>Set_Int_02_Parts_Avenger1</code> <code>Set_Int_02_Parts_Avenger2</code> <code>Set_Int_02_Parts_Avenger3</code> |
| <code>outfits</code> | Yes | <code>Set_Int_02_outfit_paramedic</code> <code>Set_Int_02_outfit_morgue</code> <code>Set_Int_02_outfit_serverfarm</code> <code>Set_Int_02_outfit_iaa</code> <code>Set_Int_02_outfit_steal_avenger</code> <code>Set_Int_02_outfit_foundry</code> <code>Set_Int_02_outfit_riot_van</code> <code>Set_Int_02_outfit_stromberg</code> <code>Set_Int_02_outfit_sub_finale</code> <code>Set_Int_02_outfit_predator</code> <code>Set_Int_02_outfit_khanjali</code> <code>Set_Int_02_outfit_volatol</code> |
| <code>trophies</code> | Yes | <code>set_int_02_trophy1</code> <code>set_int_02_trophy_iaa</code> <code>set_int_02_trophy_sub</code> |
| <code>clutter_1</code> | Yes | <code>set_int_02_clutter1</code> |
| <code>clutter_2</code> | Yes | <code>set_int_02_clutter2</code> |
| <code>clutter_3</code> | No | <code>set_int_02_clutter3</code> |
| <code>clutter_4</code> | No | <code>set_int_02_clutter4</code> |
| <code>clutter_5</code> | No | <code>set_int_02_clutter5</code> |
| <code>crewemblem</code> | No | <code>set_int_02_crewemblem</code> |
| <code>exteriors</code> | Yes | IPLs: <code>xm_hatch_closed</code> <code>xm_siloentranceclosed_x17</code> <code>xm_bunkerentrance_door</code> <code>xm_hatches_terrain</code> <code>xm_hatches_terrain_lod</code> |
| <code>hatchcutscenes</code> | No | IPLs: <code>xm_hatch_01_cutscene</code> <code>xm_hatch_02_cutscene</code> <code>xm_hatch_03_cutscene</code> <code>xm_hatch_04_cutscene</code> <code>xm_hatch_06_cutscene</code> <code>xm_hatch_07_cutscene</code> <code>xm_hatch_08_cutscene</code> <code>xm_hatch_09_cutscene</code> <code>xm_hatch_10_cutscene</code> |

</details>

- Special behaviour: <code>object:xm_prop_x17_tem_control_01@372.115,4827.504,-58.47,0</code> <code>object:xm_prop_x17_tem_control_01@367.317,4846.729,-58.448,-16</code>
- Notes: One colour for the whole facility (bob74 applies the same colour index to shell, lounge, sleeping, security, cannon, trophies; 1 = utility ... 9 = supremacy). bob74 loads the hatch cutscene IPLs with the exteriors; off here (cutscene state). Privacy glass: the two wall remotes (xm_prop_x17_tem_control_01, bedroom and lounge) are placed as bob74 does by default (special object); the frosted glass itself (xm_prop_x17_l_glass_* created half transparent, without collision, over the frames) needs engine support and is not handled.
- Sources: <code>S2</code> <code>S6:bob74_ipl/dlc_doomsday/facility</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Doomsday%20facility" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
