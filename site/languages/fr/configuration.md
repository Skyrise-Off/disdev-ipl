---
title: "Configuration"
icon: "tool"
nav_order: 4
permalink: "/fr/configuration.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Configuration

Rien à configurer : avec le fichier `config.lua` tel que livré, chaque intérieur du monde normal est chargé avec son style par défaut. Le fichier est court et commenté ; ne le modifiez que si vous voulez autre chose.

## Options de config.lua

| Option | Type | Défaut | Ce qu'elle fait |
|---|---|---|---|
| `Config.Groups.world` | booléen | `true` | Correctifs de carte et lieux du jeu de base (hôpital Pillbox, hall du FIB, Vanilla Unicorn...). |
| `Config.Groups.online` | booléen | `true` | Tous les intérieurs GTA Online que votre build du jeu contient (bureaux, QG de gangs de motards, bunkers, boîtes de nuit...). |
| `Config.Groups.northyankton` | booléen | `false` | North Yankton, loin de la carte (pour des scènes). |
| `Config.Groups.cayoperico` | booléen | `false` | L'île de Cayo Perico (change l'océan, la minicarte et les peds alentour). |
| `Config.Interiors` | table `id = choices` | `{}` | Style, teinte, variantes, options ou enseigne d'un intérieur. Vérifié au démarrage : une mauvaise valeur affiche un message clair et la valeur d'usine reste. |
| `Config.Disabled` | liste d'ids | `{}` | Intérieurs jamais modifiés. Un MLO personnalisé au même endroit est déjà détecté tout seul quand le catalogue connaît l'archétype. |
| `Config.Persist` | booléen | `true` | Conserve après un redémarrage les choix faits avec la commande console ou l'API (KVP de la ressource, pas de SQL). |
| `Config.Signage` | booléen | `true` | Affiche les noms (organisation, club) sur les écrans que le jeu prévoit pour eux. |

Chaque intérieur appartient à un groupe ; sa page du [catalogue](interiors/index.md) indique le groupe.

## Exemple

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Remplacer un lieu par votre MLO : désactivez ce lieu (son id dans `Config.Disabled`). DisDev IPL charge ce que le jeu charge dans son état normal, intérieur de l'hôpital Pillbox compris.

## Choix {#choices}

La même table de choix est utilisée par `Config.Interiors`, la commande console et l'API. Chaque champ est facultatif ; les noms viennent de la page de l'intérieur.

| Champ | Forme | Exemple |
|---|---|---|
| `style` | une valeur parmi les styles de l'intérieur | `style = 'rich'` |
| `tint` | nombre entier de 0 au maximum de la teinte principale | `tint = 3` |
| `tints` | `{ group = number }` pour les intérieurs à plusieurs groupes de teintes | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` pour aucune | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | texte de 32 caractères au maximum, pour les intérieurs avec une enseigne | `sign = 'My Company'` |

Un choix contenant une valeur erronée est refusé en entier : rien n'est appliqué et la console liste les valeurs possibles.

## Priorité

Du plus fort au plus faible : aperçu local (`Preview`) > vue du joueur (`SetPlayerView`) > état global (API ou console, conservé après un redémarrage) > `Config.Interiors` > défaut du catalogue.

Un style défini avec la console reste donc plus fort que `config.lua` jusqu'à ce que vous tapiez `ipl reset <id>`.

## Outil de debug

```cfg
setr disdev_ipl_debug true
```

Active la commande `/ipldebug` pour les tests (désactivée par défaut). Voir [Outil de debug](debug-tool.md). Il n'y a pas d'autre convar.
