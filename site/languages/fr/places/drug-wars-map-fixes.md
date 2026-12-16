---
title: "Corrections de la carte (Los Santos Drug Wars)"
parent: "Los Santos Drug Wars"
grand_parent: "Lieux"
nav_exclude: true
nav_url: "/fr/interiors/drugwars.html"
permalink: "/fr/places/drug-wars-map-fixes.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Corrections de la carte (Los Santos Drug Wars)

<div class="dd-place-head"><p class="dd-place-sentence">Fait partie de « Los Santos Drug Wars » (Los Santos Drug Wars).</p></div>

<p class="dd-warn-small">Pas encore testé en jeu. Les données viennent des fichiers du jeu et de bob74_ipl : essayez-le d'abord sur un serveur de test.</p>

## Où il se trouve {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonnées</dt><dd><span class="dd-code"><code>vector3(607.3692, -419.2767, 28.5655)</code><button type="button" class="vcopy" data-copy="vector3(607.3692, -419.2767, 28.5655)" data-done="Copié" aria-label="Copier vector3(607.3692, -419.2767, 28.5655)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Point d'entrée</dt><dd><span class="dd-code"><code>vector4(599.0, -426.12, 24.74, 266.1)</code><button type="button" class="vcopy" data-copy="vector4(599.0, -426.12, 24.74, 266.1)" data-done="Copié" aria-label="Copier vector4(599.0, -426.12, 24.74, 266.1)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">point candidat tiré des fichiers du jeu, pas encore mesuré en jeu</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>drugwars.fix.base</code><button type="button" class="vcopy" data-copy="drugwars.fix.base" data-done="Copié" aria-label="Copier drugwars.fix.base" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Ce que vous pouvez changer {#change}

Il n'y a rien à régler ici, sauf l'allumer ou l'éteindre.

### L'allumer ou l'éteindre

Chargé par défaut : Oui.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemple complet {#example}

```lua
-- config.lua : vos choix, appliqués à chaque démarrage
Config.Interiors['drugwars.fix.base'] = {
    -- rien à choisir ici, seulement allumer ou éteindre
}

-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
exports['disdev-ipl']:SetEnabled('drugwars.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Détails techniques</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groupe</dt><dd><code>world</code></dd></div><div><dt>Pack DLC</dt><dd><code>mpchristmas3</code> <span class="muted">Los Santos Drug Wars</span></dd></div><div><dt>Build minimum</dt><dd><code>2802</code></dd></div><div><dt>Chargé par défaut</dt><dd>Oui</dd></div><div><dt>Désactivable</dt><dd>Oui</dd></div><div><dt>Archétype</dt><dd><span class="muted">non enregistré (pas de contrôle MLO pour cet intérieur)</span></dd></div><div><dt>Rayon</dt><dd><code>60</code></dd></div><div><dt>Vérifié en jeu</dt><dd><span class="muted">Pas encore testé en jeu</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">chargé par bob74_ipl sans export (dlc_drugwars/base.lua)</span></dd></div><div><dt>Nom en anglais</dt><dd>Drug Wars map fixes</dd></div></dl>

**IPL**

- Toujours chargés: <code>xm3_collision_fixes</code> <code>xm3_sum2_fix</code> <code>xm3_security_fix</code>

- Notes: IPLs spread over the map; coords for the site and debug only.
- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_drugwars/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Drug%20Wars%20map%20fixes" target="_blank" rel="noopener">Images sur le GTA Wiki</a>

</details>
