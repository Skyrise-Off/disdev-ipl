---
title: "Menu en jeu"
nav_order: 3
permalink: "/fr/menu.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menu en jeu `/ipl`

{: .warning }
Le menu et des lieux de plusieurs familles ont été vérifiés en jeu, pas les 270.

Tapez `/ipl` en jeu pour ouvrir le menu. Il liste chaque lieu du catalogue avec des photos du jeu et permet de le modifier. Ce que vous choisissez s'applique à tous les joueurs et reste après un redémarrage (`Config.Persist`). Le menu existe en anglais et en français et suit la langue du jeu.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-fr.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Le menu dans un rendu de test sur navigateur : les photos du jeu n'existent qu'en jeu, ce sont ici des images de remplacement.</figcaption></figure>

{: .note }
Qui peut l'utiliser : les joueurs qui ont l'ACE `command.ipl`, le même que celui de la [commande console](console-command.md) dans la console F8.

## Ce que vous pouvez faire

- **Trouver un lieu** : choisissez une famille à gauche ou tapez dans la zone de recherche. Le filtre « Modifiés » liste les lieux qui diffèrent de leur réglage `config.lua`.
- **Voir avant de choisir** : chaque style, variante et option affiche une photo du site du jeu quand le jeu en a une.
- **Modifier** : activez ou désactivez un lieu, choisissez un style, une teinte, une variante ou une option, ou tapez le nom affiché sur une enseigne. Le changement s'applique tout de suite à tous les joueurs.
- **Pas d'interrupteur sur certains lieux** : le jeu a toujours ces pièces sur la carte, le menu ne montre donc que leurs options. Quand une pièce reste après la désactivation de son lieu, ou qu'un autre lieu en garde une partie chargée, le menu le dit.
- **Annuler** : « Annuler » après un changement, « Réinitialiser » pour un lieu, « Tout réinitialiser » pour tous les lieux.
- **Modifier sur place** : quand vous êtes dans un lieu, « Modifier sur place » ouvre un petit panneau sur le côté de l’écran. Vous continuez à marcher ; la touche F3 (modifiable dans les touches de FiveM) bascule entre la souris et le jeu.
- **Copier le code** : la partie « Code » écrit vos choix en lignes pour `config.lua`, en script serveur ou en natives pour un script client, prêts à coller.
- **Y aller** : vous téléporte au lieu, réservé aux admins qui peuvent utiliser l’[outil de debug](debug-tool.md).
