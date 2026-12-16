---
title: "La tua prima modifica"
icon: "target"
nav_order: 4
permalink: "/it/first-change.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# La tua prima modifica

Esempio: cambiare lo stile della discoteca, nel gioco o in un file.

## 1. Nel gioco

Scrivi `/ipl` nel gioco, cerca «Discoteca» e scegli uno stile. La modifica vale subito per tutti i giocatori e resta dopo un riavvio. La parte «Codice» ti dà la riga della tua scelta.

## 2. Nel file config.lua

Apri `disdev-ipl/config.lua` e aggiungi questa riga:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Applica

Riavvia la risorsa con `restart disdev-ipl` nella console del server. Una modifica fatta dal menu o con un comando prevale su `config.lua` finché non premi «Reimposta».

{: .note }
Poi: la pagina di ogni luogo elenca tutto ciò che puoi cambiare, con una riga da copiare.
