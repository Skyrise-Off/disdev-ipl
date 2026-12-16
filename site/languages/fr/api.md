---
title: "API développeur"
icon: "code"
nav_order: 6
permalink: "/fr/api.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API développeur

Tous les exports s'appellent avec `exports['disdev-ipl']:Name(...)`. Les ids d'intérieurs, styles, variantes et options sont sur chaque page d'intérieur du [catalogue](interiors/index.md) ; la table des choix est décrite dans [Configuration](configuration.md#choices).

- **Les exports serveur** décident pour tous les joueurs : synchronisés par les state bags, conservés après un redémarrage (sauf `persist = false`).
- **Les exports client** sont locaux à un joueur : aperçu, état prêt, n'importe quel IPL.
- **L'ordre de démarrage n'a pas d'importance** : un appel fait avant que disdev-ipl soit prêt est conservé et exécuté dès qu'il l'est (il renvoie `true, 'queued'`).
- **Chaque appel est vérifié** : un appel invalide ne change rien et renvoie `false` avec une raison. Aucun client ne peut modifier l'état partagé : il n'y a aucun événement réseau venant des clients.

## Exports serveur

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Définit des choix pour tous les joueurs. `choices` est fusionné avec ce qui est déjà défini. `opts.persist = false` garde le changement seulement jusqu'au prochain redémarrage.

```lua
local ok, reason, detail = exports['disdev-ipl']:SetStyle('executive.office.arcadius', {
    style = 'rich',
    options = { booze = true, cash_01 = true },
})
if not ok then print(reason, detail) end
```

### GetStyle

```lua
choices, reason = exports['disdev-ipl']:GetStyle(id)
```

Renvoie les choix effectifs (tous les champs remplis, défauts fusionnés), ou `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Supprime les choix définis par l'API ou la console pour cet intérieur : retour à `config.lua`, puis au défaut du catalogue.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled et IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Charge (`true`) ou décharge (`false`) un intérieur pour tous les joueurs. Les intérieurs qui partagent le même lieu (`exclusiveWith`) se déchargent mutuellement. `IsEnabled` vaut `true` seulement si l'intérieur est activé et disponible sur ce build. Les pièces que le jeu a toujours sur la carte n'ont pas d'interrupteur (`switchable` vaut `false` dans `GetInterior`) : `SetEnabled(id, false)` répond `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Choix vus par un seul joueur (par exemple le propriétaire d'un appartement et les invités à qui vous donnez aussi la vue). Des `choices` à `nil` effacent la vue. Les vues sont supprimées quand le joueur se déconnecte.

```lua
-- the owner and a guest see the same decoration
for _, playerId in ipairs({ owner, guest }) do
    exports['disdev-ipl']:SetPlayerView(playerId, 'apartment.penthouse.eclipse1', { style = 'regal' })
end
-- back to the shared style
exports['disdev-ipl']:SetPlayerView(guest, 'apartment.penthouse.eclipse1', nil)
```

### ListInteriors

```lua
list = exports['disdev-ipl']:ListInteriors(filter)
```

`filter` est facultatif : `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Chaque élément : `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Arcade (`casinoheist.arcade.main`) : la machine de la diseuse de bonne aventure qui cache l'escalier du sous-sol, fermée (`false`) ou ouverte (`true`, la valeur d'usine), la même pour tous les joueurs et conservée comme un changement de la console (`opts.persist = false` : jusqu'au prochain redémarrage). Raccourci de `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Branchez-le sur vos propres règles (propriétaire de l'arcade, métier, objet...) : DisDev IPL ne décide jamais qui peut l'ouvrir.

```lua
-- votre ressource, côté serveur : le propriétaire ouvre le passage secret
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

L'entrée complète du catalogue et son état : les champs de `ListInteriors` plus `coords` (vector3), `entry` (vector4 ou nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` et `choices` (choix effectifs).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Raisons

| Raison | Signification |
|---|---|
| `unknown_interior` | L'id n'est pas dans le catalogue. |
| `invalid_choice` | Une valeur n'est pas autorisée ; `detail` est le message avec les valeurs possibles. Rien n'a été appliqué. |
| `needs_build` | L'intérieur demande un build du jeu plus récent ; `detail` est ce build. |
| `enhanced_only` | L'intérieur n'existe que sur GTA V Enhanced. |
| `disabled` | L'intérieur est dans `Config.Disabled`. |
| `not_switchable` | Le lieu fait toujours partie de la carte, rien ne changerait ; `detail` est l'id du lieu avec lequel il vient, s'il y en a un (une pièce de l'île de Cayo Perico). |
| `invalid_player` | `SetPlayerView` a reçu un joueur qui n'est pas connecté. |
| `too_many_views` | Trop de vues pour ce joueur. |
| `not_ready` | Trop d'appels en attente pendant le démarrage de disdev-ipl. |

### Événement serveur

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Exports client

### Preview et EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Montre des choix à ce joueur seulement, pour un instant (une boutique de décoration). L'aperçu est supprimé quand le joueur quitte l'intérieur, ou avec `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Les choix appliqués pour ce joueur, ou `nil, 'not_active'` si l'intérieur n'est pas chargé.

### IsReady et OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` appelle `cb(interiorHandle)` une seule fois, quand l'intérieur est chargé et configuré (tout de suite s'il l'est déjà). Utilisez-le pour placer vos propres objets.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

L'id du catalogue de l'intérieur géré à ces coordonnées, ou `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl et UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

N'importe quel IPL du jeu, avec une vérification du build quand il est connu. Local à ce joueur. Les noms d'IPL sont listés sur [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors et GetInterior

Comme côté serveur, avec la disponibilité vérifiée sur le jeu de ce joueur, plus `conflict` (un MLO personnalisé a été trouvé à cet endroit) et, dans `GetInterior`, `ready`.

### Événement client

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
