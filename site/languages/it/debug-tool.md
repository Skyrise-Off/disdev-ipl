---
title: "Strumento di debug"
icon: "target"
nav_order: 9
permalink: "/it/debug-tool.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Strumento di debug

Un piccolo strumento in gioco per controllare gli interni: in quale interno ti trovi, quali entity set sono attivi e un teletrasporto da un interno del catalogo al successivo. È disattivato di default e non costa nulla finché lo è: il comando risponde solo che è disattivato e nessun thread è in esecuzione.

## Attivarlo

In `server.cfg`, o nella console del server (`setr` invia il valore ai giocatori):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Disattivalo di nuovo con `setr disdev_ipl_debug false`. Tienilo disattivato su un server live: tutti i giocatori potrebbero usare il teletrasporto.

## Comandi

| Comando | Cosa fa |
|---|---|
| `/ipldebug` | Mostra o nasconde il pannello. |
| `/ipldebug next` | Ti teletrasporta al prossimo interno del catalogo disponibile sulla tua build. |
| `/ipldebug prev` | Ti teletrasporta al precedente. |
| `/ipldebug tp <id>` | Ti teletrasporta a un interno preciso, per esempio `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Stampa la riga `entry` del luogo in cui ti trovi, con posizione e direzione, per registrarne il punto d'ingresso. |
| `/ipldebug find <model> [radius]` | Stampa nella console F8 i tag `hideModel:` e `object:` dell'oggetto della mappa più vicino di quel modello (raggio di 30 m di default, 200 m al massimo). Solo oggetti (porte, prop), non edifici fissi. |
| `/ipldebug dump` | Invia alla console del server lo stato di ogni luogo intorno a te come lo vede il gioco: interni, entity set, IPL, timecycle, oggetti. |
| `/ipldebug pictures [family]` | Controlla ogni immagine del menu, poi apre un visualizzatore. Digitato di nuovo: lo chiude. |

Il teletrasporto porta al punto d'ingresso misurato del luogo; altrimenti a un punto candidato dei file del gioco quando sotto c'è un pavimento; altrimenti a un pavimento trovato alle sue coordinate.

## Il pannello

- build del gioco e piattaforma (Legacy o Enhanced);
- `outside` con la tua posizione, oppure l'handle dell'interno e l'hash del suo nome;
- l'id e il nome del catalogo, oppure `not in the catalogue`;
- l'archetipo atteso, con `DIFFERENT (custom MLO?)` quando l'interno trovato qui non è quello del gioco;
- gli entity set di questo interno attivi in questo momento;
- lo stile e la tinta attuali, e se l'interno è pronto.

## Segnalare un problema

Hai trovato un buco nel pavimento, un interno vuoto o buio, o uno stile predefinito sbagliato? Apri una issue su [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) con l'id, la tua build del gioco e ciò che mostra il pannello.
