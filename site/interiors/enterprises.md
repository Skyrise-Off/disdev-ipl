---
title: "The Criminal Enterprises"
parent: "Interiors"
nav_order: 23
lang: "en"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Criminal Enterprises

<figure class="dd-banner"><img src="https://static.wikia.nocookie.net/gtawiki/images/d/de/TheCriminalEnterprises-GTAOe-Artwork.jpg/revision/latest/scale-to-width-down/960" alt="" width="960" height="270" decoding="async"><figcaption>Picture: GTA Wiki, article <a href="https://gta.fandom.com/wiki/GTA_Online:_The_Criminal_Enterprises" target="_blank" rel="noopener">GTA Online: The Criminal Enterprises</a> (CC BY-SA 3.0)</figcaption></figure>

DLC pack: <code>mpsum2</code> (The Criminal Enterprises). Minimum game build: <code>2699</code>.

<ul class="dd-pcards">
<li><a class="dd-pcard" href="#enterprises-fix-simeon"><span class="dd-pcard-body"><span class="dd-pcard-name">Simeon showroom update (Criminal Enterprises)</span><span class="dd-pcard-id">enterprises.fix.simeon</span></span></a></li>
<li><a class="dd-pcard" href="#enterprises-warehouse-vehicles"><span class="dd-pcard-body"><span class="dd-pcard-name">Vehicle warehouse (Criminal Enterprises)</span><span class="dd-pcard-id">enterprises.warehouse.vehicles</span></span></a></li>
<li><a class="dd-pcard" href="#enterprises-warehouse-main"><span class="dd-pcard-body"><span class="dd-pcard-name">Warehouse (Criminal Enterprises)</span><span class="dd-pcard-id">enterprises.warehouse.main</span></span></a></li>
</ul>

<h2 id="enterprises-fix-simeon">Simeon showroom update (Criminal Enterprises)</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum2</code> The Criminal Enterprises</span><span class="dd-pill">Minimum build <code>2699</code></span><span class="dd-pill dd-pill--warn">Not tested in game yet</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>enterprises.fix.simeon</code><button type="button" class="vcopy" data-copy="enterprises.fix.simeon" data-done="Copied" aria-label="Copy enterprises.fix.simeon" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Group</dt><dd><code>world</code></dd></div><div><dt>DLC pack</dt><dd><code>mpsum2</code> <span class="muted">The Criminal Enterprises</span></dd></div><div><dt>Minimum build</dt><dd><code>2699</code></dd></div><div><dt>Loaded by default</dt><dd>Yes</dd></div><div><dt>Can be switched off</dt><dd>Yes</dd></div><div><dt>Coordinates</dt><dd><span class="dd-code"><code>vector3(-50.2248, -1098.8325, 26.0497)</code><button type="button" class="vcopy" data-copy="vector3(-50.2248, -1098.8325, 26.0497)" data-done="Copied" aria-label="Copy vector3(-50.2248, -1098.8325, 26.0497)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Entry point</dt><dd><span class="dd-code"><code>vector4(-57.66, -1097.6, 26.42, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-57.66, -1097.6, 26.42, 0.0)" data-done="Copied" aria-label="Copy vector4(-57.66, -1097.6, 26.42, 0.0)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd></div><div><dt>Archetype</dt><dd><span class="muted">not recorded (no MLO check for this interior)</span></dd></div><div><dt>Radius</dt><dd><code>60</code></dd></div><div><dt>Checked in game</dt><dd><span class="muted">Not tested in game yet</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetCriminalEnterpriseSmeonFixObject</code></dd></div></dl>

**IPLs**

- Always loaded: <code>reh_simeonfix</code>

