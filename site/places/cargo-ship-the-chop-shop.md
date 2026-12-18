---
title: "Cargo ship (The Chop Shop)"
parent: "The Chop Shop"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/chopshop.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Cargo ship (The Chop Shop)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/chopshop.ship.cargo/1-full.webp' | relative_url }}" alt="Cargo ship (The Chop Shop), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/chopshop.ship.cargo/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/chopshop.ship.cargo/2-card.webp' | relative_url }}" alt="Cargo ship (The Chop Shop), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/chopshop.ship.cargo/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/chopshop.ship.cargo/3-card.webp' | relative_url }}" alt="Cargo ship (The Chop Shop), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Chop Shop&quot; (The Chop Shop).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-344.4349, -4062.832, 17.0)</code><button type="button" class="vcopy" data-copy="vector3(-344.4349, -4062.832, 17.0)" data-done="Copied" aria-label="Copy vector3(-344.4349, -4062.832, 17.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-356.93, -4086.84, 9.32, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-356.93, -4086.84, 9.32, 0.0)" data-done="Copied" aria-label="Copy vector4(-356.93, -4086.84, 9.32, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>chopshop.ship.cargo</code><button type="button" class="vcopy" data-copy="chopshop.ship.cargo" data-done="Copied" aria-label="Copy chopshop.ship.cargo" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('chopshop.ship.cargo', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('chopshop.ship.cargo', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('chopshop.ship.cargo', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['chopshop.ship.cargo'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('chopshop.ship.cargo', false)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2023_02</code> <span class="muted">The Chop Shop</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3095</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>200</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetChopShopCargoShipObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>m23_2_cargoship</code> <code>m23_2_cargoship_bridge</code>

- Notes: The bridge holds interior m23_2_dlc_int_ship (S1 MloName) at -399.4, -4119.9, 26.3.
- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_chopshop/cargoship</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Chop%20Shop%20cargo%20ship" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
