---
title: "The Criminal Enterprises"
parent: "Intérieurs"
nav_order: 23
permalink: "/fr/interiors/enterprises.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Criminal Enterprises

<figure class="dd-banner"><img src="https://static.wikia.nocookie.net/gtawiki/images/d/de/TheCriminalEnterprises-GTAOe-Artwork.jpg/revision/latest/scale-to-width-down/960" alt="" width="960" height="270" decoding="async"><figcaption>Image : GTA Wiki, article <a href="https://gta.fandom.com/wiki/GTA_Online:_The_Criminal_Enterprises" target="_blank" rel="noopener">GTA Online: The Criminal Enterprises</a> (CC BY-SA 3.0)</figcaption></figure>

Pack DLC : <code>mpsum2</code> (The Criminal Enterprises). Build du jeu minimum : <code>2699</code>.

<ul class="dd-pcards">
<li><a class="dd-pcard" href="#enterprises-fix-simeon"><span class="dd-pcard-body"><span class="dd-pcard-name">Simeon showroom update (Criminal Enterprises)</span><span class="dd-pcard-id">enterprises.fix.simeon</span></span></a></li>
<li><a class="dd-pcard" href="#enterprises-warehouse-vehicles"><span class="dd-pcard-body"><span class="dd-pcard-name">Vehicle warehouse (Criminal Enterprises)</span><span class="dd-pcard-id">enterprises.warehouse.vehicles</span></span></a></li>
<li><a class="dd-pcard" href="#enterprises-warehouse-main"><span class="dd-pcard-body"><span class="dd-pcard-name">Warehouse (Criminal Enterprises)</span><span class="dd-pcard-id">enterprises.warehouse.main</span></span></a></li>
</ul>

<h2 id="enterprises-fix-simeon">Simeon showroom update (Criminal Enterprises)</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum2</code> The Criminal Enterprises</span><span class="dd-pill">Build minimum <code>2699</code></span><span class="dd-pill dd-pill--warn">Pas encore testé en jeu</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>enterprises.fix.simeon</code><button type="button" class="vcopy" data-copy="enterprises.fix.simeon" data-done="Copié" aria-label="Copier enterprises.fix.simeon" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Groupe</dt><dd><code>world</code></dd></div><div><dt>Pack DLC</dt><dd><code>mpsum2</code> <span class="muted">The Criminal Enterprises</span></dd></div><div><dt>Build minimum</dt><dd><code>2699</code></dd></div><div><dt>Chargé par défaut</dt><dd>Oui</dd></div><div><dt>Désactivable</dt><dd>Oui</dd></div><div><dt>Coordonnées</dt><dd><span class="dd-code"><code>vector3(-50.2248, -1098.8325, 26.0497)</code><button type="button" class="vcopy" data-copy="vector3(-50.2248, -1098.8325, 26.0497)" data-done="Copié" aria-label="Copier vector3(-50.2248, -1098.8325, 26.0497)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Point d'entrée</dt><dd><span class="dd-code"><code>vector4(-57.66, -1097.6, 26.42, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-57.66, -1097.6, 26.42, 0.0)" data-done="Copié" aria-label="Copier vector4(-57.66, -1097.6, 26.42, 0.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">point candidat tiré des fichiers du jeu, pas encore mesuré en jeu</span></dd></div><div><dt>Archétype</dt><dd><span class="muted">non enregistré (pas de contrôle MLO pour cet intérieur)</span></dd></div><div><dt>Rayon</dt><dd><code>60</code></dd></div><div><dt>Vérifié en jeu</dt><dd><span class="muted">Pas encore testé en jeu</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetCriminalEnterpriseSmeonFixObject</code></dd></div></dl>

**IPL**

- Toujours chargés: <code>reh_simeonfix</code>

