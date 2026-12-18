---
title: "Quai de chargement du Kortz Center"
parent: "Braquage du Kortz Center"
grand_parent: "Lieux"
nav_exclude: true
nav_url: "/fr/interiors/kortz.html"
permalink: "/fr/places/kortz-center-loading-bay.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Quai de chargement du Kortz Center

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.loadingbay/1-full.webp' | relative_url }}" alt="Quai de chargement du Kortz Center, capture prise dans le jeu" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.loadingbay/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/2-card.webp' | relative_url }}" alt="Quai de chargement du Kortz Center, vue 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.loadingbay/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/3-card.webp' | relative_url }}" alt="Quai de chargement du Kortz Center, vue 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Captures du jeu par DisDev. Contenu du jeu © Rockstar Games / Take-Two Interactive. Ces images ne sont pas sous licence MIT.</figcaption></figure>

<p class="dd-place-sentence">Fait partie de « Braquage du Kortz Center » (Braquage du Kortz Center).</p>

<p class="dd-warn-small">Pas encore testé en jeu. Les données viennent des fichiers du jeu et de bob74_ipl : essayez-le d'abord sur un serveur de test.</p>

## Où il se trouve {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonnées</dt> <dd><span class="dd-code"><code>vector3(2693.7, 5877.5, -61.0)</code><button type="button" class="vcopy" data-copy="vector3(2693.7, 5877.5, -61.0)" data-done="Copié" aria-label="Copier vector3(2693.7, 5877.5, -61.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Point d'entrée</dt> <dd><span class="dd-code"><code>vector4(2665.93, 5882.87, -57.14, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2665.93, 5882.87, -57.14, 0.0)" data-done="Copié" aria-label="Copier vector4(2665.93, 5882.87, -57.14, 0.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">point candidat tiré des fichiers du jeu, pas encore mesuré en jeu</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.loadingbay</code><button type="button" class="vcopy" data-copy="kortz.interior.loadingbay" data-done="Copié" aria-label="Copier kortz.interior.loadingbay" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce que vous pouvez changer {#change}

Il n'y a rien à régler ici, sauf l'allumer ou l'éteindre.

### L'allumer ou l'éteindre

Ce lieu fait toujours partie de la carte : il n'y a pas d'interrupteur pour l'éteindre.

## Exemple complet {#example}

```lua
-- config.lua : vos choix, appliqués à chaque démarrage
Config.Interiors['kortz.interior.loadingbay'] = {
    -- rien à choisir ici, seulement allumer ou éteindre
}

-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.loadingbay')
```

<details class="dd-tech" markdown="1">
<summary>Détails techniques</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groupe</dt> <dd><code>online</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mp2026_01</code> <span class="muted">Braquage du Kortz Center / The Kortz Center Heist</span></dd> </div><div><dt>Build minimum</dt> <dd><code>3889</code></dd> </div><div><dt>Chargé par défaut</dt> <dd>Oui</dd> </div><div><dt>Désactivable</dt> <dd>Non <span class="muted">(fait toujours partie de la carte)</span></dd> </div><div><dt>Archétype</dt> <dd><code>m26_1_int_loading_bay_tun</code></dd> </div><div><dt>Rayon</dt> <dd><code>80</code></dd> </div><div><dt>Vérifié en jeu</dt> <dd><span class="muted">Pas encore testé en jeu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzLoadingBay</code></dd> </div><div><dt>Nom en anglais</dt> <dd>Kortz Center loading bay</dd> </div></dl>

- Notes: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). S5: the game scripts activate no entity set in the loading bay (interior m26_1_int_loading_bay_tun). set_mule_cargo, set_keypads_loading_bay and set_cameras_04 (bob74) are never used by the game and were removed; listing and debug teleport only.
- Sources: <code>S5:freemode</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/dlc_kortz/loadingbay</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20loading%20bay" target="_blank" rel="noopener">Images sur le GTA Wiki</a>

</details>
