---
title: "Installazione"
nav_order: 2
permalink: "/it/installation.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Installazione

{: .warning }
Non ancora testato in gioco. Questi passaggi descrivono la versione 1.0.0, che non è ancora stata rilasciata.

## Requisiti

- Un server FiveM (FXServer). Non servono framework, database o altre risorse.
- Gli interni disponibili dipendono dalla build del gioco del tuo server, impostata con `sv_enforceGameBuild` in `server.cfg`. Ogni pagina di interno indica la build minima; la build 3889 dà il catalogo completo. Vedi i [comandi del server FiveM](https://docs.fivem.net/docs/server-manual/server-commands/).

## Passaggi

1. Scarica l'ultima release su [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Copia la cartella `disdev-ipl` (quella che contiene `fxmanifest.lua`) nella cartella `resources`.
3. Ferma qualsiasi altro loader di IPL: rimuovi o commenta `ensure bob74_ipl` (due loader di IPL si contendono gli stessi interni).
4. Aggiungi questa riga a `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Avvia il server. La console stampa una riga di riepilogo, per esempio:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Su una build più bassa, la riga indica quanti interni richiedono una build più recente, per esempio `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Non c'è altro da fare: ogni interno del mondo normale viene caricato con il suo stile predefinito. I numeri qui sopra sono esempi; i tuoi dipendono dalla tua build.

## Verifica

Scrivi `ipl info` nella console del server: versione, build del gioco, numero di interni attivi, interni saltati con il motivo e altre risorse IPL in esecuzione. Vedi [Comando da console](console-command.md).

## Dare il comando al tuo staff

La console del server può sempre usare `ipl`. Per permettere a un gruppo di giocatori di usarlo dalla console F8, aggiungi una regola ACE a `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Aggiornamento

Sostituisci la cartella `disdev-ipl` con quella nuova e riavviala. Le scelte fatte con il comando da console o con l'API sono salvate nel KVP della risorsa e restano (vedi `Config.Persist` in [Configurazione](configuration.md)).

## Disinstallazione

Scrivi `ipl reset all` nella console del server per rimuovere le scelte salvate, poi togli `ensure disdev-ipl`.
