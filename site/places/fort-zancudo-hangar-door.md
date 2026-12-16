---
title: "Fort Zancudo hangar door"
parent: "Agents of Sabotage"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/sabotage.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Fort Zancudo hangar door

<div class="dd-place-head"><p class="dd-place-sentence">Part of &quot;Agents of Sabotage&quot; (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt><dd><span class="dd-code"><code>vector3(-2632.43, 2963.23, 8.5)</code><button type="button" class="vcopy" data-copy="vector3(-2632.43, 2963.23, 8.5)" data-done="Copied" aria-label="Copy vector3(-2632.43, 2963.23, 8.5)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Entry point</dt><dd><span class="dd-code"><code>vector4(-2632.43, 2963.23, 8.5, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-2632.43, 2963.23, 8.5, 0.0)" data-done="Copied" aria-label="Copy vector4(-2632.43, 2963.23, 8.5, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.world.hangardoor</code><button type="button" class="vcopy" data-copy="sabotage.world.hangardoor" data-done="Copied" aria-label="Copy sabotage.world.hangardoor" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['sabotage.world.hangardoor'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt><dd><code>world</code></dd></div><div><dt>DLC pack</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Minimum build</dt><dd><code>3407</code></dd></div><div><dt>Loaded by default</dt><dd>Yes</dd></div><div><dt>Can be switched off</dt><dd>Yes</dd></div><div><dt>Archetype</dt><dd><span class="muted">not recorded (no MLO check for this interior)</span></dd></div><div><dt>Radius</dt><dd><code>60</code></dd></div><div><dt>Checked in game</dt><dd><span class="muted">Not tested in game yet</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetAgentsHangarDoor</code></dd></div></dl>

**IPLs**

- Always loaded: <code>m24_2_prop_m42_hangerdoor_02a</code>

- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_agents/hangar_door</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Fort%20Zancudo%20hangar%20door" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
