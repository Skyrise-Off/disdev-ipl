---
title: "Vanliga frågor"
icon: "book"
nav_order: 10
permalink: "/sv/faq.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vanliga frågor

## Fungerar det med ESX, QBCore eller Qbox?

Ja. disdev-ipl anropar inget ramverk och inget inventory. Det fungerar likadant med vilket ramverk som helst, eller inget.

## Har det testats i spelet?

Delvis. Menyn och platser från flera familjer har kontrollerats i spelet, inte varje plats. Katalogen och koden klarar också testerna offline. När en interiör har kontrollerats för sig visar dess sida vilken build.

## Kan jag behålla bob74_ipl?

Nej, kör bara en IPL-laddare: två laddare bråkar om samma interiörer. disdev-ipl skriver en varning när bob74_ipl (eller en annan känd IPL-resurs) är startad. Se [Byt från bob74_ipl](migrate-from-bob74.md).

## Min server har en egen MLO på samma plats som en interiör

När katalogen känner till interiörens archetype jämför varje klient den med interiören som hittas på platsen och lämnar en annan orörd. Många poster har ännu inte sin archetype registrerad (deras sida säger det): lägg till id:t i `Config.Disabled` för dem. Se [Konfiguration](configuration.md).

## En interiör saknas på min server

Skriv `ipl info` i serverkonsolen: överhoppade interiörer listas med orsak. Den vanligaste orsaken är spelbuilden: höj `sv_enforceGameBuild` till den lägsta build som visas på interiörens sida.

## Innehåller det filer från spelet?

Nej. Varje IPL, interiör och entity set laddas via namn från spelarens eget spel. Namn på IPL:er och entity sets är fakta om spelet.

## Vad kostar det på klienten?

Resursen är utformad för 0,00 ms i vila: entity sets, nyanser och skyltar tillämpas bara när en spelare kommer nära en interiör. Det har inte mätts i spelet ännu.

## Kan en spelare ändra vad andra ser?

Nej. Bara servern skriver det delade tillståndet (det fungerar med `sv_stateBagStrictMode true`), och det finns inget nätverksevent från klienterna. En spelare kan alltid ändra vad det egna spelet visar, vilket inte påverkar någon annan.

## Hur laddar jag Cayo Perico eller North Yankton?

Sätt `Config.Groups.cayoperico = true` eller `Config.Groups.northyankton = true` i `config.lua`. Båda är avstängda som standard eftersom de ändrar kartan långt utanför en enskild interiör.

## Hur ångrar jag alla ändringar som gjorts med konsolen?

Skriv `ipl reset all` i serverkonsolen.

## Fungerar det på GTA V Enhanced?

Resursen upptäcker Enhanced och hoppar över innehåll som bara finns i Enhanced på Legacy. Enhanced körs bara på den senaste builden, så hela katalogen är tillgänglig där. Det har inte testats på Enhanced ännu.

## Kan jag använda det i ett betalscript?

Ja. MIT-licensen tillåter det; behåll licensmeddelandet. Ditt script kan kontrollera `GetResourceState('disdev-ipl') == 'started'` innan det anropar exports.

## Var får jag hjälp?

På [DisDev Discord](https://discord.gg/DrSNm7w7tP) (öppna en ticket), eller med en issue på [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
