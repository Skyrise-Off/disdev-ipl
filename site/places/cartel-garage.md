---
title: "Cartel garage"
parent: "The Chop Shop"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/chopshop.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Cartel garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/chopshop.garage.cartel/1-full.webp' | relative_url }}" alt="Cartel garage, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/chopshop.garage.cartel/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/chopshop.garage.cartel/2-card.webp' | relative_url }}" alt="Cartel garage, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/chopshop.garage.cartel/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/chopshop.garage.cartel/3-card.webp' | relative_url }}" alt="Cartel garage, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Chop Shop&quot; (The Chop Shop).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(1220.133, -2277.844, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(1220.133, -2277.844, -50.0)" data-done="Copied" aria-label="Copy vector3(1220.133, -2277.844, -50.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(1222.7, -2268.11, -48.81, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1222.7, -2268.11, -48.81, 0.0)" data-done="Copied" aria-label="Copy vector4(1222.7, -2268.11, -48.81, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>chopshop.garage.cartel</code><button type="button" class="vcopy" data-copy="chopshop.garage.cartel" data-done="Copied" aria-label="Copy chopshop.garage.cartel" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('chopshop.garage.cartel', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('chopshop.garage.cartel', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('chopshop.garage.cartel', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Contents | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('chopshop.garage.cartel', { options = { contents = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('chopshop.garage.cartel', { options = { contents = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('chopshop.garage.cartel', { options = { contents = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['chopshop.garage.cartel'] = {
    options = {
        contents = true, -- Contents
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('chopshop.garage.cartel', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('chopshop.garage.cartel', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2023_02</code> <span class="muted">The Chop Shop</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3095</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>m23_2_int_warehouse</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetChopShopCartelGarageObject</code></dd> </div></dl>

**IPLs**

- Room loaded by the game (removed when switched off): <code>m23_2_int_placement_m23_2_interior_3_int_warehouse_milo_</code>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>contents</code> | Yes | <code>mp2023_02_dlc_int_6_cb</code> |

- Sources: <code>S2</code> <code>S6:bob74_ipl/dlc_chopshop/cartel_garage</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Cartel%20garage" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
