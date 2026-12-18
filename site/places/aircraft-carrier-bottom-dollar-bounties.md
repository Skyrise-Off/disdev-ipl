---
title: "Aircraft carrier (Bottom Dollar Bounties)"
parent: "Bottom Dollar Bounties"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/bounties.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Aircraft carrier (Bottom Dollar Bounties)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/bounties.carrier.main/1-full.webp' | relative_url }}" alt="Aircraft carrier (Bottom Dollar Bounties), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/bounties.carrier.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/bounties.carrier.main/2-card.webp' | relative_url }}" alt="Aircraft carrier (Bottom Dollar Bounties), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/bounties.carrier.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/bounties.carrier.main/3-card.webp' | relative_url }}" alt="Aircraft carrier (Bottom Dollar Bounties), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Bottom Dollar Bounties&quot; (Bottom Dollar Bounties).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-3208.03, 3954.54, 14.0)</code><button type="button" class="vcopy" data-copy="vector3(-3208.03, 3954.54, 14.0)" data-done="Copied" aria-label="Copy vector3(-3208.03, 3954.54, 14.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-3233.3, 3959.8, 7.1, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-3233.3, 3959.8, 7.1, 0.0)" data-done="Copied" aria-label="Copy vector4(-3233.3, 3959.8, 7.1, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>bounties.carrier.main</code><button type="button" class="vcopy" data-copy="bounties.carrier.main" data-done="Copied" aria-label="Copy bounties.carrier.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

There is nothing to adjust here except turning it on or off.

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('bounties.carrier.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('bounties.carrier.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('bounties.carrier.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['bounties.carrier.main'] = {
    -- nothing to choose here, only on or off
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('bounties.carrier.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2024_01</code> <span class="muted">Bottom Dollar Bounties</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3258</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>300</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetSummerCarrierObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>m24_1_carrier</code> <code>m24_1_carrier_int1</code> <code>m24_1_carrier_int2</code> <code>m24_1_carrier_int3</code> <code>m24_1_carrier_int4</code> <code>m24_1_carrier_int5</code> <code>m24_1_carrier_int6</code> <code>m24_1_carrier_ladders</code>

- Notes: Six interiors (m24_1_int_mph_carrierhang1-3, carrierupper, carriercontrol1-2, S1 MloName); no entity set managed.
- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_bounties/carrier</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20carrier" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
