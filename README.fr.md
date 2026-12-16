<div align="center">

<img src="site/assets/images/cards/places.webp" alt="DisDev IPL : tous les intérieurs de GTA V et GTA Online pour FiveM" width="100%">

# DisDev IPL

[![Intérieurs](https://img.shields.io/badge/int%C3%A9rieurs-270-7C3AED?style=for-the-badge)](https://skyrise-off.github.io/disdev-ipl/fr/interiors/)
[![Licence : MIT](https://img.shields.io/badge/licence-MIT-7C3AED?style=for-the-badge)](LICENSE)
[![Autonome](https://img.shields.io/badge/framework-autonome-7C3AED?style=for-the-badge)](https://skyrise-off.github.io/disdev-ipl/fr/)
[![Documentation](https://img.shields.io/badge/docs-14%20langues-7C3AED?style=for-the-badge)](https://skyrise-off.github.io/disdev-ipl/fr/)
[![Discord](https://img.shields.io/badge/Discord-DisDev-5865F2?style=for-the-badge&logo=discord&logoColor=white)](https://discord.gg/DrSNm7w7tP)
[![Patreon](https://img.shields.io/badge/Patreon-disdevoff-F96854?style=for-the-badge&logo=patreon&logoColor=white)](https://www.patreon.com/disdevoff)

[![Version](https://img.shields.io/github/v/release/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/releases)
[![Téléchargements](https://img.shields.io/github/downloads/Skyrise-Off/disdev-ipl/total?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/releases)
[![Étoiles](https://img.shields.io/github/stars/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl)
[![Dernier commit](https://img.shields.io/github/last-commit/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/commits/main)
[![Issues ouvertes](https://img.shields.io/github/issues/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/issues)
[![Forks](https://img.shields.io/github/forks/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/forks)
[![Taille du dépôt](https://img.shields.io/github/repo-size/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl)
[![Contributeurs](https://img.shields.io/github/contributors/Skyrise-Off/disdev-ipl?style=flat-square&color=7C3AED&labelColor=2a2d36)](https://github.com/Skyrise-Off/disdev-ipl/graphs/contributors)
[![Visiteurs](https://hits.sh/github.com/Skyrise-Off/disdev-ipl.svg?style=flat-square&label=visiteurs&color=7C3AED&labelColor=2a2d36)](https://hits.sh/github.com/Skyrise-Off/disdev-ipl/)

**Tous les intérieurs et états de carte de GTA V et GTA Online dans une ressource FiveM gratuite, synchronisée par le serveur.**

[Documentation](https://skyrise-off.github.io/disdev-ipl/fr/) · [Installer](#installer) · [Dans vos scripts](#dans-vos-scripts) · [Pourquoi DisDev IPL](#pourquoi-disdev-ipl-plutôt-que-bob74_ipl) · [Limites connues](#limites-connues) · [Discord](https://discord.gg/DrSNm7w7tP) · [Patreon](https://www.patreon.com/disdevoff) · [English](README.md)

</div>

> **Sans lien avec Rockstar Games ni Take-Two Interactive, qui ne la soutiennent pas.** Cette ressource ne livre aucun fichier du jeu : chaque IPL, intérieur et entity set est chargé par son nom depuis le jeu du joueur.

<div align="center">

![Le menu /ipl : chaque lieu avec ses styles, ses options et le code à copier](site/assets/images/menu-fr.png)

<sub>Le menu `/ipl`, dans un rendu de test sur navigateur (les photos du jeu n'existent qu'en jeu, ce sont ici des images de remplacement).</sub>

</div>

## Ce qu'elle fait

- **Rien à régler** : on l'ajoute, et chaque intérieur du monde normal est chargé avec un style par défaut soigné, du jeu de base à The Kortz Center Heist (build 3889).
- **Une seule API pour tous les intérieurs** : `SetStyle('executive.office.arcadius', { style = 'rich' })`.
- **Synchronisée par le serveur** : tous les joueurs, y compris ceux qui arrivent plus tard, voient la même chose ; vues par joueur pour les scripts de logement.
- **Build détecté** : un intérieur trop récent pour votre serveur est ignoré proprement, jamais d'erreur.
- **Conflits gérés** : les MLO personnalisés sont détectés par archétype (quand le catalogue le connaît) et laissés intacts ; les autres ressources d'IPL sont signalées.
- **Autonome** : aucun framework, aucune base de données, aucune dépendance. Marche avec ESX, QBCore, Qbox ou rien.

<!-- why:start -->
## Pourquoi DisDev IPL plutôt que bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), de Bob74, est le chargeur d'IPL historique de FiveM et la référence que nous avons étudiée lieu par lieu. DisDev IPL garde ce qu'il fait et ajoute ce qui suit. Chiffres comptés dans notre catalogue et dans bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Comment on a compté |
|---|---:|---:|---|
| **Lieux** | 172 | **270** (+98) | Entrées de notre catalogue ; pour bob74_ipl, celles dont les sources citent un fichier de bob74_ipl (pull requests ouvertes non comptées). |
| **Entity sets** | 870 | **1292** (+422) | Noms d'entity sets distincts de notre catalogue ; pour bob74_ipl, ceux qui sont aussi écrits dans ses fichiers Lua. |
| **Noms d'IPL** | 363 | **679** (+316) | Noms d'IPL distincts de notre catalogue ; pour bob74_ipl, ceux qui sont aussi écrits dans ses fichiers Lua. |
| **Yachts** | 2 | **44** (+42) | Lieux dont l'id contient « yacht » ; pour bob74_ipl, ceux qu'il charge. |
| **États du monde de l'histoire** | 0 | **12** (+12) | Lieux `world.state.*` (états de la carte posés par les missions de l'histoire) ; pour bob74_ipl, ceux qu'il charge. |

### Ce que DisDev IPL ajoute

- **Menu en jeu `/ipl`** : chaque lieu avec des photos du jeu (galerie), un panneau sur place pour le modifier, et le code à copier dans votre propre script.
- **Réglages enregistrés par le serveur** : ce que vous choisissez dans le menu, la console ou l'API reste après un redémarrage, sans modifier de fichier.
- **Plus de lieux** : yachts privés, Terrorbyte, Avenger, sous-marin, silo et IAA du Doomsday, l'enceinte de Cayo Perico, arène et atelier d'Arena War, coulisses du braquage du Diamond Casino, bornes de l'arcade, états du monde de l'histoire.
- **Sources du jeu pour chaque lieu** : chaque entrée cite d'où viennent ses données (fichiers et scripts du jeu), et des contrôles automatiques (format du catalogue, lieux, tests hors ligne) tournent à chaque changement.
- **Options seulement dans le bon style** : une option que le jeu n'a que dans certains styles n'est proposée que dans ces styles.
- **Téléportation sur un sol** : le point d'entrée mesuré, sinon un sol trouvé sous le lieu.
- **Exports documentés** : 9 exports serveur et 10 exports client, une seule forme pour tous les lieux, chacun avec sa signature et un exemple sur la page [API développeur](https://skyrise-off.github.io/disdev-ipl/fr/api.html).
- **Outils de debug** : `/ipldebug` avec `dump` (état de chaque lieu autour de vous), `entry` (mesurer un point d'entrée), `find` (objet de la carte le plus proche d'un modèle) et `pictures`.
- **Site de documentation en 14 langues** ; menu en jeu en anglais et en français.

### Migrer depuis bob74_ipl en 2 minutes

Dans `server.cfg`, retirez `ensure bob74_ipl` et ajoutez `ensure disdev-ipl` : chaque lieu du monde normal est chargé avec son style par défaut, rien d'autre à faire. Les objets de bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) n'ont pas de copie du même nom : chacun correspond à un id du catalogue, et `SetStyle(id, choices)` remplace ses appels de style. La [page de migration](https://skyrise-off.github.io/disdev-ipl/fr/migrate-from-bob74.html) donne l'id de chaque objet.
<!-- why:end -->

## Installer

1. Téléchargez la dernière [version](https://github.com/Skyrise-Off/disdev-ipl/releases) et mettez le dossier `disdev-ipl` dans votre dossier `resources`.
2. DisDev IPL remplace bob74_ipl : ne les lancez jamais ensemble. Retirez `ensure bob74_ipl` (ou tout autre chargeur d'IPL) et ajoutez dans `server.cfg` :

```cfg
ensure disdev-ipl
```

La console affiche une ligne de résumé. `config.lua` est facultatif ; la commande serveur `ipl` change les styles pour tout le monde et les garde après un redémarrage (ACE `command.ipl`). Détails : [Installation](https://skyrise-off.github.io/disdev-ipl/fr/installation.html), [Configuration](https://skyrise-off.github.io/disdev-ipl/fr/configuration.html), [Commande console](https://skyrise-off.github.io/disdev-ipl/fr/console-command.html).

## Compatibilité

- **Build du jeu** : le catalogue va jusqu'au build 3889 (The Kortz Center Heist). Chaque lieu a un build minimum ; avec un `sv_enforceGameBuild` plus bas, les lieux qui demandent un build plus récent sont ignorés et listés par `ipl info`, jamais d'erreur. Le contenu qui n'existe que dans l'édition Enhanced est ignoré sur Legacy.
- **Framework** : aucun. Ni base de données ni dépendance ; elle marche avec ESX, QBCore, Qbox ou seule.
- **MLO personnalisés** : un lieu du catalogue est laissé intact quand un MLO personnalisé de même archétype est trouvé dans sa zone (seulement pour les archétypes que le catalogue connaît). Pour désactiver un lieu volontairement, voir `Config` sur la page [Configuration](https://skyrise-off.github.io/disdev-ipl/fr/configuration.html).
- **Autres ressources d'IPL** : ne lancez jamais deux chargeurs ensemble (voir la section suivante).

## Dans vos scripts

```lua
-- server: same style for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'rich', options = { booze = true } })

-- client: place your objects once the interior is loaded and set
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior) end)
```

Chaque export avec sa signature et un exemple : [API développeur](https://skyrise-off.github.io/disdev-ipl/fr/api.html). Chaque intérieur avec son id, ses coordonnées, ses styles et ses entity sets : [Intérieurs](https://skyrise-off.github.io/disdev-ipl/fr/interiors/).

## Limites connues

Liste honnête pour la version 1.0.0 :

- **Tous les lieux n'ont pas été vérifiés en jeu.** Le menu et des lieux de plusieurs familles ont été vérifiés en jeu, pas les 270 ; le catalogue et le code passent les tests hors jeu. La page de chaque lieu dit s'il a été vérifié.
- **15 lieux n'ont pas d'interrupteur** : rien ne retire ces pièces de la carte, ou elles vont avec un autre lieu (l'île de Cayo Perico, une villa). Le menu garde leurs options.
- **Performances non mesurées.** La ressource est conçue pour ne rien faire au repos, mais aucun chiffre du resmon n'est annoncé : aucun n'a encore été mesuré en jeu.
- **19 défauts connus de la carte du jeu ne sont pas corrigés** (trous dans les collisions, objets absents, portes fermées de la carte d'origine). Ils sont listés avec leur emplacement dans [docs/known-map-defects.md](docs/known-map-defects.md) (en anglais). DisDev IPL ne livre aucun fichier de carte, de collision ou de modèle ; la plupart demandent un éditeur 3D. Toute aide est bienvenue.
- **139 des 270 lieux n'ont pas de point d'arrivée** (`entry` est vide dans le catalogue). Pour eux, la téléportation du menu et de `/ipldebug` cherche un sol sous les coordonnées du lieu ; sans sol, le joueur reste où il était et en est informé. Pour 124 autres lieux, le point d'arrivée est un candidat lu dans les fichiers du jeu, gardé seulement si un sol avec de la place est juste en dessous ; 7 autres viennent des scripts du jeu. Aucun n'est encore mesuré en jeu. Mesurer un point en jeu tient en une commande (`/ipldebug entry`).
- **bob74_ipl n'est pas arrêté à votre place.** S'il tourne, la console du serveur affiche une bannière rouge (DisDev IPL le remplace : retirez `ensure bob74_ipl`), `ipl info` et le panneau de debug le montrent, et les deux ressources modifient les mêmes intérieurs : le résultat est imprévisible. Il n'y a pas de couche de compatibilité : les objets `exports.bob74_ipl:GetXxxObject()` n'ont pas de copie du même nom, et la [page de migration](https://skyrise-off.github.io/disdev-ipl/fr/migrate-from-bob74.html) donne l'id du catalogue à utiliser à la place de chacun. Les ressources connues qui font le même travail (`fivem-ipl`, `ipl-loader`, `srp_ipl`, `online-interiors`, `ChopShopIPLs`) reçoivent un simple avertissement.
- **Les photos du jeu sont liées, pas livrées.** Le menu montre les photos des sites d'achat du jeu depuis le jeu du joueur ; dans un rendu de test sur navigateur, ce sont des images de remplacement.
- **Langues du menu** : anglais et français (le site de documentation en a 14).

## Documentation

Le [site de documentation](https://skyrise-off.github.io/disdev-ipl/fr/) existe en 14 langues.

| Page | Ce que vous y trouvez |
|---|---|
| [Installation](https://skyrise-off.github.io/disdev-ipl/fr/installation.html) | Deux minutes : un dossier, une ligne dans `server.cfg`. |
| [Menu en jeu](https://skyrise-off.github.io/disdev-ipl/fr/menu.html) | Le menu `/ipl` : modifier n'importe quel lieu en jeu, avec des photos, et copier le code. |
| [Intérieurs](https://skyrise-off.github.io/disdev-ipl/fr/interiors/) | Chaque lieu par type (jeu de base, logements, yachts, bureaux, activités, braquages, clubs) avec son id, son DLC, son build minimum, ses styles, variantes, options, son point d'entrée et le code à copier. |
| [API développeur](https://skyrise-off.github.io/disdev-ipl/fr/api.html) | Exports serveur et client, avec un exemple Lua pour chacun. |
| [Outil de debug](https://skyrise-off.github.io/disdev-ipl/fr/debug-tool.html) | `/ipldebug` : dump, point d'entrée, téléportation. |
| [Migrer depuis bob74_ipl](https://skyrise-off.github.io/disdev-ipl/fr/migrate-from-bob74.html) | L'id qui remplace chaque objet de bob74_ipl. |

## Dépôt

| Dossier | Contenu |
|---|---|
| `disdev-ipl/` | la ressource, à copier telle quelle dans `resources/` (catalogue dans `disdev-ipl/data/*.json`) |
| `tests/` | tests hors jeu (`lua tests/run.lua`) |
| `site/` | site de documentation (Jekyll + Just the Docs), généré par `node tools/site/build.js` |
| `docs/` | format du catalogue, contrat du menu en jeu, défauts de carte connus, liste de sortie (en anglais) |
| `tools/` | contrôles du catalogue et outils du site (Node, sans dépendance) |

## Contribuer et aide

- Intérieur manquant ou faux, bug : ouvrez une [issue](https://github.com/Skyrise-Off/disdev-ipl/issues/new/choose). Voir [CONTRIBUTING.md](CONTRIBUTING.md).
- Aide pour votre serveur : [Discord DisDev](https://discord.gg/DrSNm7w7tP) (ouvrez un ticket).
- Sécurité : [SECURITY.md](SECURITY.md).

Si DisDev IPL vous est utile, une étoile aide les autres à le trouver. Vous pouvez aussi soutenir notre travail gratuit sur [Patreon](https://www.patreon.com/disdevoff) : c’est facultatif, et la ressource reste gratuite pour tous.

## Plus de DisDev

Des projets gratuits et open source, de la même équipe :

- [DisDev GTA Docs](https://github.com/Skyrise-Off/disdev-gta-docs) : documentation pour les développeurs FiveM : données de GTA V et bases de FiveM, en 14 langues (CC0).
- [DisDev Item Images](https://github.com/Skyrise-Off/disdev-item-images) : icônes d’objets gratuites pour les inventaires FiveM (CC0).
- [DisDev GTA5 Minigames](https://github.com/Skyrise-Off/disdev-gta5-minigames) : les minijeux de GTA V (piratage, perçage, coffre-fort) pour les développeurs FiveM (MIT).
- [DisDev ox_target](https://github.com/Skyrise-Off/disdev-ox-target) : invites de proximité pour ox_target : approchez-vous et appuyez sur E (MIT).

## Licence

[MIT](LICENSE), par DisDev. Utilisable dans des scripts gratuits et payants ; gardez la mention de licence. Crédits et sources : [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
