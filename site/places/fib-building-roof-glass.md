---
title: "FIB building roof (glass)"
parent: "Base game world"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/world.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FIB building roof (glass)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.fibatrium/1-full.webp' | relative_url }}" alt="FIB building roof (glass), screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.fibatrium/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.fibatrium/2-card.webp' | relative_url }}" alt="FIB building roof (glass), view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.fibatrium/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.fibatrium/3-card.webp' | relative_url }}" alt="FIB building roof (glass), view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Base game&quot; (Base game world).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(136.1795, -750.701, 262.0516)</code><button type="button" class="vcopy" data-copy="vector3(136.1795, -750.701, 262.0516)" data-done="Copied" aria-label="Copy vector3(136.1795, -750.701, 262.0516)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(135.73, -749.22, 258.15, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(135.73, -749.22, 258.15, 0.0)" data-done="Copied" aria-label="Copy vector4(135.73, -749.22, 258.15, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.fibatrium</code><button type="button" class="vcopy" data-copy="world.fix.fibatrium" data-done="Copied" aria-label="Copy world.fix.fibatrium" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.fibatrium', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.fibatrium', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('world.fix.fibatrium', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Variants

**Glass pane**

<div class="dd-values"><span class="dd-value">static<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.fix.fibatrium', { variants = { glass = 'static' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('world.fix.fibatrium', { variants = { glass = 'static' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">mission <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.fix.fibatrium', { variants = { glass = 'mission' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('world.fix.fibatrium', { variants = { glass = 'mission' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['world.fix.fibatrium'] = {
    variants = {
        glass = 'mission', -- Glass pane: static / mission
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('world.fix.fibatrium', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('world.fix.fibatrium', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>world</code></dd> </div><div><dt>DLC pack</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimum build</dt> <dd><code>1</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">not recorded (no MLO check for this interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">loaded by bob74_ipl without export (gtav/base.lua)</span></dd> </div></dl>

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>glass</code> | <code>static</code> | IPLs: <code>atriumglstatic</code> |
|  | <code>mission</code> <span class="dd-tag">default</span> | IPLs: <code>atriumglmission</code> |

- Notes: bob74 (gtav/base.lua, 'FIB Roof') loads atriumglmission: kept as the default. S5 agency_heist3a (world state 195 at 136.18, -750.70, 262.05): atriumglstatic, atriumglmission, atriumglcut are the three states of the atrium roof; atriumglcut is the cutscene state (not added).
- Sources: <code>S1</code> <code>S5:agency_heist3a</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=FIB%20building%20roof" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
