---
title: "Meth lab (Los Santos Tuners)"
parent: "Los Santos Tuners"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/tuner.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Meth lab (Los Santos Tuners)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/tuner.methlab.main/1-full.webp' | relative_url }}" alt="Meth lab (Los Santos Tuners), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/tuner.methlab.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/tuner.methlab.main/2-card.webp' | relative_url }}" alt="Meth lab (Los Santos Tuners), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/tuner.methlab.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/tuner.methlab.main/3-card.webp' | relative_url }}" alt="Meth lab (Los Santos Tuners), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Los Santos Tuners&quot; (Los Santos Tuners).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(981.9999, -143.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(981.9999, -143.0, -50.0)" data-done="Copied" aria-label="Copy vector3(981.9999, -143.0, -50.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(981.9999, -143.0, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(981.9999, -143.0, -50.0, 0.0)" data-done="Copied" aria-label="Copy vector4(981.9999, -143.0, -50.0, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>tuner.methlab.main</code><button type="button" class="vcopy" data-copy="tuner.methlab.main" data-done="Copied" aria-label="Copy tuner.methlab.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('tuner.methlab.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('tuner.methlab.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('tuner.methlab.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Tint

value 0 to 3, default 3

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.methlab.main', { tint = 3 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.methlab.main', { tint = 3 })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.methlab.main', { tint = 3 })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Walls | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.methlab.main', { options = { walls = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.methlab.main', { options = { walls = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.methlab.main', { options = { walls = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['tuner.methlab.main'] = {
    tint = 3, -- Tint: 0-3
    options = {
        walls = true, -- Walls
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('tuner.methlab.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('tuner.methlab.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mptuner</code> <span class="muted">Los Santos Tuners</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2372</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>tr_tuner_methlab_1</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetTunerMethLabObject</code></dd> </div></dl>

**IPLs**

- Room loaded by the game (removed when switched off): <code>tr_int_placement_tr_interior_2_tuner_methlab_1_milo_</code>

**Tint**: <code>tintable_walls</code> (value 0 to 3, default 3)

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>walls</code> | Yes | <code>tintable_walls</code> |

- Notes: S5: the game names the set tintable_walls (not entity_set_tintable_walls as in bob74), activates it and sets its tint from mission data, or deactivates it when there is no tint. The tint index comes from mission data (no range in the script); in game on 13/12/2026, every value above 3 looked like 3, so the range is 0 to 3. No purchase website offers this lab (it is a mission location of the Los Santos Tuners contracts), so there is no S8 list to mirror: the 4 tints are what the game shows.
- Sources: <code>S2</code> <code>S5:fm_mission_controller_2020</code> <code>S6:bob74_ipl/dlc_tuner/methlab</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Tuners%20meth%20lab" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
