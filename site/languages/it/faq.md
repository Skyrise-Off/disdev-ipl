---
title: "FAQ"
icon: "book"
nav_order: 10
permalink: "/it/faq.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FAQ

## Funziona con ESX, QBCore o Qbox?

Sì. disdev-ipl non chiama nessun framework né inventario. Funziona allo stesso modo con qualsiasi framework, o con nessuno.

## È stato testato in gioco?

In parte. Il menu e luoghi di diverse famiglie sono stati verificati in gioco, non tutti i luoghi. Il catalogo e il codice superano anche i test offline. Quando un interno è stato verificato singolarmente, la sua pagina mostra la build.

## Posso tenere bob74_ipl?

No, usa un solo loader di IPL: due loader si contendono gli stessi interni. disdev-ipl stampa un avviso quando bob74_ipl (o un'altra risorsa IPL nota) è avviato. Vedi [Passare da bob74_ipl](migrate-from-bob74.md).

## Il mio server ha un MLO personalizzato nello stesso posto di un interno

Quando il catalogo conosce l'archetipo dell'interno, ogni client lo confronta con l'interno trovato in quel luogo e lascia intatto uno diverso. Molte voci non hanno ancora l'archetipo registrato (la loro pagina lo dice): per quelle, aggiungi l'id a `Config.Disabled`. Vedi [Configurazione](configuration.md).

## Manca un interno sul mio server

Scrivi `ipl info` nella console del server: gli interni saltati sono elencati con il motivo. Il più comune è la build del gioco: alza `sv_enforceGameBuild` fino alla build minima indicata nella pagina dell'interno.

## Include file del gioco?

No. Ogni IPL, interno ed entity set viene caricato per nome dal gioco del giocatore. I nomi di IPL ed entity set sono fatti del gioco.

## Quanto pesa sul client?

La risorsa è progettata per 0,00 ms a riposo: entity set, tinte e insegne vengono applicati solo quando un giocatore si avvicina a un interno. Non è ancora stata misurata in gioco.

## Un giocatore può cambiare ciò che vedono gli altri?

No. Solo il server scrive lo stato condiviso (funziona con `sv_stateBagStrictMode true`) e non esiste nessun evento di rete dai client. Un giocatore può sempre cambiare ciò che mostra il proprio gioco, senza effetto su nessun altro.

## Come carico Cayo Perico o North Yankton?

Imposta `Config.Groups.cayoperico = true` o `Config.Groups.northyankton = true` in `config.lua`. Entrambi sono disattivati di default perché cambiano la mappa ben oltre un singolo interno.

## Come annullo tutte le modifiche fatte con la console?

Scrivi `ipl reset all` nella console del server.

## Funziona su GTA V Enhanced?

La risorsa rileva Enhanced e salta su Legacy i contenuti solo Enhanced. Enhanced gira solo sull'ultima build, quindi lì è disponibile tutto il catalogo. Non è ancora stata testata su Enhanced.

## Posso usarlo in uno script a pagamento?

Sì. La licenza MIT lo permette; conserva l'avviso di licenza. Il tuo script può controllare `GetResourceState('disdev-ipl') == 'started'` prima di chiamare gli export.

## Dove trovo aiuto?

Sul [Discord DisDev](https://discord.gg/DrSNm7w7tP) (apri un ticket), o con una issue su [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
