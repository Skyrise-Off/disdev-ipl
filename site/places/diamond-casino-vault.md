---
title: "Diamond Casino vault"
parent: "The Diamond Casino Heist"
grand_parent: "Places"
nav_exclude: true
nav_url: "/interiors/casinoheist.html"
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Diamond Casino vault

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casinoheist.vault.main/1-full.webp' | relative_url }}" alt="Diamond Casino vault, screenshot taken in the game" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casinoheist.vault.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.vault.main/2-card.webp' | relative_url }}" alt="Diamond Casino vault, view 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/casinoheist.vault.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.vault.main/3-card.webp' | relative_url }}" alt="Diamond Casino vault, view 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Game screenshots by DisDev. Game content © Rockstar Games / Take-Two Interactive. These pictures are not under the MIT License.</figcaption></figure>

<p class="dd-place-sentence">Part of &quot;The Diamond Casino Heist&quot; (The Diamond Casino Heist).</p>

<p class="dd-warn-small">Not tested in game yet. The data comes from the game files and from bob74_ipl: try it on a test server first.</p>

## Where it is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinates</dt> <dd><span class="dd-code"><code>vector3(2488.3, -267.4, -70.6)</code><button type="button" class="vcopy" data-copy="vector3(2488.3, -267.4, -70.6)" data-done="Copied" aria-label="Copy vector3(2488.3, -267.4, -70.6)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Entry point</dt> <dd><span class="dd-code"><code>vector4(2516.765, -238.056, -70.737, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2516.765, -238.056, -70.737, 0.0)" data-done="Copied" aria-label="Copy vector4(2516.765, -238.056, -70.737, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casinoheist.vault.main</code><button type="button" class="vcopy" data-copy="casinoheist.vault.main" data-done="Copied" aria-label="Copy casinoheist.vault.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## What you can change {#change}

### Turn it on or off

Loaded by default: Yes.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casinoheist.vault.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casinoheist.vault.main', false)" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetEnabled('casinoheist.vault.main', false)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Each button copies one complete line that works on its own (server script, same choices as config.lua). The complete example below groups everything.

### Variants

**door**

<div class="dd-values"><span class="dd-value is-default">Closed <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { door = 'closed' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { door = 'closed' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Broken<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { door = 'broken' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { door = 'broken' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Primary target**

<div class="dd-values"><span class="dd-value is-default">cash1 <span class="dd-tag">default</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'cash1' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'cash1' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">cash2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'cash2' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'cash2' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">gold1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'gold1' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'gold1' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">gold2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'gold2' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'gold2' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Artwork 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'art1' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'art1' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Artwork 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'art2' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'art2' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">diamonds1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'diamonds1' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'diamonds1' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">diamonds2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'diamonds2' } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { variants = { loot = 'diamonds2' } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

| Option | Loaded by default | Line to copy |
|---|---|---|
| dressing | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { options = { dressing = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { options = { dressing = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { options = { dressing = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| lockboxes | Yes | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { options = { lockboxes = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { options = { lockboxes = false } })" data-done="Copied" aria-label="Copy exports['disdev-ipl']:SetStyle('casinoheist.vault.main', { options = { lockboxes = false } })" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Complete example {#example}

```lua
-- config.lua: your choices, applied at every start
Config.Interiors['casinoheist.vault.main'] = {
    variants = {
        door = 'closed', -- door: Closed / Broken
        loot = 'cash1', -- Primary target: 8 values
    },
    options = {
        dressing = true, -- dressing
        lockboxes = true, -- lockboxes
    },
}

-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('casinoheist.vault.main', false)

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('casinoheist.vault.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technical details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Group</dt> <dd><code>online</code></dd> </div><div><dt>DLC pack</dt> <dd><code>mpheist3</code> <span class="muted">The Diamond Casino Heist</span></dd> </div><div><dt>Minimum build</dt> <dd><code>2060</code></dd> </div><div><dt>Loaded by default</dt> <dd>Yes</dd> </div><div><dt>Can be switched off</dt> <dd>Yes</dd> </div><div><dt>Archetype</dt> <dd><code>ch_dlc_casino_vault</code></dd> </div><div><dt>Radius</dt> <dd><code>80</code></dd> </div><div><dt>Checked in game</dt> <dd><span class="muted">Not tested in game yet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDiamondCasinoObject</code></dd> </div></dl>

**IPLs**

- Room loaded by the game (removed when switched off): <code>ch_int_placement_ch_interior_6_dlc_casino_vault_milo_</code>

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>door</code> | <code>closed</code> <span class="dd-tag">default</span> | <code>Set_Vault_Door</code> |
|  | <code>broken</code> | <code>Set_Vault_Door_Broken</code> |
| <code>loot</code> | <code>cash1</code> <span class="dd-tag">default</span> | <code>Set_vault_cash_01</code> |
|  | <code>cash2</code> | <code>Set_vault_cash_02</code> |
|  | <code>gold1</code> | <code>Set_vault_gold_01</code> |
|  | <code>gold2</code> | <code>Set_vault_gold_02</code> |
|  | <code>art1</code> | <code>Set_vault_art_01</code> |
|  | <code>art2</code> | <code>Set_vault_art_02</code> |
|  | <code>diamonds1</code> | <code>Set_vault_diamonds_01</code> |
|  | <code>diamonds2</code> | <code>Set_vault_diamonds_02</code> |

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>dressing</code> | Yes | <code>Set_Vault_Dressing</code> |
| <code>lockboxes</code> | Yes | <code>set_vault_lock_boxes1</code> |

- Special behaviour: <code>hideModel:ch_prop_ch_vault_wall_damage@2504.961,-240.3102,-70.07</code>
- Notes: Not in bob74 (only its coordinates in dlc_casino/casino.lua: vault and vault lobby). coords and archetype as the heist finale finds the vault (S5 fm_mission_controller: GET_INTERIOR_AT_COORDS_WITH_TYPE, ch_DLC_Casino_Vault); entry = bob74 vault point. S5 gb_casino_heist (scoping) shows Set_Vault_Door, set_vault_dressing and one loot set: cash, gold, art or diamonds, _01 or _02 (two layouts), never two at once. S5 fm_mission_controller: the closed door hides the damaged wall model ch_prop_ch_vault_wall_damage (CREATE_MODEL_HIDE, 25 m) and the cleanup switches Set_Vault_Door, Set_Vault_Door_Broken and set_vault_lock_boxes1 off. The hidden wall damage stays hidden with the broken door here (the engine hides a model for the whole place, not per value). Not added: Set_Spawn_Group1/2 (loot spawn points of the finale).
- Sources: <code>S2</code> <code>S5:gb_casino_heist</code> <code>S5:fm_mission_controller</code> <code>S6:bob74_ipl/dlc_casino/casino</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20vault" target="_blank" rel="noopener">Pictures on the GTA Wiki</a>

</details>
