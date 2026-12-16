---
title: "Outil de debug"
icon: "target"
nav_order: 7
permalink: "/fr/debug-tool.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Outil de debug

Un petit outil en jeu pour vérifier les intérieurs : dans quel intérieur vous êtes, quels entity sets sont actifs, et une téléportation d'un intérieur du catalogue au suivant. Il est désactivé par défaut et ne coûte rien tant qu'il l'est : la commande répond seulement qu'il est désactivé, et aucun thread ne tourne.

## L'activer

Deux lignes dans `server.cfg` : la convar active l'outil, et l'ACE dit qui peut s'en servir (le serveur la vérifie à chaque `/ipldebug` tapé, donc un groupe donné après la connexion marche tout de suite ; la convar seule ne suffit pas) :

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Tant qu'il est actif, la console du serveur affiche un avertissement au démarrage. Désactivez-le avec `setr disdev_ipl_debug false` et laissez-le désactivé sur un serveur en production.

## Commandes

| Commande | Ce qu'elle fait |
|---|---|
| `/ipldebug` | Affiche ou masque le panneau. |
| `/ipldebug next` | Vous téléporte à l'intérieur suivant du catalogue disponible sur votre build. |
| `/ipldebug prev` | Vous téléporte au précédent. |
| `/ipldebug tp <id>` | Vous téléporte à un intérieur précis, par exemple `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Affiche la ligne `entry` du lieu où vous vous trouvez, avec votre position et votre cap, pour enregistrer son point d'entrée. |
| `/ipldebug find <model> [radius]` | Affiche dans la console F8 les balises `hideModel:` et `object:` de l'objet de la carte le plus proche de ce modèle (rayon de 30 m par défaut, 200 m au plus). Objets seulement (portes, props), pas les bâtiments fixes. |
| `/ipldebug dump` | Envoie à la console du serveur l'état de chaque lieu autour de vous tel que le jeu le voit : intérieurs, entity sets, IPL, timecycles, objets. |
| `/ipldebug pictures [family]` | Vérifie chaque photo du menu, puis ouvre une visionneuse. Tapé à nouveau : la ferme. |

La téléportation mène au point d'entrée mesuré du lieu ; sinon à un point candidat tiré des fichiers du jeu quand il y a un sol dessous ; sinon à un sol trouvé à ses coordonnées.

## Le panneau

- build du jeu et plateforme (Legacy ou Enhanced) ;
- `outside` avec votre position, ou le handle de l'intérieur et le hash de son nom ;
- l'id et le nom du catalogue, ou `not in the catalogue` ;
- l'archétype attendu, avec `DIFFERENT (custom MLO?)` quand l'intérieur trouvé ici n'est pas celui du jeu ;
- les entity sets de cet intérieur qui sont actifs en ce moment ;
- le style et la teinte actuels, et si l'intérieur est prêt.

## Signaler un problème

Vous avez trouvé un trou dans le sol, un intérieur vide ou sombre, ou un mauvais style par défaut ? Ouvrez une issue sur [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) avec l'id, votre build du jeu et ce que le panneau affiche.
