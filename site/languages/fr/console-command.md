---
title: "Commande console"
icon: "list-details"
nav_order: 7
permalink: "/fr/console-command.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Commande console `ipl`

Une seule commande serveur change n'importe quel intérieur pour tous les joueurs. Les changements sont conservés après un redémarrage (`Config.Persist`). Chaque commande vérifie ses valeurs et répond en une ligne : succès, ou l'erreur avec les valeurs possibles.

Qui peut l'utiliser : la console du serveur toujours ; les joueurs seulement avec l'ACE `command.ipl` (ils reçoivent la réponse dans leur console F8) :

```cfg
add_ace group.admin command.ipl allow
```

## Commandes

| Commande | Ce qu'elle fait |
|---|---|
| `ipl info` | Version, build du jeu, Legacy ou Enhanced, nombre d'intérieurs actifs, intérieurs ignorés avec la raison, autres ressources IPL en cours d'exécution, erreurs du catalogue. |
| `ipl list [family]` | Chaque id d'intérieur avec son état (`on`, `off` ou la raison pour laquelle il est ignoré) et son style actuel. |
| `ipl style <id> <style>` | Définit le style. |
| `ipl tint <id> <n>` | Définit la teinte principale. |
| `ipl tint <id> <group> <n>` | Définit un groupe de teintes. |
| `ipl variant <id> <group> <value>` | Définit une variante ; `none` pour aucune valeur. |
| `ipl option <id> <option> on` | Active une option (`off` pour la désactiver). |
| `ipl enable <id>` / `ipl disable <id>` | Charge ou décharge un intérieur. |
| `ipl reset <id>` | Remet un intérieur à son défaut (`config.lua`, puis catalogue). |
| `ipl reset all` | Supprime tous les changements faits avec la console ou l'API. |

Les ids, styles, groupes et options sont sur chaque page d'intérieur du [catalogue](interiors/index.md).

## Exemples

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Réponses

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Taper `ipl` seul, ou une commande avec une valeur manquante, affiche la ligne d'usage.
