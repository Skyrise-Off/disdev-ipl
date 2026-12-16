---
title: "Home"
nav_order: 1
permalink: "/it/"
cards_kinds:
  - title: "Gioco base e storia"
    url: "/it/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Correzioni della mappa, negozi, ospedali, le case della modalità storia e North Yankton."
    badge: "62 interni"
  - title: "Abitazioni"
    url: "/it/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Appartamenti, case High Life, attici, case su palafitte e nascondigli."
    badge: "31 interni"
  - title: "Yacht"
    url: "/it/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Ogni yacht privato di GTA Online, con i suoi stili e i suoi allestimenti."
    badge: "42 interni"
  - title: "Uffici e agenzie"
    url: "/it/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "Uffici da CEO, agenzie, magazzini e i luoghi dell’aggiornamento Money Fronts."
    badge: "26 interni"
  - title: "Attività criminali"
    url: "/it/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Sedi dei biker, garage, bunker, hangar, officine e laboratori."
    badge: "51 interni"
  - title: "Colpi e basi"
    url: "/it/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Sale di pianificazione dei colpi, la struttura Doomsday, il caveau del Casino, Cayo Perico e il Kortz Center."
    badge: "48 interni"
  - title: "Club, arena e casinò"
    url: "/it/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Night club, l’arena di Arena War e il Diamond Casino."
    badge: "10 interni"
cards:
  - title: "Installazione"
    url: "/it/installation.html"
    placeholder: "basics"
    text: "Due minuti: una cartella, una riga in server.cfg."
  - title: "Menu in gioco"
    url: "/it/menu.html"
    placeholder: "tool"
    text: "Il menu /ipl: cambia qualsiasi luogo in gioco, con le immagini."
  - title: "API per sviluppatori"
    url: "/it/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Export server e client, con un esempio Lua per ciascuno."
  - title: "Strumento di debug"
    url: "/it/debug-tool.html"
    placeholder: "tutorial"
    text: "Controllare i luoghi in gioco: dump, punto di ingresso, teletrasporto."
  - title: "Interni"
    url: "/it/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Ogni interno con id, coordinate, stili ed entity set."
    badge: "270"
  - title: "Passare da bob74_ipl"
    url: "/it/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Quale id disdev-ipl sostituisce ogni oggetto di bob74_ipl."
  - title: "Configurazione"
    url: "/it/configuration.html"
    placeholder: "resource"
    text: "Facoltativo: gruppi di luoghi, stili e luoghi da lasciare intatti."
  - title: "Comando da console"
    url: "/it/console-command.html"
    placeholder: "library"
    text: "Cambia qualsiasi luogo dalla console del server."
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Tutti gli interni e gli stati della mappa di GTA V e GTA Online in un'unica risorsa FiveM gratuita. Aggiungila e ogni interno del mondo normale viene caricato con uno stile predefinito pulito. Un'API server cambia lo stile di qualsiasi interno e tutti i giocatori vedono la stessa cosa.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/it/installation.html' | relative_url }}">Installazione</a><a class="btn btn-outline" href="{{ '/it/interiors/' | relative_url }}">Interni</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interni</li><li><b>31</b>famiglie</li><li><b>14</b>lingue</li><li><b>MIT</b>licenza</li></ul>
</div>

{: .warning }
Non ancora testato in gioco. La versione 1.0.0 non è stata rilasciata: il catalogo e il codice superano i test offline, la verifica in gioco viene prima della prima versione.

- **270 interni** in 31 famiglie, dal gioco base a The Kortz Center Heist (build del gioco 3889).
- **Standalone**: funziona con ESX, QBCore, Qbox, qualsiasi altro framework o nessuno. Nessun database, nessuna dipendenza.
- **Sincronizzato dal server**: chi entra dopo vede gli stessi stili; viste per singolo giocatore per gli script di housing.
- **Gratuito e open source** con licenza MIT, utilizzabile in script a pagamento.

## Sfoglia per tipo di luogo

Sette tipi di luoghi, dal gioco base all'ultimo aggiornamento di GTA Online. Aprine uno per vedere le sue famiglie, poi ogni luogo con id, stili e codice da copiare.

{% include cards.html items=page.cards_kinds %}

## Documentazione

{% include cards.html items=page.cards %}

## Installazione in 2 minuti

Metti la cartella `disdev-ipl` nella cartella `resources`, poi in `server.cfg` (dopo aver tolto `ensure bob74_ipl` o qualsiasi altro loader di IPL):

