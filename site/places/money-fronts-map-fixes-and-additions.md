---
title: "Money Fronts map fixes and additions"
parent: "Money Fronts"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/moneyfronts.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Money Fronts map fixes and additions

<div class="dd-place-head"><p class="dd-place-sentence">Part of &quot;Money Fronts&quot; (Money Fronts).</p></div>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt><dd><span class="dd-code"><code>vector3(928.5667, 1634.6355, 34.8689)</code><button type="button" class="vcopy" data-copy="vector3(928.5667, 1634.6355, 34.8689)" data-done="Copied" aria-label="Copy vector3(928.5667, 1634.6355, 34.8689)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Entry point</dt><dd><span class="dd-code"><code>vector4(928.5667, 1634.6355, 34.8689, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(928.5667, 1634.6355, 34.8689, 0.0)" data-done="Copied" aria-label="Copy vector4(928.5667, 1634.6355, 34.8689, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>moneyfronts.fix.base</code><button type="button" class="vcopy" data-copy="moneyfronts.fix.base" data-done="Copied" aria-label="Copy moneyfronts.fix.base" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['moneyfronts.fix.base'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('moneyfronts.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt><dd><code>world</code></dd></div><div><dt>DLC pack</dt><dd><code>mp2025_01</code> <span class="muted">Money Fronts</span></dd></div><div><dt>Minimum build</dt><dd><code>3570</code></dd></div><div><dt>Loaded by default</dt><dd>Yes</dd></div><div><dt>Can be switched off</dt><dd>Yes</dd></div><div><dt>Archetype</dt><dd><span class="muted">not recorded (no MLO check for this interior)</span></dd></div><div><dt>Radius</dt><dd><code>60</code></dd></div><div><dt>Checked in game</dt><dd><span class="muted">Not tested in game yet</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">loaded by bob74_ipl without export (dlc_money/base.lua)</span></dd></div></dl>

**IPLs**

- Always loaded: <code>m25_1_legacy_fixes</code> <code>m25_1_bobcat</code> <code>m25_1_garage</code> <code>m25_1_quikpharma</code>

- Notes: IPLs spread over the map; coords = m25_1_legacy_fixes centre (site only). m25_1_mp2025_01_additions removed (in no dump and no game script): the other IPLs S5 building_controller loads with the legacy fixes (car wash, heli tours, Smoke on the Water) belong to moneyfronts.carwash.main and moneyfronts.office.main (option exteriors).
- Sources: <code>S1</code> <code>S5:building_controller</code> <code>S6:bob74_ipl/dlc_money/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Money%20Fronts%20map%20fixes%20and%20additions" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