- Notes: Loaded on top of story.showroom.simeon (same interior). A PDM MLO replaces both: disable both ids (bob74 issue #184).
- Sources: <code>S1</code> <code>S6:bob74_ipl/gta_mpsum2/simeonfix</code>
- [Images sur le GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=Simeon%20showroom%20update)

**Exemple**

```lua
-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
exports['disdev-ipl']:SetEnabled('enterprises.fix.simeon', false)
```

<hr>

<h2 id="enterprises-warehouse-vehicles">Vehicle warehouse (Criminal Enterprises)</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum2</code> The Criminal Enterprises</span><span class="dd-pill">Build minimum <code>2699</code></span><span class="dd-pill">Variantes 1</span><span class="dd-pill">Options 1</span><span class="dd-pill dd-pill--warn">Pas encore testé en jeu</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>enterprises.warehouse.vehicles</code><button type="button" class="vcopy" data-copy="enterprises.warehouse.vehicles" data-done="Copié" aria-label="Copier enterprises.warehouse.vehicles" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Groupe</dt><dd><code>online</code></dd></div><div><dt>Pack DLC</dt><dd><code>mpsum2</code> <span class="muted">The Criminal Enterprises</span></dd></div><div><dt>Build minimum</dt><dd><code>2699</code></dd></div><div><dt>Chargé par défaut</dt><dd>Oui</dd></div><div><dt>Désactivable</dt><dd>Oui</dd></div><div><dt>Coordonnées</dt><dd><span class="dd-code"><code>vector3(800.137, -3001.4297, -65.1407)</code><button type="button" class="vcopy" data-copy="vector3(800.137, -3001.4297, -65.1407)" data-done="Copié" aria-label="Copier vector3(800.137, -3001.4297, -65.1407)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Point d'entrée</dt><dd><span class="dd-code"><code>vector4(813.92, -3001.28, -69.0, 84.8)</code><button type="button" class="vcopy" data-copy="vector4(813.92, -3001.28, -69.0, 84.8)" data-done="Copié" aria-label="Copier vector4(813.92, -3001.28, -69.0, 84.8)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">point candidat tiré des fichiers du jeu, pas encore mesuré en jeu</span></dd></div><div><dt>Archétype</dt><dd><code>reh_dlc_int_03_sum2</code></dd></div><div><dt>Rayon</dt><dd><code>80</code></dd></div><div><dt>Vérifié en jeu</dt><dd><span class="muted">Pas encore testé en jeu</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetCriminalEnterpriseVehicleWarehouseObject</code></dd></div></dl>

**IPL**

- Toujours chargés: <code>reh_int_placement_sum2_interior_0_dlc_int_03_sum2_milo_</code>

**Teinte**: <code>entity_set_tint_options</code> (valeur de 0 à 4, par défaut 1)

**Variantes**

| Groupe | Valeurs | Entity sets |
|---|---|---|
| <code>lights</code> | <code>1</code> <span class="dd-tag">par défaut</span> | <code>entity_set_light_option_1</code> |
|  | <code>2</code> | <code>entity_set_light_option_2</code> |
|  | <code>3</code> | <code>entity_set_light_option_3</code> |

**Options**

| Option | Chargé par défaut | Entity sets |
|---|---|---|
| <code>office</code> | Oui | <code>entity_set_office</code> |

- Notes: S5: the game turns on one light option at a time (never the three together as bob74 does), entity_set_office from the first upgrade, and entity_set_tint_options with tint 1 to 4.
- Sources: <code>S2</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/gta_mpsum2/vehicle_warehouse</code>
- [Images sur le GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=Vehicle%20warehouse)

**Exemple**

```lua
-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
exports['disdev-ipl']:SetStyle('enterprises.warehouse.vehicles', { tint = 1, variants = { lights = '1' }, options = { office = false } })

-- client : placez vos propres objets une fois l'intérieur prêt
exports['disdev-ipl']:OnReady('enterprises.warehouse.vehicles', function(interior)
end)
```

<hr>

<h2 id="enterprises-warehouse-main">Warehouse (Criminal Enterprises)</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum2</code> The Criminal Enterprises</span><span class="dd-pill">Build minimum <code>2699</code></span><span class="dd-pill">Styles 5</span><span class="dd-pill dd-pill--warn">Pas encore testé en jeu</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>enterprises.warehouse.main</code><button type="button" class="vcopy" data-copy="enterprises.warehouse.main" data-done="Copié" aria-label="Copier enterprises.warehouse.main" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Groupe</dt><dd><code>online</code></dd></div><div><dt>Pack DLC</dt><dd><code>mpsum2</code> <span class="muted">The Criminal Enterprises</span></dd></div><div><dt>Build minimum</dt><dd><code>2699</code></dd></div><div><dt>Chargé par défaut</dt><dd>Oui</dd></div><div><dt>Désactivable</dt><dd>Oui</dd></div><div><dt>Coordonnées</dt><dd><span class="dd-code"><code>vector3(849.1047, -3000.209, -45.9744)</code><button type="button" class="vcopy" data-copy="vector3(849.1047, -3000.209, -45.9744)" data-done="Copié" aria-label="Copier vector3(849.1047, -3000.209, -45.9744)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Point d'entrée</dt><dd><span class="dd-code"><code>vector4(844.68, -3004.97, -44.4, 91.5)</code><button type="button" class="vcopy" data-copy="vector4(844.68, -3004.97, -44.4, 91.5)" data-done="Copié" aria-label="Copier vector4(844.68, -3004.97, -44.4, 91.5)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">point candidat tiré des fichiers du jeu, pas encore mesuré en jeu</span></dd></div><div><dt>Archétype</dt><dd><code>reh_dlc_int_04_sum2</code></dd></div><div><dt>Rayon</dt><dd><code>80</code></dd></div><div><dt>Vérifié en jeu</dt><dd><span class="muted">Pas encore testé en jeu</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetCriminalEnterpriseWarehouseObject</code></dd></div></dl>

**IPL**

- Toujours chargés: <code>reh_int_placement_sum2_interior_1_dlc_int_04_sum2_milo_</code>

**Styles**

| Style | Entity sets |
|---|---|
| <code>style1</code> | <code>entity_set_style_1</code> |
| <code>style2</code> | <code>entity_set_style_2</code> |
| <code>style3</code> | <code>entity_set_style_3</code> |
| <code>style4</code> | <code>entity_set_style_4</code> |
| <code>style5</code> <span class="dd-tag">par défaut</span> | <code>entity_set_style_5</code> |

- Sources: <code>S2</code> <code>S6:bob74_ipl/gta_mpsum2/warehouse</code>
- [Images sur le GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=Warehouse)

**Exemple**

```lua
-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
exports['disdev-ipl']:SetStyle('enterprises.warehouse.main', { style = 'style5' })

-- client : placez vos propres objets une fois l'intérieur prêt
exports['disdev-ipl']:OnReady('enterprises.warehouse.main', function(interior)
end)
```
