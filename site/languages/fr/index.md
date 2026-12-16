---
title: "Accueil"
nav_order: 1
permalink: "/fr/"
cards_kinds:
  - title: "Jeu de base et histoire"
    url: "/fr/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Corrections de la carte, boutiques, hôpitaux, maisons du mode histoire et North Yankton."
    badge: "62 intérieurs"
  - title: "Logements"
    url: "/fr/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Appartements, logements High Life, penthouses, maisons sur pilotis et planques."
    badge: "31 intérieurs"
  - title: "Yachts"
    url: "/fr/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Chaque yacht privé de GTA Online, avec ses styles et ses aménagements."
    badge: "42 intérieurs"
  - title: "Bureaux et agences"
    url: "/fr/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "Bureaux de PDG, agences, entrepôts et lieux de la mise à jour Money Fronts."
    badge: "26 intérieurs"
  - title: "Activités criminelles"
    url: "/fr/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "QG de gangs, garages, bunkers, hangars, ateliers et labos."
    badge: "51 intérieurs"
  - title: "Braquages et bases"
    url: "/fr/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Salles de préparation des braquages, base du Doomsday, coffre du Casino, Cayo Perico et Kortz Center."
    badge: "48 intérieurs"
  - title: "Clubs, arène et casino"
    url: "/fr/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Boîtes de nuit, arène d'Arena War et Diamond Casino."
    badge: "10 intérieurs"
cards:
  - title: "Installation"
    url: "/fr/installation.html"
    placeholder: "basics"
    text: "Deux minutes : un dossier, une ligne dans server.cfg."
  - title: "Menu en jeu"
    url: "/fr/menu.html"
    placeholder: "tool"
    text: "Le menu /ipl : modifiez n'importe quel lieu en jeu, avec des photos."
  - title: "API développeur"
    url: "/fr/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Exports serveur et client, avec un exemple Lua pour chacun."
  - title: "Outil de debug"
    url: "/fr/debug-tool.html"
    placeholder: "tutorial"
    text: "Vérifier les lieux en jeu : dump, point d'entrée, téléportation."
  - title: "Intérieurs"
    url: "/fr/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Chaque intérieur avec son id, ses coordonnées, ses styles et ses entity sets."
    badge: "270"
  - title: "Migrer depuis bob74_ipl"
    url: "/fr/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Quel id disdev-ipl remplace chaque objet bob74_ipl."
  - title: "Configuration"
    url: "/fr/configuration.html"
    placeholder: "resource"
    text: "Facultatif : groupes de lieux, styles et lieux à laisser tranquilles."
  - title: "Commande console"
    url: "/fr/console-command.html"
    placeholder: "library"
    text: "Modifiez n'importe quel lieu depuis la console du serveur."
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Tous les intérieurs et états de carte de GTA V et GTA Online dans une seule ressource FiveM gratuite. Ajoutez-la et chaque intérieur du monde normal est chargé avec un style par défaut propre. Une API serveur change le style de n'importe quel intérieur, et tous les joueurs voient la même chose.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/fr/installation.html' | relative_url }}">Installation</a><a class="btn btn-outline" href="{{ '/fr/interiors/' | relative_url }}">Intérieurs</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>intérieurs</li><li><b>31</b>familles</li><li><b>14</b>langues</li><li><b>MIT</b>licence</li></ul>
</div>

{: .warning }
Pas encore testé en jeu. La version 1.0.0 n'est pas publiée : le catalogue et le code passent les tests hors ligne, la vérification en jeu a lieu avant la première version.

- **270 intérieurs** dans 31 familles, du jeu de base à The Kortz Center Heist (build du jeu 3889).
- **Autonome** : fonctionne avec ESX, QBCore, Qbox, n'importe quel autre framework ou aucun. Pas de base de données, pas de dépendance.
- **Synchronisé par le serveur** : les joueurs qui arrivent plus tard voient les mêmes styles ; vues par joueur pour les scripts d'habitation.
- **Gratuit et open source** sous licence MIT, utilisable dans des scripts payants.

## Parcourir par type de lieu

Sept types de lieux, du jeu de base à la dernière mise à jour de GTA Online. Ouvrez-en un pour voir ses familles, puis chaque lieu avec son id, ses styles et le code à copier.

{% include cards.html items=page.cards_kinds %}

## Documentation

{% include cards.html items=page.cards %}

## Installation en 2 minutes

