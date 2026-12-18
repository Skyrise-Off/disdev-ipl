---
title: "Garment factory (hacker basement)"
parent: "Agents of Sabotage"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/sabotage.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Garment factory (hacker basement)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/sabotage.factory.main/1-full.webp' | relative_url }}" alt="Garment factory (hacker basement), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/sabotage.factory.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/sabotage.factory.main/2-card.webp' | relative_url }}" alt="Garment factory (hacker basement), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/sabotage.factory.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/sabotage.factory.main/3-card.webp' | relative_url }}" alt="Garment factory (hacker basement), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Agents of Sabotage&quot; (Agents of Sabotage).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(752.31, -997.24, -47.0)</code><button type="button" class="vcopy" data-copy="vector3(752.31, -997.24, -47.0)" data-done="Copied" aria-label="Copy vector3(752.31, -997.24, -47.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(745.8, -993.12, -46.38, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(745.8, -993.12, -46.38, 0.0)" data-done="Copied" aria-label="Copy vector4(745.8, -993.12, -46.38, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>sabotage.factory.main</code><button type="button" class="vcopy" data-copy="sabotage.factory.main" data-done="Copied" aria-label="Copy sabotage.factory.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.factory.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.factory.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('sabotage.factory.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

<details markdown="1">
<summary>Options (15)</summary>

| Option | Loaded by default | Line to copy |
|---|---|---|
| Egg trophy | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_egg = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_egg = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_egg = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Idol trophy 1 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_idol_01 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_idol_01 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_idol_01 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Idol trophy 2 | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_idol_02 = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_idol_02 = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_idol_02 = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Scarab trophy | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_scarab = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_scarab = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_scarab = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Whistle drive | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_whistle = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_whistle = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_whistle = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cargo trophy | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_cargo = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_cargo = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { trophy_cargo = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Sonar | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { sonar = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { sonar = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { sonar = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Malware drive | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { malware = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { malware = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { malware = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| RC controller | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { rccontroller = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { rccontroller = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { rccontroller = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thermal charges | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { thermal = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { thermal = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { thermal = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Smart key | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { smartkey = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { smartkey = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { smartkey = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drone | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { drone = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { drone = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { drone = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| EMP | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { emp = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { emp = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { emp = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Body armor | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { armor = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { armor = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { armor = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Keycard | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { keycard = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { keycard = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('sabotage.factory.main', { options = { keycard = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['sabotage.factory.main'] = {
    options = {
        trophy_egg = false, -- Egg trophy
        trophy_idol_01 = true, -- Idol trophy 1
        trophy_idol_02 = true, -- Idol trophy 2
        trophy_scarab = false, -- Scarab trophy
        trophy_whistle = false, -- Whistle drive
        trophy_cargo = false, -- Cargo trophy
        sonar = true, -- Sonar
        malware = true, -- Malware drive
        rccontroller = false, -- RC controller
        thermal = false, -- Thermal charges
        smartkey = false, -- Smart key
        drone = false, -- Drone
        emp = false, -- EMP
        armor = true, -- Body armor
        keycard = false, -- Keycard
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('sabotage.factory.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('sabotage.factory.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd> </div><div><dt>Minimum build</dt> <dd><code>3407</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>m24_2_int_hacker_basement</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetAgentsFactory</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>m24_2_garment_factory</code>
- Room loaded by the game (removed when switched off): <code>m24_2_int_placement_interior_int_hacker_basement_milo_</code>

<details markdown="1">
<summary>Options (15)</summary>

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>trophy_egg</code> | No | <code>set_pent_rob_egg</code> |
| <code>trophy_idol_01</code> | Yes | <code>set_pent_rob_idol_01</code> |
| <code>trophy_idol_02</code> | Yes | <code>set_pent_rob_idol_02</code> |
| <code>trophy_scarab</code> | No | <code>set_zanc_scarab</code> |
| <code>trophy_whistle</code> | No | <code>set_whistle_drive</code> |
| <code>trophy_cargo</code> | No | <code>set_cargo</code> |
| <code>sonar</code> | Yes | <code>set_sonar</code> |
| <code>malware</code> | Yes | <code>set_malware_drive</code> |
| <code>rccontroller</code> | No | <code>set_rc_controller</code> |
| <code>thermal</code> | No | <code>set_thermal</code> |
| <code>smartkey</code> | No | <code>set_smartkey</code> |
| <code>drone</code> | No | <code>set_pent_drone</code> |
| <code>emp</code> | No | <code>set_pent_emp</code> |
| <code>armor</code> | Yes | <code>set_zanc_armor</code> |
| <code>keycard</code> | No | <code>set_zanc_keycard</code> |

</details>

- Notes: S1 also has m24_2_garment_factory_door (718.08, -975.45, 25.50), not loaded by bob74.
- Sources: <code>S2</code> <code>S1</code> <code>S6:bob74_ipl/dlc_agents/factory</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Garment%20factory" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
