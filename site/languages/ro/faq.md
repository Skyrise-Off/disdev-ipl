---
title: "Întrebări frecvente"
icon: "book"
nav_order: 10
permalink: "/ro/faq.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Întrebări frecvente

## Funcționează cu ESX, QBCore sau Qbox?

Da. disdev-ipl nu apelează niciun framework și niciun inventar. Funcționează la fel cu orice framework sau fără niciunul.

## A fost testat în joc?

Parțial. Meniul și locuri din mai multe familii au fost verificate în joc, nu fiecare loc. Catalogul și codul trec și testele offline. Când un interior a fost verificat separat, pagina lui arată build-ul.

## Pot păstra bob74_ipl?

Nu, rulează un singur loader de IPL: două loadere se luptă pentru aceleași interioare. disdev-ipl afișează un avertisment când bob74_ipl (sau altă resursă IPL cunoscută) este pornită. Vezi [Migrare de la bob74_ipl](migrate-from-bob74.md).

## Serverul meu are un MLO custom în același loc cu un interior

Când catalogul cunoaște archetype-ul interiorului, fiecare client îl compară cu interiorul găsit în acel loc și îl lasă neatins pe cel diferit. Multe intrări nu au încă archetype-ul înregistrat (pagina lor spune asta): pentru acestea, adaugă id-ul în `Config.Disabled`. Vezi [Configurare](configuration.md).

## Lipsește un interior de pe serverul meu

Scrie `ipl info` în consola serverului: interioarele sărite sunt listate cu motivul. Cel mai frecvent este build-ul jocului: mărește `sv_enforceGameBuild` până la build-ul minim indicat pe pagina interiorului.

## Conține fișiere ale jocului?

Nu. Fiecare IPL, interior și entity set se încarcă după nume din jocul propriu al jucătorului. Numele IPL-urilor și ale entity set-urilor sunt fapte ale jocului.

## Cât costă pe client?

Resursa este proiectată pentru 0.00 ms în repaus: entity set-urile, nuanțele și panourile se aplică doar când un jucător se apropie de un interior. Nu a fost încă măsurată în joc.

## Poate un jucător să schimbe ce văd ceilalți?

Nu. Doar serverul scrie starea partajată (funcționează cu `sv_stateBagStrictMode true`) și nu există niciun network event dinspre clienți. Un jucător poate oricând să schimbe ce arată propriul joc, ceea ce nu afectează pe nimeni altcineva.

## Cum încarc Cayo Perico sau North Yankton?

Setează `Config.Groups.cayoperico = true` sau `Config.Groups.northyankton = true` în `config.lua`. Ambele sunt dezactivate implicit pentru că schimbă harta mult dincolo de un singur interior.

## Cum anulez toate modificările făcute din consolă?

Scrie `ipl reset all` în consola serverului.

## Funcționează pe GTA V Enhanced?

Resursa detectează Enhanced și sare peste conținutul doar pentru Enhanced pe Legacy. Enhanced rulează doar pe ultimul build, deci tot catalogul este disponibil acolo. Nu a fost încă testat pe Enhanced.

## Îl pot folosi într-un script plătit?

Da. Licența MIT permite acest lucru; păstrează avizul de licență. Script-ul tău poate verifica `GetResourceState('disdev-ipl') == 'started'` înainte de a apela export-urile.

## Unde primesc ajutor?

Pe [Discord-ul DisDev](https://discord.gg/DrSNm7w7tP) (deschide un ticket) sau cu un issue pe [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
