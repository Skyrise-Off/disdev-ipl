---
title: "FAQ"
icon: "book"
nav_order: 10
permalink: "/fr/faq.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FAQ

## Ça fonctionne avec ESX, QBCore ou Qbox ?

Oui. disdev-ipl n'appelle ni framework ni inventaire. Il fonctionne pareil avec n'importe quel framework, ou aucun.

## A-t-il été testé en jeu ?

En partie. Le menu et des lieux de plusieurs familles ont été vérifiés en jeu, pas tous les lieux. Le catalogue et le code passent aussi les tests hors ligne. Quand un intérieur a été vérifié un par un, sa page indique le build.

## Puis-je garder bob74_ipl ?

Non, n'utilisez qu'un seul chargeur d'IPL : deux chargeurs se disputent les mêmes intérieurs. disdev-ipl affiche un avertissement quand bob74_ipl (ou une autre ressource IPL connue) est démarré. Voir [Migrer depuis bob74_ipl](migrate-from-bob74.md).

## Mon serveur a un MLO personnalisé au même endroit qu'un intérieur

Quand le catalogue connaît l'archétype de l'intérieur, chaque client le compare à l'intérieur trouvé à cet endroit et laisse intact un intérieur différent. Beaucoup d'entrées n'ont pas encore leur archétype enregistré (leur page l'indique) : pour celles-là, ajoutez l'id à `Config.Disabled`. Voir [Configuration](configuration.md).

## Il manque un intérieur sur mon serveur

Tapez `ipl info` dans la console du serveur : les intérieurs ignorés sont listés avec la raison. La plus fréquente est le build du jeu : montez `sv_enforceGameBuild` jusqu'au build minimum indiqué sur la page de l'intérieur.

## Contient-il des fichiers du jeu ?

Non. Chaque IPL, intérieur et entity set est chargé par son nom depuis le jeu du joueur. Les noms d'IPL et d'entity sets sont des faits du jeu.

## Que coûte-t-il côté client ?

La ressource est conçue pour 0,00 ms au repos : les entity sets, teintes et enseignes ne sont appliqués que lorsqu'un joueur s'approche d'un intérieur. Elle n'a pas encore été mesurée en jeu.

## Un joueur peut-il changer ce que les autres voient ?

Non. Seul le serveur écrit l'état partagé (il fonctionne avec `sv_stateBagStrictMode true`), et il n'y a aucun événement réseau venant des clients. Un joueur peut toujours modifier ce que son propre jeu affiche, ce qui n'affecte personne d'autre.

## Comment charger Cayo Perico ou North Yankton ?

Mettez `Config.Groups.cayoperico = true` ou `Config.Groups.northyankton = true` dans `config.lua`. Les deux sont désactivés par défaut parce qu'ils changent la carte bien au-delà d'un seul intérieur.

## Comment annuler tous les changements faits avec la console ?

Tapez `ipl reset all` dans la console du serveur.

## Ça fonctionne sur GTA V Enhanced ?

La ressource détecte Enhanced et ignore sur Legacy le contenu réservé à Enhanced. Enhanced tourne uniquement sur le dernier build, donc tout le catalogue y est disponible. Elle n'a pas encore été testée sur Enhanced.

## Puis-je l'utiliser dans un script payant ?

Oui. La licence MIT l'autorise ; conservez la mention de licence. Votre script peut vérifier `GetResourceState('disdev-ipl') == 'started'` avant d'appeler les exports.

## Où trouver de l'aide ?

Sur le [Discord DisDev](https://discord.gg/DrSNm7w7tP) (ouvrez un ticket), ou avec une issue sur [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
