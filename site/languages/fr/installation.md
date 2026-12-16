---
title: "Installation"
nav_order: 2
permalink: "/fr/installation.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Installation

{: .warning }
Pas encore testé en jeu. Ces étapes décrivent la version 1.0.0, qui n'est pas encore publiée.

## Prérequis

- Un serveur FiveM (FXServer). Aucun framework, aucune base de données et aucune autre ressource ne sont nécessaires.
- Les intérieurs disponibles dépendent du build du jeu de votre serveur, défini par `sv_enforceGameBuild` dans `server.cfg`. Chaque page d'intérieur donne son build minimum ; le build 3889 donne tout le catalogue. Voir les [commandes serveur FiveM](https://docs.fivem.net/docs/server-manual/server-commands/).

## Étapes

1. Téléchargez la dernière version sur [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Copiez le dossier `disdev-ipl` (celui qui contient `fxmanifest.lua`) dans votre dossier `resources`.
3. Arrêtez tout autre chargeur d'IPL : retirez ou commentez `ensure bob74_ipl` (deux chargeurs d'IPL se disputent les mêmes intérieurs).
4. Ajoutez cette ligne dans `server.cfg` :

   ```cfg
   ensure disdev-ipl
   ```

5. Démarrez le serveur. La console affiche une ligne de résumé, par exemple :

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Sur un build plus bas, la ligne indique combien d'intérieurs demandent un build plus récent, par exemple `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Rien d'autre à faire : chaque intérieur du monde normal est chargé avec son style par défaut. Les chiffres ci-dessus sont des exemples ; les vôtres dépendent de votre build.

## Vérification

Tapez `ipl info` dans la console du serveur : version, build du jeu, nombre d'intérieurs actifs, intérieurs ignorés avec la raison, et autres ressources IPL en cours d'exécution. Voir [Commande console](console-command.md).

## Donner la commande à votre équipe

La console du serveur peut toujours utiliser `ipl`. Pour qu'un groupe de joueurs l'utilise depuis la console F8, ajoutez une règle ACE dans `server.cfg` :

```cfg
add_ace group.admin command.ipl allow
```

## Mise à jour

Remplace le dossier `disdev-ipl` par le nouveau et redémarrez-le. Les choix faits avec la commande console ou l'API sont stockés dans le KVP de la ressource et sont conservés (voir `Config.Persist` dans [Configuration](configuration.md)).

## Désinstallation

Tapez `ipl reset all` dans la console du serveur pour supprimer les choix enregistrés, puis retirez `ensure disdev-ipl`.