- Notes: Loaded on top of story.showroom.simeon (same interior). A PDM MLO replaces both: disable both ids (bob74 issue #184).
- Sources: <code>S1</code> <code>S6:bob74_ipl/gta_mpsum2/simeonfix</code>
- [Pictures on the GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=Simeon%20showroom%20update)

**Example**

```lua
-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetEnabled('enterprises.fix.simeon', false)
```

<hr>

<h2 id="enterprises-warehouse-vehicles">Vehicle warehouse (Criminal Enterprises)</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum2</code> The Criminal Enterprises</span><span class="dd-pill">Minimum build <code>2699</code></span><span class="dd-pill">Variants 1</span><span class="dd-pill">Options 1</span><span class="dd-pill dd-pill--warn">Not tested in game yet</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>enterprises.warehouse.vehicles</code><button type="button" class="vcopy" data-copy="enterprises.warehouse.vehicles" data-done="Copied" aria-label="Copy enterprises.warehouse.vehicles" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Group</dt><dd><code>online</code></dd></div><div><dt>DLC pack</dt><dd><code>mpsum2</code> <span class="muted">The Criminal Enterprises</span></dd></div><div><dt>Minimum build</dt><dd><code>2699</code></dd></div><div><dt>Loaded by default</dt><dd>Yes</dd></div><div><dt>Can be switched off</dt><dd>Yes</dd></div><div><dt>Coordinates</dt><dd><span class="dd-code"><code>vector3(800.137, -3001.4297, -65.1407)</code><button type="button" class="vcopy" data-copy="vector3(800.137, -3001.4297, -65.1407)" data-done="Copied" aria-label="Copy vector3(800.137, -3001.4297, -65.1407)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Entry point</dt><dd><span class="dd-code"><code>vector4(813.92, -3001.28, -69.0, 84.8)</code><button type="button" class="vcopy" data-copy="vector4(813.92, -3001.28, -69.0, 84.8)" data-done="Copied" aria-label="Copy vector4(813.92, -3001.28, -69.0, 84.8)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd></div><div><dt>Archetype</dt><dd><code>reh_dlc_int_03_sum2</code></dd></div><div><dt>Radius</dt><dd><code>80</code></dd></div><div><dt>Checked in game</dt><dd><span class="muted">Not tested in game yet</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetCriminalEnterpriseVehicleWarehouseObject</code></dd></div></dl>

**IPLs**

- Always loaded: <code>reh_int_placement_sum2_interior_0_dlc_int_03_sum2_milo_</code>

**Tint**: <code>entity_set_tint_options</code> (value 0 to 4, default 1)

**Variants**

| Group | Values | Entity sets |
|---|---|---|
| <code>lights</code> | <code>1</code> <span class="dd-tag">default</span> | <code>entity_set_light_option_1</code> |
|  | <code>2</code> | <code>entity_set_light_option_2</code> |
|  | <code>3</code> | <code>entity_set_light_option_3</code> |

**Options**

| Option | Loaded by default | Entity sets |
|---|---|---|
| <code>office</code> | Yes | <code>entity_set_office</code> |

- Notes: S5: the game turns on one light option at a time (never the three together as bob74 does), entity_set_office from the first upgrade, and entity_set_tint_options with tint 1 to 4.
- Sources: <code>S2</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/gta_mpsum2/vehicle_warehouse</code>
- [Pictures on the GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=Vehicle%20warehouse)

**Example**

```lua
-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { tint = 1, variants = { lights = '1' }, options = { office = false } })

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('enterprises.warehouse.vehicles', function(interior)
end)
```

<hr>

<h2 id="enterprises-warehouse-main">Warehouse (Criminal Enterprises)</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum2</code> The Criminal Enterprises</span><span class="dd-pill">Minimum build <code>2699</code></span><span class="dd-pill">Styles 5</span><span class="dd-pill dd-pill--warn">Not tested in game yet</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>enterprises.warehouse.main</code><button type="button" class="vcopy" data-copy="enterprises.warehouse.main" data-done="Copied" aria-label="Copy enterprises.warehouse.main" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Group</dt><dd><code>online</code></dd></div><div><dt>DLC pack</dt><dd><code>mpsum2</code> <span class="muted">The Criminal Enterprises</span></dd></div><div><dt>Minimum build</dt><dd><code>2699</code></dd></div><div><dt>Loaded by default</dt><dd>Yes</dd></div><div><dt>Can be switched off</dt><dd>Yes</dd></div><div><dt>Coordinates</dt><dd><span class="dd-code"><code>vector3(849.1047, -3000.209, -45.9744)</code><button type="button" class="vcopy" data-copy="vector3(849.1047, -3000.209, -45.9744)" data-done="Copied" aria-label="Copy vector3(849.1047, -3000.209, -45.9744)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Entry point</dt><dd><span class="dd-code"><code>vector4(844.68, -3004.97, -44.4, 91.5)</code><button type="button" class="vcopy" data-copy="vector4(844.68, -3004.97, -44.4, 91.5)" data-done="Copied" aria-label="Copy vector4(844.68, -3004.97, -44.4, 91.5)" title="Copy"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">candidate point from the game files, not measured in game yet</span></dd></div><div><dt>Archetype</dt><dd><code>reh_dlc_int_04_sum2</code></dd></div><div><dt>Radius</dt><dd><code>80</code></dd></div><div><dt>Checked in game</dt><dd><span class="muted">Not tested in game yet</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetCriminalEnterpriseWarehouseObject</code></dd></div></dl>

**IPLs**

- Always loaded: <code>reh_int_placement_sum2_interior_1_dlc_int_04_sum2_milo_</code>

**Styles**

| Style | Entity sets |
|---|---|
| <code>style1</code> | <code>entity_set_style_1</code> |
| <code>style2</code> | <code>entity_set_style_2</code> |
| <code>style3</code> | <code>entity_set_style_3</code> |
| <code>style4</code> | <code>entity_set_style_4</code> |
| <code>style5</code> <span class="dd-tag">default</span> | <code>entity_set_style_5</code> |

- Sources: <code>S2</code> <code>S6:bob74_ipl/gta_mpsum2/warehouse</code>
- [Pictures on the GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=Warehouse)

**Example**

```lua
-- server: same choices for every player, kept after a restart
exports['disdev-ipl']:SetStyle('enterprises.warehouse.main', { style = 'style5' })

-- client: place your own objects once the interior is ready
exports['disdev-ipl']:OnReady('enterprises.warehouse.main', function(interior)
end)
```
