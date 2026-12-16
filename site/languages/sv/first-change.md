---
title: "Din första ändring"
icon: "target"
nav_order: 4
permalink: "/sv/first-change.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Din första ändring

Exempel: ändra nattklubbens stil, i spelet eller i en fil.

## 1. I spelet

Skriv `/ipl` i spelet, sök efter ”Nattklubb” och välj en stil. Ändringen gäller direkt för alla spelare och finns kvar efter en omstart. Delen ”Kod” ger dig raden för ditt val.

## 2. I config.lua

Öppna `disdev-ipl/config.lua` och lägg till den här raden:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Tillämpa

Starta om resursen med `restart disdev-ipl` i serverkonsolen. En ändring som görs i menyn eller med ett kommando väger tyngre än `config.lua` tills du trycker på ”Återställ”.

{: .note }
Nästa steg: sidan för varje plats listar allt du kan ändra, med en rad att kopiera.
