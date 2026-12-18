---
title: "LS Car Meet"
parent: "Los Santos Tuners"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/tuner.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# LS Car Meet

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/tuner.carmeet.main/1-full.webp' | relative_url }}" alt="LS Car Meet, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/tuner.carmeet.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/tuner.carmeet.main/2-card.webp' | relative_url }}" alt="LS Car Meet, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/tuner.carmeet.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/tuner.carmeet.main/3-card.webp' | relative_url }}" alt="LS Car Meet, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;Los Santos Tuners&quot; (Los Santos Tuners).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(-2000.0, 1113.211, -25.3624)</code><button type="button" class="vcopy" data-copy="vector3(-2000.0, 1113.211, -25.3624)" data-done="Copied" aria-label="Copy vector3(-2000.0, 1113.211, -25.3624)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(-2000.0, 1113.211, -25.3624, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-2000.0, 1113.211, -25.3624, 0.0)" data-done="Copied" aria-label="Copy vector4(-2000.0, 1113.211, -25.3624, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">not recorded yet: this vector4 uses heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>tuner.carmeet.main</code><button type="button" class="vcopy" data-copy="tuner.carmeet.main" data-done="Copied" aria-label="Copy tuner.carmeet.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('tuner.carmeet.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('tuner.carmeet.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('tuner.carmeet.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Variants

**Meet lights**

<div class="dd-values"><span class="dd-value is-default">Normal <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { variants = { meetlights = 'normal' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { variants = { meetlights = 'normal' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Cheap<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { variants = { meetlights = 'cheap' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { variants = { meetlights = 'cheap' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Test track lights**

<div class="dd-values"><span class="dd-value is-default">Normal <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { variants = { testlights = 'normal' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { variants = { testlights = 'normal' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Cheap<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { variants = { testlights = 'cheap' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { variants = { testlights = 'cheap' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| Meet crowd | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { meetcrew = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { meetcrew = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { meetcrew = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Player area | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { player = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { player = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { player = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Test track crowd | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { testcrew = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { testcrew = true } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { testcrew = true } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Time trial | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { timetrial = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { timetrial = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('tuner.carmeet.main', { options = { timetrial = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['tuner.carmeet.main'] = {
    variants = {
        meetlights = 'normal', -- Meet lights: Normal / Cheap
        testlights = 'normal', -- Test track lights: Normal / Cheap
    },
    options = {
        meetcrew = true, -- Meet crowd
        player = true, -- Player area
        testcrew = false, -- Test track crowd
        timetrial = true, -- Time trial
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('tuner.carmeet.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('tuner.carmeet.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mptuner</code> <span class="muted">Los Santos Tuners</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2372</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>tr_tuner_car_meet</code></dd> </div><div><dt>Radius</dt> <dd><code>150</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetTunerMeetupObject</code></dd> </div></dl>

**IPLs**

- Always loaded: <code>tr_tuner_meetup</code> <code>tr_tuner_race_line</code>
- Room loaded by the game (removed when switched off): <code>tr_int_placement_tr_interior_1_tuner_car_meet_milo_</code>

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>meetlights</code> | <code>normal</code> <span class="dd-tag">default</span> | <code>entity_set_meet_lights</code> |
|  | <code>cheap</code> | <code>entity_set_meet_lights_cheap</code> |
| <code>testlights</code> | <code>normal</code> <span class="dd-tag">default</span> | <code>entity_set_test_lights</code> |
|  | <code>cheap</code> | <code>entity_set_test_lights_cheap</code> |

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>meetcrew</code> | Yes | <code>entity_set_meet_crew</code> |
| <code>player</code> | Yes | <code>entity_set_player</code> |
| <code>testcrew</code> | No | <code>entity_set_test_crew</code> |
| <code>timetrial</code> | Yes | <code>entity_set_time_trial</code> |

- Sources: <code>S1</code> <code>S2</code> <code>S6:bob74_ipl/dlc_tuner/meetup</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=LS%20Car%20Meet" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
