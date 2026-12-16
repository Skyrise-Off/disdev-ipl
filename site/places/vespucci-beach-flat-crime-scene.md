---
title: "Vespucci Beach flat (crime scene)"
parent: "Base game world"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/world.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vespucci Beach flat (crime scene)



<p class="dd-place-sentence">Part of &quot;Base game&quot; (Base game world).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-1150.039, -1521.761, 9.633)</code><button type="button" class="vcopy" data-copy="vector3(-1150.039, -1521.761, 9.633)" data-done="Copied" aria-label="Copy vector3(-1150.039, -1521.761, 9.633)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-1150.039, -1521.761, 9.633, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1150.039, -1521.761, 9.633, 0.0)" data-done="Copied" aria-label="Copy vector4(-1150.039, -1521.761, 9.633, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.state.crimescene</code><button type="button" class="vcopy" data-copy="world.state.crimescene" data-done="Copied" aria-label="Copy world.state.crimescene" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: No.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.state.crimescene', true)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.state.crimescene', true)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('world.state.crimescene', true)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Style

<div class="dd-values"><span class="dd-value is-default">Normal <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.state.crimescene', { style = 'normal' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('world.state.crimescene', { style = 'normal' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Crime scene<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.state.crimescene', { style = 'murder' })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('world.state.crimescene', { style = 'murder' })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['world.state.crimescene'] = {
    style = 'normal', -- Style: Normal / Crime scene
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetStyle('world.state.crimescene', { style = 'normal' })
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>world</code></dd> </div><div><dt>DLC pack</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1</code></dd> </div><div><dt>Loaded by default</dt> <dd>No</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">not in bob74_ipl</span></dd> </div></dl>

**Styles**

| Style | IPLs |
|---|---|
| <code>normal</code> <span class="dd-tag">default</span> | <code>vb_30_emissive</code> |
| <code>murder</code> | <code>vb_30_murder</code> <code>vb_30_crimetape</code> |

- Notes: Not in bob74. S5 building_controller (the states the story missions set; state 0 = the map before the mission). Off by default: turn it on to show one state; the first style is the map as the game shows it before the mission. Buildings 147-148 of the table.
- Sources: <code>S1</code> <code>S5:building_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vespucci%20Beach%20flat" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
