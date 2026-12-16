---
title: "Atelier de Bottom Dollar Bounties (version Enhanced)"
parent: "Bottom Dollar Bounties"
grand_parent: "Lieux"
nav_exclude: true
nav_url: "/fr/interiors/bounties.html"
permalink: "/fr/places/bottom-dollar-bounties-workshop-enhanced.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Atelier de Bottom Dollar Bounties (version Enhanced)

<div class="dd-place-head"><p class="dd-place-sentence">Fait partie de « Bottom Dollar Bounties (version Enhanced) » (Bottom Dollar Bounties).</p></div>

<p class="dd-warn-small">Pas encore testé en jeu. Les données viennent des fichiers du jeu et de bob74_ipl : essayez-le d'abord sur un serveur de test.</p>

## Où il se trouve {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonnées</dt><dd><span class="dd-code"><code>vector3(649.74, -2688.76, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(649.74, -2688.76, -50.0)" data-done="Copié" aria-label="Copier vector3(649.74, -2688.76, -50.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Point d'entrée</dt><dd><span class="dd-code"><code>vector4(649.74, -2688.76, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(649.74, -2688.76, -50.0, 0.0)" data-done="Copié" aria-label="Copier vector4(649.74, -2688.76, -50.0, 0.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">pas encore enregistré : ce vector4 utilise un cap de 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>bounties.workshop.enhanced</code><button type="button" class="vcopy" data-copy="bounties.workshop.enhanced" data-done="Copié" aria-label="Copier bounties.workshop.enhanced" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Ce que vous pouvez changer {#change}

Il n'y a rien à régler ici, sauf l'allumer ou l'éteindre.

### L'allumer ou l'éteindre

Chargé par défaut : Oui.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemple complet {#example}

```lua
-- config.lua : vos choix, appliqués à chaque démarrage
Config.Interiors['bounties.workshop.enhanced'] = {
    -- rien à choisir ici, seulement allumer ou éteindre
}

-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)
```

<details class="dd-tech" markdown="1">
<summary>Détails techniques</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groupe</dt><dd><code>online</code></dd></div><div><dt>Pack DLC</dt><dd><code>mp2024_01_g9ec</code> <span class="muted">Bottom Dollar Bounties (version Enhanced) / Bottom Dollar Bounties (Enhanced)</span></dd></div><div><dt>Build minimum</dt><dd><code>3889</code></dd></div><div><dt>Chargé par défaut</dt><dd>Oui</dd></div><div><dt>Désactivable</dt><dd>Oui</dd></div><div><dt>Enhanced uniquement</dt><dd>Oui</dd></div><div><dt>Archétype</dt><dd><code>m24_1_dlc_int_mod</code></dd></div><div><dt>Rayon</dt><dd><code>80</code></dd></div><div><dt>Vérifié en jeu</dt><dd><span class="muted">Pas encore testé en jeu</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">absent de bob74_ipl</span></dd></div><div><dt>Nom en anglais</dt><dd>Bottom Dollar Bounties workshop (Enhanced)</dd></div></dl>

**IPL**

- Toujours chargés: <code>m24_1_int_placement_m24_1_g9ec_interior_0_dlc_int_mod_milo_</code>

- Notes: Not in bob74. Interior of the Enhanced edition only (pack mp2024_01_g9ec). Listing only: no entity set.
- Sources: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bottom%20Dollar%20Bounties%20workshop" target="_blank" rel="noopener">Images sur le GTA Wiki</a>

</details>
