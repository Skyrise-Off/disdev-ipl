---
title: "Garage de la Vinewood Residence"
parent: "A Safehouse in the Hills"
grand_parent: "Lieux"
nav_exclude: true
nav_url: "/fr/interiors/mansions.html"
permalink: "/fr/places/vinewood-residence-garage.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Garage de la Vinewood Residence

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/mansions.garage.vinewood/1-full.webp' | relative_url }}" alt="Garage de la Vinewood Residence, capture prise dans le jeu" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/mansions.garage.vinewood/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/2-card.webp' | relative_url }}" alt="Garage de la Vinewood Residence, vue 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/mansions.garage.vinewood/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/3-card.webp' | relative_url }}" alt="Garage de la Vinewood Residence, vue 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Captures du jeu par DisDev. Contenu du jeu © Rockstar Games / Take-Two Interactive. Ces images ne sont pas sous licence MIT.</figcaption></figure>

<p class="dd-place-sentence">Fait partie de « A Safehouse in the Hills » (A Safehouse in the Hills).</p>

<p class="dd-warn-small">Pas encore testé en jeu. Les données viennent des fichiers du jeu et de bob74_ipl : essayez-le d'abord sur un serveur de test.</p>

## Où il se trouve {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonnées</dt> <dd><span class="dd-code"><code>vector3(554.22, 767.0, 190.24)</code><button type="button" class="vcopy" data-copy="vector3(554.22, 767.0, 190.24)" data-done="Copié" aria-label="Copier vector3(554.22, 767.0, 190.24)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Point d'entrée</dt> <dd><span class="dd-code"><code>vector4(554.22, 767.0, 190.24, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(554.22, 767.0, 190.24, 0.0)" data-done="Copié" aria-label="Copier vector4(554.22, 767.0, 190.24, 0.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">pas encore enregistré : ce vector4 utilise un cap de 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>mansions.garage.vinewood</code><button type="button" class="vcopy" data-copy="mansions.garage.vinewood" data-done="Copié" aria-label="Copier mansions.garage.vinewood" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce que vous pouvez changer {#change}

Il n'y a rien à régler ici, sauf l'allumer ou l'éteindre.

### L'allumer ou l'éteindre

Ce lieu fait toujours partie de la carte : il n'y a pas d'interrupteur pour l'éteindre.

## Exemple complet {#example}

```lua
-- config.lua : vos choix, appliqués à chaque démarrage
Config.Interiors['mansions.garage.vinewood'] = {
    -- rien à choisir ici, seulement allumer ou éteindre
}

-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
local interior = exports['disdev-ipl']:GetInterior('mansions.garage.vinewood')
```

<details class="dd-tech" markdown="1">
<summary>Détails techniques</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groupe</dt> <dd><code>online</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mp2025_02</code> <span class="muted">A Safehouse in the Hills</span></dd> </div><div><dt>Build minimum</dt> <dd><code>3751</code></dd> </div><div><dt>Chargé par défaut</dt> <dd>Oui</dd> </div><div><dt>Désactivable</dt> <dd>Non <span class="muted">(va avec {ID})</span></dd> </div><div><dt>Archétype</dt> <dd><code>m25_2_int_mansion_garage</code></dd> </div><div><dt>Rayon</dt> <dd><code>60</code></dd> </div><div><dt>Vérifié en jeu</dt> <dd><span class="muted">Pas encore testé en jeu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">absent de bob74_ipl</span></dd> </div><div><dt>Nom en anglais</dt> <dd>Vinewood Residence garage</dd> </div></dl>

- Notes: Not in bob74. Garage of mansions.villa.vinewood: its IPL is loaded by the villa entry. Listing only: no entity set.
- Sources: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vinewood%20Residence%20garage" target="_blank" rel="noopener">Images sur le GTA Wiki</a>

</details>
