# Migrer depuis bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, par Bob74) donne un objet client par lieu. disdev-ipl donne un id par intérieur et la même API pour tous, décidée par le serveur.

## Étapes

1. Dans `server.cfg`, retirez ou commentez `ensure bob74_ipl`, et ajoutez `ensure disdev-ipl`. Ne lancez pas les deux : ils se disputent les mêmes intérieurs (disdev-ipl affiche un avertissement si bob74_ipl est démarré).
2. Si vous aviez modifié des fichiers de bob74_ipl pour changer des styles, définissez les mêmes styles dans `Config.Interiors` ou avec la [commande console](console-command.md).
3. Si vous aviez commenté des lieux pour garder un MLO personnalisé, ajoutez leurs ids à `Config.Disabled` (voir [Configuration](configuration.md)).
4. Dans vos scripts, remplacez les objets bob74_ipl par les exports de disdev-ipl (tableau ci-dessous).

## Avant et après

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Les noms de styles, d'options et de variantes sont sur chaque page d'intérieur ; beaucoup gardent les noms utilisés par bob74_ipl (par exemple les neuf styles de bureau). Un script client qui n'a besoin que d'un changement local peut utiliser `Preview` (voir [API développeur](api.md)).

## Objets et ids

D'après la version 2.7.1 de bob74_ipl. Un objet bob74_ipl peut couvrir plusieurs intérieurs disdev-ipl (par exemple les trois niveaux et l'atelier d'un garage de PDG).

@@BOB74_TABLE@@

@@WHY@@