```cfg
ensure disdev-ipl
```

Dettagli: [Installazione](installation.md).

## Perché DisDev IPL invece di bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), di Bob74, è il caricatore di IPL storico di FiveM e il riferimento che abbiamo studiato luogo per luogo. DisDev IPL mantiene ciò che fa e aggiunge quanto segue. Numeri contati nel nostro catalogo e in bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Come abbiamo contato |
|---|---:|---:|---|
| **Luoghi** | 172 | **270** (+98) | Voci del nostro catalogo; per bob74_ipl, quelle le cui fonti citano un file di bob74_ipl (pull request aperte non contate). |
| **Entity set** | 870 | **1292** (+422) | Nomi distinti di entity set del nostro catalogo; per bob74_ipl, quelli scritti anche nei suoi file Lua. |
| **Nomi di IPL** | 369 | **629** (+260) | Nomi distinti di IPL del nostro catalogo; per bob74_ipl, quelli scritti anche nei suoi file Lua. |
| **Yacht** | 2 | **44** (+42) | Luoghi con «yacht» nell'id; per bob74_ipl, quelli che carica. |
| **Stati del mondo della storia** | 0 | **12** (+12) | Luoghi <code>world.state.*</code> (stati della mappa impostati dalle missioni della storia); per bob74_ipl, quelli che carica. |

### Cosa aggiunge DisDev IPL

- **Menu di gioco `/ipl`**: ogni luogo con immagini del gioco (galleria), un pannello sul posto per modificarlo e il codice da copiare nel tuo script.
- **Impostazioni salvate dal server**: ciò che scegli nel menu, nella console o con l'API resta dopo un riavvio, senza modificare file.
- **Più luoghi**: yacht privati, Terrorbyte, Avenger, sottomarino, silo e IAA di Doomsday, il complesso di Cayo Perico, arena e officina di Arena War, le aree interne del colpo al Diamond Casino, cabinati della sala giochi, stati del mondo della storia.
- **Fonti del gioco per ogni luogo**: ogni voce indica da dove vengono i suoi dati (file e script del gioco), e controlli automatici (formato del catalogo, luoghi, test offline) girano a ogni modifica.
- **Opzioni solo nello stile giusto**: un'opzione che il gioco ha solo in alcuni stili viene proposta solo in quegli stili.
- **Teletrasporto su un pavimento**: il punto d'ingresso misurato, altrimenti un pavimento trovato sotto il luogo.
- **Export documentati**: 9 export server e 10 export client, un'unica forma per tutti i luoghi, ciascuno con firma ed esempio nella pagina [API per sviluppatori](api.md).
- **Strumenti di debug**: `/ipldebug` con `dump` (stato di ogni luogo intorno a te), `entry` (misurare un punto d'ingresso), `find` (oggetto della mappa più vicino di un modello) e `pictures`.
- **Sito di documentazione in 14 lingue**; menu di gioco in inglese e francese.

### Passare da bob74_ipl in 2 minuti

In `server.cfg`, togli `ensure bob74_ipl` e aggiungi `ensure disdev-ipl`: ogni luogo del mondo normale viene caricato con il suo stile predefinito, nient'altro da fare. Gli oggetti di bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) non hanno una copia con lo stesso nome: ognuno corrisponde a un id del catalogo, e `SetStyle(id, choices)` sostituisce le sue chiamate di stile. La [pagina di migrazione](migrate-from-bob74.md) dà l'id di ogni oggetto.

## Link

- Codice sorgente e release: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Aiuto e novità: [Discord](https://discord.gg/DrSNm7w7tP) (apri un ticket)
- Sostieni le risorse gratuite: [Patreon](https://www.patreon.com/disdevoff)
- Altri dati su GTA V per sviluppatori: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Avviso

DisDev IPL non è affiliato a Rockstar Games o Take-Two Interactive, né approvato, sponsorizzato o sostenuto da loro. Non include nessun file del gioco: ogni IPL, interno ed entity set viene caricato per nome dal gioco del giocatore. Le immagini non sono mai salvate su questo sito; i link rimandano al GTA Wiki.

<p class="dd-note-small">Le illustrazioni del banner e delle schede sono state generate con l'IA (ChatGPT): non sono artwork di Rockstar. Le immagini sono collegate dal GTA Wiki (i suoi testi sono sotto CC BY-SA 3.0) e non vengono mai salvate su questo sito. Appartengono a Rockstar Games.</p>
