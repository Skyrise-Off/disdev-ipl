---
title: "Réserve du domaine 1 (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Lieux"
nav_exclude: true
nav_url: "/fr/interiors/cayoperico.html"
permalink: "/fr/places/compound-storage-1-cayo-perico.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Réserve du domaine 1 (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.storage.north/1-full.webp' | relative_url }}" alt="Réserve du domaine 1 (Cayo Perico), capture prise dans le jeu" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.storage.north/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.storage.north/2-card.webp' | relative_url }}" alt="Réserve du domaine 1 (Cayo Perico), vue 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.storage.north/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.storage.north/3-card.webp' | relative_url }}" alt="Réserve du domaine 1 (Cayo Perico), vue 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Captures du jeu par DisDev. Contenu du jeu © Rockstar Games / Take-Two Interactive. Ces images ne sont pas sous licence MIT.</figcaption></figure>

<p class="dd-place-sentence">Fait partie de « Braquage de Cayo Perico » (Cayo Perico).</p>

<p class="dd-warn-small">Pas encore testé en jeu. Les données viennent des fichiers du jeu et de bob74_ipl : essayez-le d'abord sur un serveur de test.</p>

## Où il se trouve {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonnées</dt> <dd><span class="dd-code"><code>vector3(5027.08, -5736.02, 16.87)</code><button type="button" class="vcopy" data-copy="vector3(5027.08, -5736.02, 16.87)" data-done="Copié" aria-label="Copier vector3(5027.08, -5736.02, 16.87)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Point d'entrée</dt> <dd><span class="dd-code"><code>vector4(5027.08, -5736.02, 16.87, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5027.08, -5736.02, 16.87, 0.0)" data-done="Copié" aria-label="Copier vector4(5027.08, -5736.02, 16.87, 0.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">pas encore enregistré : ce vector4 utilise un cap de 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.storage.north</code><button type="button" class="vcopy" data-copy="cayoperico.storage.north" data-done="Copié" aria-label="Copier cayoperico.storage.north" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce que vous pouvez changer {#change}

Il n'y a rien à régler ici, sauf l'allumer ou l'éteindre.

### L'allumer ou l'éteindre

Ce lieu fait toujours partie de la carte : il n'y a pas d'interrupteur pour l'éteindre.

## Exemple complet {#example}

```lua
-- config.lua : vos choix, appliqués à chaque démarrage
Config.Interiors['cayoperico.storage.north'] = {
    -- rien à choisir ici, seulement allumer ou éteindre
}

-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
local interior = exports['disdev-ipl']:GetInterior('cayoperico.storage.north')
```

<details class="dd-tech" markdown="1">
<summary>Détails techniques</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groupe</dt> <dd><code>cayoperico</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mpheist4</code> <span class="muted">Braquage de Cayo Perico / The Cayo Perico Heist</span></dd> </div><div><dt>Build minimum</dt> <dd><code>2189</code></dd> </div><div><dt>Chargé par défaut</dt> <dd>Oui</dd> </div><div><dt>Désactivable</dt> <dd>Non <span class="muted">(va avec {ID})</span></dd> </div><div><dt>Archétype</dt> <dd><code>h4_dlc_island_store_2</code></dd> </div><div><dt>Rayon</dt> <dd><code>60</code></dd> </div><div><dt>Vérifié en jeu</dt> <dd><span class="muted">Pas encore testé en jeu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">absent de bob74_ipl</span></dd> </div><div><dt>Nom en anglais</dt> <dd>Compound storage 1 (Cayo Perico)</dd> </div></dl>

- Notes: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. Listing only: no entity set.
- Sources: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20storage%201" target="_blank" rel="noopener">Images sur le GTA Wiki</a>

</details>
