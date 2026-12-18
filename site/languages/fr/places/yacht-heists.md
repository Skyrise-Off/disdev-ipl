---
title: "Yacht (Braquages)"
parent: "Braquages"
grand_parent: "Lieux"
nav_exclude: true
nav_url: "/fr/interiors/heist.html"
permalink: "/fr/places/yacht-heists.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Yacht (Braquages)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/heist.yacht.main/1-full.webp' | relative_url }}" alt="Yacht (Braquages), capture prise dans le jeu" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/heist.yacht.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/heist.yacht.main/2-card.webp' | relative_url }}" alt="Yacht (Braquages), vue 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/heist.yacht.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/heist.yacht.main/3-card.webp' | relative_url }}" alt="Yacht (Braquages), vue 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Captures du jeu par DisDev. Contenu du jeu © Rockstar Games / Take-Two Interactive. Ces images ne sont pas sous licence MIT.</figcaption></figure>

<p class="dd-place-sentence">Fait partie de « Braquages » (Braquages).</p>

<p class="dd-warn-small">Pas encore testé en jeu. Les données viennent des fichiers du jeu et de bob74_ipl : essayez-le d'abord sur un serveur de test.</p>

## Où il se trouve {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonnées</dt> <dd><span class="dd-code"><code>vector3(-2043.974, -1031.582, 11.981)</code><button type="button" class="vcopy" data-copy="vector3(-2043.974, -1031.582, 11.981)" data-done="Copié" aria-label="Copier vector3(-2043.974, -1031.582, 11.981)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Point d'entrée</dt> <dd><span class="dd-code"><code>vector4(-2023.45, -1038.18, 8.06, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-2023.45, -1038.18, 8.06, 0.0)" data-done="Copié" aria-label="Copier vector4(-2023.45, -1038.18, 8.06, 0.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">point candidat tiré des fichiers du jeu, pas encore mesuré en jeu</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>heist.yacht.main</code><button type="button" class="vcopy" data-copy="heist.yacht.main" data-done="Copié" aria-label="Copier heist.yacht.main" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce que vous pouvez changer {#change}

Il n'y a rien à régler ici, sauf l'allumer ou l'éteindre.

### L'allumer ou l'éteindre

Chargé par défaut : Oui.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('heist.yacht.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('heist.yacht.main', false)" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetEnabled('heist.yacht.main', false)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemple complet {#example}

```lua
-- config.lua : vos choix, appliqués à chaque démarrage
Config.Interiors['heist.yacht.main'] = {
    -- rien à choisir ici, seulement allumer ou éteindre
}

-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
exports['disdev-ipl']:SetEnabled('heist.yacht.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Détails techniques</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groupe</dt> <dd><code>online</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mpheist</code> <span class="muted">Braquages / Heists</span></dd> </div><div><dt>Build minimum</dt> <dd><code>1604</code></dd> </div><div><dt>Chargé par défaut</dt> <dd>Oui</dd> </div><div><dt>Désactivable</dt> <dd>Oui</dd> </div><div><dt>Archétype</dt> <dd><span class="muted">non enregistré (pas de contrôle MLO pour cet intérieur)</span></dd> </div><div><dt>Rayon</dt> <dd><code>200</code></dd> </div><div><dt>Vérifié en jeu</dt> <dd><span class="muted">Pas encore testé en jeu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetHeistYachtObject</code></dd> </div><div><dt>Nom en anglais</dt> <dd>Yacht (Heists)</dd> </div></dl>

**IPL**

- Toujours chargés: <code>hei_yacht_heist</code> <code>hei_yacht_heist_bar</code> <code>hei_yacht_heist_bar_lod</code> <code>hei_yacht_heist_bedrm</code> <code>hei_yacht_heist_bedrm_lod</code> <code>hei_yacht_heist_bridge</code> <code>hei_yacht_heist_bridge_lod</code> <code>hei_yacht_heist_enginrm</code> <code>hei_yacht_heist_enginrm_lod</code> <code>hei_yacht_heist_lod</code> <code>hei_yacht_heist_lounge</code> <code>hei_yacht_heist_lounge_lod</code> <code>hei_yacht_heist_slod</code>

- Comportement particulier: <code>yachtWater</code>
- Notes: Jacuzzi water: object apa_mp_apa_yacht_jacuzzi_ripple1 at (-2023.773, -1038.0, 5.40), created by the engine (special yachtWater).
- Sources: <code>S1</code> <code>S6:bob74_ipl/dlc_heists/yacht</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Heist%20yacht" target="_blank" rel="noopener">Images sur le GTA Wiki</a>

</details>
