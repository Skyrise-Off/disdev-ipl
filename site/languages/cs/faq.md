---
title: "FAQ"
icon: "book"
nav_order: 10
permalink: "/cs/faq.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FAQ

## Funguje to s ESX, QBCore nebo Qbox?

Ano. disdev-ipl nevolá žádný framework ani inventář. Funguje stejně s jakýmkoli frameworkem i bez něj.

## Bylo to testováno ve hře?

Zčásti. Menu a místa z několika rodin byly ověřeny ve hře, ne každé místo. Katalog a kód procházejí také offline testy. Pokud byl interiér ověřen jednotlivě, jeho stránka ukazuje build.

## Můžu si nechat bob74_ipl?

Ne, spouštěj jen jeden loader IPL: dva loadery bojují o stejné interiéry. disdev-ipl vypíše varování, když je spuštěn bob74_ipl (nebo jiný známý resource IPL). Viz [Přechod z bob74_ipl](migrate-from-bob74.md).

## Můj server má vlastní MLO na stejném místě jako interiér

Když katalog zná archetyp interiéru, každý klient ho porovná s interiérem nalezeným na tom místě a jiný nechá nedotčený. Mnoho záznamů zatím nemá archetyp zaznamenaný (jejich stránka to říká): pro ně přidej id do `Config.Disabled`. Viz [Konfigurace](configuration.md).

## Na mém serveru chybí interiér

Zadej `ipl info` v konzoli serveru: přeskočené interiéry jsou vypsány s důvodem. Nejčastější je build hry: zvyš `sv_enforceGameBuild` na minimální build uvedený na stránce interiéru.

## Obsahuje soubory hry?

Ne. Každý IPL, interiér a entity set se načítá podle názvu z vlastní hry hráče. Názvy IPL a entity setů jsou fakta ze hry.

## Kolik to stojí na klientovi?

Resource je navržen na 0.00 ms v klidu: entity sety, odstíny a nápisy se použijí jen tehdy, když se hráč přiblíží k interiéru. Ve hře se to zatím neměřilo.

## Může hráč změnit to, co vidí ostatní?

Ne. Sdílený stav zapisuje jen server (funguje se `sv_stateBagStrictMode true`) a z klientů nevede žádný síťový event. Hráč může vždy změnit to, co ukazuje jeho vlastní hra, což se nikoho jiného netýká.

## Jak načtu Cayo Perico nebo North Yankton?

Nastav `Config.Groups.cayoperico = true` nebo `Config.Groups.northyankton = true` v `config.lua`. Oba jsou ve výchozím stavu vypnuté, protože mění mapu daleko za hranice jednoho interiéru.

## Jak vrátím každou změnu provedenou z konzole?

Zadej `ipl reset all` v konzoli serveru.

## Funguje to na GTA V Enhanced?

Resource Enhanced rozpozná a obsah jen pro Enhanced na Legacy přeskočí. Enhanced běží jen na nejnovějším buildu, takže je tam dostupný celý katalog. Na Enhanced zatím netestováno.

## Můžu to použít v placeném skriptu?

Ano. Licence MIT to umožňuje; zachovej oznámení o licenci. Tvůj skript může před voláním exportů zkontrolovat `GetResourceState('disdev-ipl') == 'started'`.

## Kde získám pomoc?

Na [Discordu DisDev](https://discord.gg/DrSNm7w7tP) (otevři ticket) nebo přes issue na [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
