---
title: "UFOs (hippie camp, Mount Chiliad, Fort Zancudo)"
parent: "Base game world"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/world.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# UFOs (hippie camp, Mount Chiliad, Fort Zancudo)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.event.ufo/1-full.webp' | relative_url }}" alt="UFOs (hippie camp, Mount Chiliad, Fort Zancudo), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.event.ufo/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.event.ufo/2-card.webp' | relative_url }}" alt="UFOs (hippie camp, Mount Chiliad, Fort Zancudo), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.event.ufo/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.event.ufo/3-card.webp' | relative_url }}" alt="UFOs (hippie camp, Mount Chiliad, Fort Zancudo), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Base game&quot; (Base game world).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(2490.48, 3774.84, 2414.04)</code><button type="button" class="vcopy" data-copy="vector3(2490.48, 3774.84, 2414.04)" data-done="Copied" aria-label="Copy vector3(2490.48, 3774.84, 2414.04)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(2490.48, 3774.84, 2414.04, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2490.48, 3774.84, 2414.04, 0.0)" data-done="Copied" aria-label="Copy vector4(2490.48, 3774.84, 2414.04, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.event.ufo</code><button type="button" class="vcopy" data-copy="world.event.ufo" data-done="Copied" aria-label="Copy world.event.ufo" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: No.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.event.ufo', true)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.event.ufo', true)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('world.event.ufo', true)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Hippie camp | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { hippie = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { hippie = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { hippie = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Mount Chiliad | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { chiliad = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { chiliad = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { chiliad = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Fort Zancudo | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { zancudo = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { zancudo = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('world.event.ufo', { options = { zancudo = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['world.event.ufo'] = {
    options = {
        hippie = true, -- Hippie camp
        chiliad = true, -- Mount Chiliad
        zancudo = true, -- Fort Zancudo
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('world.event.ufo', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>world</code></dd> </div><div><dt>DLC pack</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1</code></dd> </div><div><dt>Loaded by default</dt> <dd>No</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetUFOObject</code></dd> </div></dl>

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>hippie</code> | Yes | IPLs: <code>ufo</code> |
| <code>chiliad</code> | Yes | IPLs: <code>ufo_eye</code> |
| <code>zancudo</code> | Yes | IPLs: <code>ufo_lod</code> |

- Notes: The whole entry is off by default; its options choose which UFO shows once enabled.
- Sources: <code>S1</code> <code>S6:bob74_ipl/gtav/ufo</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=UFOs" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
