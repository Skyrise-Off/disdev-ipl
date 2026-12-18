---
title: "Lifeguard station access (Vespucci Beach)"
parent: "The Chop Shop"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/chopshop.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Lifeguard station access (Vespucci Beach)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/chopshop.world.lifeguard/1-full.webp' | relative_url }}" alt="Lifeguard station access (Vespucci Beach), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/chopshop.world.lifeguard/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/chopshop.world.lifeguard/2-card.webp' | relative_url }}" alt="Lifeguard station access (Vespucci Beach), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/chopshop.world.lifeguard/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/chopshop.world.lifeguard/3-card.webp' | relative_url }}" alt="Lifeguard station access (Vespucci Beach), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Chop Shop&quot; (The Chop Shop).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-1488.153, -1021.166, 5.0)</code><button type="button" class="vcopy" data-copy="vector3(-1488.153, -1021.166, 5.0)" data-done="Copied" aria-label="Copy vector3(-1488.153, -1021.166, 5.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-1488.153, -1021.166, 5.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1488.153, -1021.166, 5.0, 0.0)" data-done="Copied" aria-label="Copy vector4(-1488.153, -1021.166, 5.0, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>chopshop.world.lifeguard</code><button type="button" class="vcopy" data-copy="chopshop.world.lifeguard" data-done="Copied" aria-label="Copy chopshop.world.lifeguard" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('chopshop.world.lifeguard', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('chopshop.world.lifeguard', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('chopshop.world.lifeguard', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['chopshop.world.lifeguard'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('chopshop.world.lifeguard', false)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>world</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2023_02</code> <span class="muted">The Chop Shop</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3095</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>40</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetChopShopLifeguardObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>m23_2_lifeguard_access</code>

- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_chopshop/lifeguard</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Lifeguard%20station%20access" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