Mettez le dossier `disdev-ipl` dans votre dossier `resources`, puis dans `server.cfg` (après avoir retiré `ensure bob74_ipl` ou tout autre chargeur d'IPL) :

```cfg
ensure disdev-ipl
```

Détails : [Installation](installation.md).

## Pourquoi DisDev IPL plutôt que bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), de Bob74, est le chargeur d'IPL historique de FiveM et la référence que nous avons étudiée lieu par lieu. DisDev IPL garde ce qu'il fait et ajoute ce qui suit. Chiffres comptés dans notre catalogue et dans bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Comment on a compté |
|---|---:|---:|---|
| **Lieux** | 172 | **270** (+98) | Entrées de notre catalogue ; pour bob74_ipl, celles dont les sources citent un fichier de bob74_ipl (pull requests ouvertes non comptées). |
| **Entity sets** | 870 | **1292** (+422) | Noms d'entity sets distincts de notre catalogue ; pour bob74_ipl, ceux qui sont aussi écrits dans ses fichiers Lua. |
| **Noms d'IPL** | 369 | **629** (+260) | Noms d'IPL distincts de notre catalogue ; pour bob74_ipl, ceux qui sont aussi écrits dans ses fichiers Lua. |
| **Yachts** | 2 | **44** (+42) | Lieux dont l'id contient « yacht » ; pour bob74_ipl, ceux qu'il charge. |
| **États du monde de l'histoire** | 0 | **12** (+12) | Lieux <code>world.state.*</code> (états de la carte posés par les missions de l'histoire) ; pour bob74_ipl, ceux qu'il charge. |

### Ce que DisDev IPL ajoute

- **Menu en jeu `/ipl`** : chaque lieu avec des photos du jeu (galerie), un panneau sur place pour le modifier, et le code à copier dans votre propre script.
- **Réglages enregistrés par le serveur** : ce que vous choisissez dans le menu, la console ou l'API reste après un redémarrage, sans modifier de fichier.
- **Plus de lieux** : yachts privés, Terrorbyte, Avenger, sous-marin, silo et IAA du Doomsday, l'enceinte de Cayo Perico, arène et atelier d'Arena War, coulisses du braquage du Diamond Casino, bornes de l'arcade, états du monde de l'histoire.
- **Sources du jeu pour chaque lieu** : chaque entrée cite d'où viennent ses données (fichiers et scripts du jeu), et des contrôles automatiques (format du catalogue, lieux, tests hors ligne) tournent à chaque changement.
- **Options seulement dans le bon style** : une option que le jeu n'a que dans certains styles n'est proposée que dans ces styles.
- **Téléportation sur un sol** : le point d'entrée mesuré, sinon un sol trouvé sous le lieu.
- **Exports documentés** : 9 exports serveur et 10 exports client, une seule forme pour tous les lieux, chacun avec sa signature et un exemple sur la page [API développeur](api.md).
- **Outils de debug** : `/ipldebug` avec `dump` (état de chaque lieu autour de vous), `entry` (mesurer un point d'entrée), `find` (objet de la carte le plus proche d'un modèle) et `pictures`.
- **Site de documentation en 14 langues** ; menu en jeu en anglais et en français.

### Migrer depuis bob74_ipl en 2 minutes

Dans `server.cfg`, retirez `ensure bob74_ipl` et ajoutez `ensure disdev-ipl` : chaque lieu du monde normal est chargé avec son style par défaut, rien d'autre à faire. Les objets de bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) n'ont pas de copie du même nom : chacun correspond à un id du catalogue, et `SetStyle(id, choices)` remplace ses appels de style. La [page de migration](migrate-from-bob74.md) donne l'id de chaque objet.

## Liens

- Code source et versions : [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Aide et actualités : [Discord](https://discord.gg/DrSNm7w7tP) (ouvrez un ticket)
- Soutenir les ressources gratuites : [Patreon](https://www.patreon.com/disdevoff)
- Plus de données GTA V pour les développeurs : [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Mentions

DisDev IPL n'est ni affilié à Rockstar Games ou Take-Two Interactive, ni approuvé, parrainé ou soutenu par eux. Il ne contient aucun fichier du jeu : chaque IPL, intérieur et entity set est chargé par son nom depuis le jeu du joueur. Les images ne sont jamais stockées sur ce site ; les liens pointent vers le GTA Wiki.

<p class="dd-note-small">Les illustrations de la bannière et des cartes ont été générées par IA (ChatGPT) : ce ne sont pas des œuvres de Rockstar. Les images sont liées depuis le GTA Wiki (ses textes sont sous CC BY-SA 3.0), jamais stockées sur ce site. Elles appartiennent à Rockstar Games.</p>
