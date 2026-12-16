---
title: "Vehicle workshop (Arcadius)"
parent: "Import/Export"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/importexport.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vehicle workshop (Arcadius)

<div class="dd-place-head"><p class="dd-place-sentence">Part of &quot;Import/Export&quot; (Import/Export).</p></div>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt><dd><span class="dd-code"><code>vector3(-146.4111, -595.3124, 169.0076)</code><button type="button" class="vcopy" data-copy="vector3(-146.4111, -595.3124, 169.0076)" data-done="Copied" aria-label="Copy vector3(-146.4111, -595.3124, 169.0076)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Entry point</dt><dd><span class="dd-code"><code>vector4(-142.37, -591.26, 167.0, 130.7)</code><button type="button" class="vcopy" data-copy="vector4(-142.37, -591.26, 167.0, 130.7)" data-done="Copied" aria-label="Copy vector4(-142.37, -591.26, 167.0, 130.7)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>importexport.garage.arcadius.modshop</code><button type="button" class="vcopy" data-copy="importexport.garage.arcadius.modshop" data-done="Copied" aria-label="Copy importexport.garage.arcadius.modshop" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('importexport.garage.arcadius.modshop', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('importexport.garage.arcadius.modshop', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('importexport.garage.arcadius.modshop', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each line below is one choice. Put it between the braces of `Config.Interiors['id'] = { }` in `config.lua`; the complete example groups them.

### Variants

**Floor**

<div class="dd-values"><span class="dd-value">Vinyl 1<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl01' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl01' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 2<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl02' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl02' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 3<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl03' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl03' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 4<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl04' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl04' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 5<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl05' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl05' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 6<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl06' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl06' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 7<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl07' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl07' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 8<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl08' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl08' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 9<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl09' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl09' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 10<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl10' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl10' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 11<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl11' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl11' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 12<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl12' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl12' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 13<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl13' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl13' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 14<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl14' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl14' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 15<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl15' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl15' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 16<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl16' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl16' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 17<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl17' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl17' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 18<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl18' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl18' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Vinyl 19<button type="button" class="vcopy" data-copy="variants = { floor = 'vinyl19' }" data-done="Copied" aria-label="Copy variants = { floor = 'vinyl19' }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">None <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="variants = { floor = false }" data-done="Copied" aria-label="Copy variants = { floor = false }" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['importexport.garage.arcadius.modshop'] = {
    variants = {
        floor = false, -- Floor: 19 values
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('importexport.garage.arcadius.modshop', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('importexport.garage.arcadius.modshop', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt><dd><code>online</code></dd></div><div><dt>DLC pack</dt><dd><code>mpimportexport</code> <span class="muted">Import/Export</span></dd></div><div><dt>Minimum build</dt><dd><code>1604</code></dd></div><div><dt>Loaded by default</dt><dd>Yes</dd></div><div><dt>Can be switched off</dt><dd>Yes</dd></div><div><dt>Archetype</dt><dd><code>imp_imptexp_mod_int_01</code></dd></div><div><dt>Radius</dt><dd><code>40</code></dd></div><div><dt>Checked in game</dt><dd><span class="muted">Not tested in game yet</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetImportCEOGarage1Object</code></dd></div></dl>

**IPLs**

- Always loaded: <code>imp_dt1_02_modgarage</code>

<details markdown="1">
<summary>Variants (19)</summary>

| Group | Values | Entity sets |
|---|---|---|
| <code>floor</code><br><span class="muted">Default: none</span> | <code>vinyl01</code> | <code>floor_vinyl_01</code> |
|  | <code>vinyl02</code> | <code>floor_vinyl_02</code> |
|  | <code>vinyl03</code> | <code>floor_vinyl_03</code> |
|  | <code>vinyl04</code> | <code>floor_vinyl_04</code> |
|  | <code>vinyl05</code> | <code>floor_vinyl_05</code> |
|  | <code>vinyl06</code> | <code>floor_vinyl_06</code> |
|  | <code>vinyl07</code> | <code>floor_vinyl_07</code> |
|  | <code>vinyl08</code> | <code>floor_vinyl_08</code> |
|  | <code>vinyl09</code> | <code>floor_vinyl_09</code> |
|  | <code>vinyl10</code> | <code>floor_vinyl_10</code> |
|  | <code>vinyl11</code> | <code>floor_vinyl_11</code> |
|  | <code>vinyl12</code> | <code>floor_vinyl_12</code> |
|  | <code>vinyl13</code> | <code>floor_vinyl_13</code> |
|  | <code>vinyl14</code> | <code>floor_vinyl_14</code> |
|  | <code>vinyl15</code> | <code>floor_vinyl_15</code> |
|  | <code>vinyl16</code> | <code>floor_vinyl_16</code> |
|  | <code>vinyl17</code> | <code>floor_vinyl_17</code> |
|  | <code>vinyl18</code> | <code>floor_vinyl_18</code> |
|  | <code>vinyl19</code> | <code>floor_vinyl_19</code> |

</details>

- Notes: Default floor of bob74 not recorded (null = plain floor); to check in game.
- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_import/garage1</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=CEO%20vehicle%20workshop" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
