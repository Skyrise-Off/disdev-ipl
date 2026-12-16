---
title: "Votre premier réglage"
icon: "target"
nav_order: 4
permalink: "/fr/first-change.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Votre premier réglage

Exemple : changer le style de la boîte de nuit, en jeu ou dans un fichier.

## 1. En jeu

Tapez `/ipl` dans le jeu, cherchez « Boîte de nuit » et choisissez un style. Le changement s'applique tout de suite pour tous les joueurs et reste après un redémarrage. La partie « Code » donne la ligne de votre choix.

## 2. Dans config.lua

Ouvrez `disdev-ipl/config.lua` et ajoutez cette ligne :

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Appliquez-le

Redémarrez la ressource avec `restart disdev-ipl` dans la console du serveur. Un changement fait dans le menu ou par commande reste plus fort que `config.lua` tant que vous n'avez pas appuyé sur « Réinitialiser ».

{: .note }
Ensuite : la page de chaque lieu liste tout ce que vous pouvez changer, avec une ligne à copier.
