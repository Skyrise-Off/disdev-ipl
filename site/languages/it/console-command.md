---
title: "Comando da console"
icon: "list-details"
nav_order: 5
permalink: "/it/console-command.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Comando da console `ipl`

Un solo comando server cambia qualsiasi interno per tutti i giocatori. Le modifiche restano dopo un riavvio (`Config.Persist`). Ogni comando controlla i suoi valori e risponde con una riga: successo, oppure l'errore con i valori possibili.

Chi può usarlo: sempre la console del server; i giocatori solo con l'ACE `command.ipl` (ricevono la risposta nella loro console F8):

```cfg
add_ace group.admin command.ipl allow
```

## Comandi

| Comando | Cosa fa |
|---|---|
| `ipl info` | Versione, build del gioco, Legacy o Enhanced, numero di interni attivi, interni saltati con il motivo, altre risorse IPL in esecuzione, errori del catalogo. |
| `ipl list [family]` | Ogni id di interno con il suo stato (`on`, `off` o il motivo per cui è saltato) e il suo stile attuale. |
| `ipl style <id> <style>` | Imposta lo stile. |
| `ipl tint <id> <n>` | Imposta la tinta principale. |
| `ipl tint <id> <group> <n>` | Imposta un gruppo di tinte. |
| `ipl variant <id> <group> <value>` | Imposta una variante; `none` per nessun valore. |
| `ipl option <id> <option> on` | Attiva un'opzione (`off` per disattivarla). |
| `ipl enable <id>` / `ipl disable <id>` | Carica o scarica un interno. |
| `ipl reset <id>` | Riporta un interno al suo predefinito (`config.lua`, poi catalogo). |
| `ipl reset all` | Rimuove tutte le modifiche fatte con la console o con l'API. |

Id, stili, gruppi e opzioni sono nella pagina di ogni interno del [catalogo](interiors/index.md).

## Esempi

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Risposte

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Scrivere `ipl` da solo, o un comando con un valore mancante, stampa la riga di utilizzo.
