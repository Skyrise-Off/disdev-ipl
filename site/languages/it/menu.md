---
title: "Menu in gioco"
nav_order: 3
permalink: "/it/menu.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menu in gioco `/ipl`

{: .warning }
Il menu e luoghi di diverse famiglie sono stati verificati in gioco, non tutti i 270.

Digita `/ipl` in gioco per aprire il menu. Elenca ogni luogo del catalogo con le immagini del gioco e ti permette di modificarlo. Ciò che scegli vale per tutti i giocatori e resta dopo un riavvio (`Config.Persist`). Il menu è in inglese e francese e segue la lingua del gioco.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Il menu in un rendering di prova nel browser: le immagini del gioco esistono solo in gioco, qui sono segnaposto.</figcaption></figure>

{: .note }
Chi può usarlo: i giocatori con l’ACE `command.ipl`, lo stesso che abilita il [comando di console](console-command.md) nella console F8.

## Cosa puoi fare

- **Trovare un luogo**: scegli una famiglia a sinistra o scrivi nella casella di ricerca. Il filtro “Modified” elenca i luoghi diversi dalla loro impostazione in `config.lua`.
- **Vedere prima di scegliere**: ogni stile, variante e opzione mostra un’immagine del sito del gioco quando il gioco ce l’ha.
- **Modificarlo**: attiva o disattiva un luogo, scegli uno stile, una tinta, una variante o un’opzione, oppure scrivi il nome mostrato su un’insegna. La modifica vale subito per tutti i giocatori.
- **Nessun interruttore su alcuni luoghi**: il gioco ha sempre queste stanze sulla mappa, quindi il menu mostra solo le loro opzioni. Quando una stanza resta dopo la disattivazione del suo luogo, o quando un altro luogo ne tiene caricata una parte, il menu lo dice.
- **Annullare**: “Undo” dopo una modifica, “Reset” per un luogo, “Reset all” per tutti i luoghi.
- **Modificare sul posto**: quando sei in un luogo, “Edit on the spot” apre un piccolo pannello a lato dello schermo. Continui a camminare; il tasto F3 (modificabile nelle impostazioni dei tasti di FiveM) passa dal mouse al gioco.
- **Copiare il codice**: la parte “Code” scrive le tue scelte come righe per `config.lua`, come script server o come native per uno script client, pronte da incollare.
- **Andarci**: ti teletrasporta nel luogo, solo per gli admin che possono usare lo [strumento di debug](debug-tool.md).
