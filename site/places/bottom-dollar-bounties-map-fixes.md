---
title: "Bottom Dollar Bounties map fixes"
parent: "Bottom Dollar Bounties"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/bounties.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bottom Dollar Bounties map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Part of &quot;Bottom Dollar Bounties&quot; (Bottom Dollar Bounties).</p></div>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt><dd><span class="dd-code"><code>vector3(84.4053, 943.1965, 32.6665)</code><button type="button" class="vcopy" data-copy="vector3(84.4053, 943.1965, 32.6665)" data-done="Copied" aria-label="Copy vector3(84.4053, 943.1965, 32.6665)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Entry point</dt><dd><span class="dd-code"><code>vector4(84.4053, 943.1965, 32.6665, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(84.4053, 943.1965, 32.6665, 0.0)" data-done="Copied" aria-label="Copy vector4(84.4053, 943.1965, 32.6665, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>bounties.fix.base</code><button type="button" class="vcopy" data-copy="bounties.fix.base" data-done="Copied" aria-label="Copy bounties.fix.base" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('bounties.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('bounties.fix.base', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('bounties.fix.base', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['bounties.fix.base'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('bounties.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt><dd><code>world</code></dd></div><div><dt>DLC pack</dt><dd><code>mp2024_01</code> <span class="muted">Bottom Dollar Bounties</span></dd></div><div><dt>Minimum build</dt><dd><code>3258</code></dd></div><div><dt>Loaded by default</dt><dd>Yes</dd></div><div><dt>Can be switched off</dt><dd>Yes</dd></div><div><dt>Archetype</dt><dd><span class="muted">not recorded (no MLO check for this interior)</span></dd></div><div><dt>Radius</dt><dd><code>60</code></dd></div><div><dt>Checked in game</dt><dd><span class="muted">Not tested in game yet</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">loaded by bob74_ipl without export (dlc_bounties/base.lua)</span></dd></div></dl>

**IPLs**

- Always loaded: <code>m24_1_legacyfixes</code> <code>m24_1_pizzasigns</code>

- Notes: IPLs spread over the map; coords = m24_1_legacyfixes centre (site only).
- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_bounties/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bottom%20Dollar%20Bounties%20map%20fixes" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
