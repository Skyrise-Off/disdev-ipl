---
title: "Freakshop"
parent: "Los Santos Drug Wars"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/drugwars.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Freakshop

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/drugwars.freakshop.main/1-full.webp' | relative_url }}" alt="Freakshop, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/drugwars.freakshop.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/drugwars.freakshop.main/2-card.webp' | relative_url }}" alt="Freakshop, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/drugwars.freakshop.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/drugwars.freakshop.main/3-card.webp' | relative_url }}" alt="Freakshop, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Los Santos Drug Wars&quot; (Los Santos Drug Wars).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(570.9713, -420.0727, -70.0)</code><button type="button" class="vcopy" data-copy="vector3(570.9713, -420.0727, -70.0)" data-done="Copied" aria-label="Copy vector3(570.9713, -420.0727, -70.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(574.46, -422.73, -69.65, 91.3)</code><button type="button" class="vcopy" data-copy="vector4(574.46, -422.73, -69.65, 91.3)" data-done="Copied" aria-label="Copy vector4(574.46, -422.73, -69.65, 91.3)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>drugwars.freakshop.main</code><button type="button" class="vcopy" data-copy="drugwars.freakshop.main" data-done="Copied" aria-label="Copy drugwars.freakshop.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('drugwars.freakshop.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('drugwars.freakshop.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('drugwars.freakshop.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Variants

**Roller door**

<div class="dd-values"><span class="dd-value">Open<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { variants = { rollerdoor = 'open' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { variants = { rollerdoor = 'open' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Closed <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { variants = { rollerdoor = 'closed' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { variants = { rollerdoor = 'closed' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

<details markdown="1">
<summary>Options (17)</summary>

| Option | Loaded by default | Line to copy |
|---|---|---|
| progress01 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress01 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress01 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress01 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress02 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress02 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress02 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress02 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress03 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress03 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress03 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress03 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress04 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress04 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress04 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress04 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress05 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress05 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress05 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress05 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress06 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress06 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress06 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress06 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress07 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress07 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress07 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress07 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress08 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress08 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress08 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress08 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress09 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress09 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress09 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress09 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress10 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress10 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress10 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress10 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| progress11 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress11 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress11 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { progress11 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| mission02 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission02 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission02 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission02 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| mission03 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission03 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission03 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission03 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| mission06 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission06 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission06 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission06 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| mission08 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission08 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission08 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission08 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| mission09 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission09 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission09 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission09 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| mission11 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission11 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission11 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('drugwars.freakshop.main', { options = { mission11 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['drugwars.freakshop.main'] = {
    variants = {
        rollerdoor = 'closed', -- Roller door: Open / Closed
    },
    options = {
        progress01 = true, -- progress01
        progress02 = true, -- progress02
        progress03 = true, -- progress03
        progress04 = true, -- progress04
        progress05 = true, -- progress05
        progress06 = true, -- progress06
        progress07 = true, -- progress07
        progress08 = true, -- progress08
        progress09 = true, -- progress09
        progress10 = true, -- progress10
        progress11 = true, -- progress11
        mission02 = true, -- mission02
        mission03 = true, -- mission03
        mission06 = true, -- mission06
        mission08 = true, -- mission08
        mission09 = true, -- mission09
        mission11 = true, -- mission11
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('drugwars.freakshop.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('drugwars.freakshop.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpchristmas3</code> <span class="muted">Los Santos Drug Wars</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2802</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>xm3_dlc_int_03_xm3</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDrugWarsFreakshopObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>xm3_warehouse</code> <code>xm3_warehouse_grnd</code>
- Room loaded by the game (removed when switched off): <code>xm3_int_placement_xm3_interior_2_dlc_int_03_xm3_milo_</code>

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>rollerdoor</code> | <code>open</code> | <code>entity_set_roller_door_open</code> |
|  | <code>closed</code> <span class="dd-tag">default</span> | <code>entity_set_roller_door_closed</code> |

<details markdown="1">
<summary>Options (17)</summary>

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>progress01</code> | Yes | <code>entity_set_freemode_1</code> |
| <code>progress02</code> | Yes | <code>entity_set_freemode_2</code> |
| <code>progress03</code> | Yes | <code>entity_set_freemode_3</code> |
| <code>progress04</code> | Yes | <code>entity_set_freemode_4</code> |
| <code>progress05</code> | Yes | <code>entity_set_freemode_5</code> |
| <code>progress06</code> | Yes | <code>entity_set_freemode_6</code> |
| <code>progress07</code> | Yes | <code>entity_set_freemode_7</code> |
| <code>progress08</code> | Yes | <code>entity_set_freemode_8</code> |
| <code>progress09</code> | Yes | <code>entity_set_freemode_9</code> |
| <code>progress10</code> | Yes | <code>entity_set_freemode_10</code> |
| <code>progress11</code> | Yes | <code>entity_set_freemode_11</code> |
| <code>mission02</code> | Yes | <code>entity_set_mission_2</code> |
| <code>mission03</code> | Yes | <code>entity_set_mission_3</code> |
| <code>mission06</code> | Yes | <code>entity_set_mission_6</code> |
| <code>mission08</code> | Yes | <code>entity_set_mission_8</code> |
| <code>mission09</code> | Yes | <code>entity_set_mission_9</code> |
| <code>mission11</code> | Yes | <code>entity_set_mission_11</code> |

</details>

- Notes: S5 (am_mp_juggalo_hideout): the freemode and mission sets are turned on one by one as the Drug Wars story moves on (a progress bit per set); all on by default (story finished).
- Sources: <code>S2</code> <code>S6:bob74_ipl/dlc_drugwars/freakshop</code> <code>S5:am_mp_juggalo_hideout</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Freakshop" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
