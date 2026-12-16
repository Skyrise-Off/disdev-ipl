---
title: "Configurazione"
icon: "tool"
nav_order: 6
permalink: "/it/configuration.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Configurazione

Non c'è nulla da configurare: con il file `config.lua` così com'è fornito, ogni interno del mondo normale viene caricato con il suo stile predefinito. Il file è breve e commentato; modificalo solo se vuoi qualcosa di diverso.

## Opzioni di config.lua

| Opzione | Tipo | Predefinito | Cosa fa |
|---|---|---|---|
| `Config.Groups.world` | booleano | `true` | Correzioni della mappa e luoghi del gioco base (ospedale Pillbox, lobby della FIB, Vanilla Unicorn...). |
| `Config.Groups.online` | booleano | `true` | Tutti gli interni di GTA Online presenti nella tua build del gioco (uffici, sedi dei club di motociclisti, bunker, nightclub...). |
| `Config.Groups.northyankton` | booleano | `false` | North Yankton, lontano dalla mappa (per le scene). |
| `Config.Groups.cayoperico` | booleano | `false` | L'isola di Cayo Perico (cambia l'oceano, la minimappa e i ped intorno). |
| `Config.Interiors` | tabella `id = choices` | `{}` | Stile, tinta, varianti, opzioni o insegna di un interno. Controllato all'avvio: un valore errato stampa un messaggio chiaro e resta il valore di fabbrica. |
| `Config.Disabled` | lista di id | `{}` | Interni mai toccati. Un MLO personalizzato nello stesso posto viene già rilevato da solo quando il catalogo conosce l'archetipo. |
| `Config.Persist` | booleano | `true` | Mantiene dopo un riavvio le scelte fatte con il comando da console o con l'API (KVP della risorsa, niente SQL). |
| `Config.Signage` | booleano | `true` | Mostra i nomi (organizzazione, club) sugli schermi che il gioco prevede per loro. |

Ogni interno appartiene a un gruppo; la sua pagina nel [catalogo](interiors/index.md) indica il gruppo.

## Esempio

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Sostituire un luogo con il tuo MLO: disattiva questo luogo (il suo id in `Config.Disabled`). DisDev IPL carica ciò che il gioco carica nel suo stato normale, compreso l'interno dell'ospedale Pillbox.

## Scelte {#choices}

La stessa tabella di scelte è usata da `Config.Interiors`, dal comando da console e dall'API. Ogni campo è facoltativo; i nomi si trovano nella pagina dell'interno.

| Campo | Forma | Esempio |
|---|---|---|
| `style` | un valore tra gli stili dell'interno | `style = 'rich'` |
| `tint` | numero intero da 0 al massimo della tinta principale | `tint = 3` |
| `tints` | `{ group = number }` per gli interni con più gruppi di tinte | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` per nessuna | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | testo di al massimo 32 caratteri, per gli interni con un'insegna | `sign = 'My Company'` |

Una scelta con un valore errato viene rifiutata per intero: non viene applicato nulla e la console elenca i valori possibili.

## Priorità

Dalla più forte alla più debole: anteprima locale (`Preview`) > vista del giocatore (`SetPlayerView`) > stato globale (API o console, mantenuto dopo un riavvio) > `Config.Interiors` > predefinito del catalogo.

Quindi uno stile impostato dalla console resta più forte di `config.lua` finché non scrivi `ipl reset <id>`.

## Strumento di debug

```cfg
setr disdev_ipl_debug true
```

Attiva il comando `/ipldebug` per i test (disattivato di default). Vedi [Strumento di debug](debug-tool.md). Non esiste nessun altro convar.
