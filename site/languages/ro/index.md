---
title: "Acasă"
nav_order: 1
permalink: "/ro/"
cards_kinds:
  - title: "Jocul de bază și povestea"
    url: "/ro/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Corecturi ale hărții, magazine, spitale, casele din modul poveste și North Yankton."
    badge: "62 interioare"
  - title: "Locuințe"
    url: "/ro/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Apartamente, locuințe High Life, penthouse-uri, case pe piloni și ascunzători."
    badge: "31 interioare"
  - title: "Iahturi"
    url: "/ro/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Fiecare iaht privat din GTA Online, cu stilurile și amenajările lui."
    badge: "42 interioare"
  - title: "Birouri și agenții"
    url: "/ro/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "Birouri CEO, agenții, depozite și locurile din actualizarea Money Fronts."
    badge: "26 interioare"
  - title: "Afaceri criminale"
    url: "/ro/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Sedii de motocicliști, garaje, buncăre, hangare, ateliere și laboratoare."
    badge: "51 interioare"
  - title: "Jafuri și baze"
    url: "/ro/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Camere de planificare a jafurilor, instalația Doomsday, seiful Casino-ului, Cayo Perico și Kortz Center."
    badge: "48 interioare"
  - title: "Cluburi, arenă și cazinou"
    url: "/ro/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Cluburi de noapte, arena din Arena War și Diamond Casino."
    badge: "10 interioare"
cards:
  - title: "Instalare"
    url: "/ro/installation.html"
    placeholder: "basics"
    text: "Două minute: un folder, o linie în server.cfg."
  - title: "Meniu în joc"
    url: "/ro/menu.html"
    placeholder: "tool"
    text: "Meniul /ipl: schimbă orice loc în joc, cu imagini."
  - title: "API pentru dezvoltatori"
    url: "/ro/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Export-uri de server și de client, cu un exemplu Lua pentru fiecare."
  - title: "Instrument de depanare"
    url: "/ro/debug-tool.html"
    placeholder: "tutorial"
    text: "Verifică locurile în joc: dump, punct de intrare, teleportare."
  - title: "Interioare"
    url: "/ro/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Fiecare interior cu id-ul, coordonatele, stilurile și entity set-urile lui."
    badge: "270"
  - title: "Migrare de la bob74_ipl"
    url: "/ro/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Ce id disdev-ipl înlocuiește fiecare obiect bob74_ipl."
  - title: "Configurare"
    url: "/ro/configuration.html"
    placeholder: "resource"
    text: "Opțional: grupuri de locuri, stiluri și locuri care rămân neatinse."
  - title: "Comandă de consolă"
    url: "/ro/console-command.html"
    placeholder: "library"
    text: "Schimbă orice loc din consola serverului."
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Toate interioarele și stările hărții din GTA V și GTA Online într-o singură resursă FiveM gratuită. Adaug-o și fiecare interior al lumii normale se încarcă cu un stil implicit curat. Un singur API de server schimbă stilul oricărui interior, iar toți jucătorii văd același lucru.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/ro/installation.html' | relative_url }}">Instalare</a><a class="btn btn-outline" href="{{ '/ro/interiors/' | relative_url }}">Interioare</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interioare</li><li><b>31</b>familii</li><li><b>14</b>limbi</li><li><b>MIT</b>licență</li></ul>
</div>

{: .warning }
Netestat încă în joc. Versiunea 1.0.0 nu este lansată: catalogul și codul trec testele offline, verificarea în joc se face înainte de prima versiune.

- **270 interioare** în 31 familii, de la jocul de bază până la The Kortz Center Heist (build 3889 al jocului).
- **Independent**: funcționează cu ESX, QBCore, Qbox, orice alt framework sau fără niciunul. Fără bază de date, fără dependențe.
- **Sincronizat de server**: jucătorii care intră mai târziu văd aceleași stiluri; vederi per jucător pentru script-urile de locuințe.
- **Gratuit și open source** sub licența MIT, utilizabil în script-uri plătite.

## Răsfoiește după tipul de loc

Șapte tipuri de locuri, de la jocul de bază la ultima actualizare GTA Online. Deschide unul ca să vezi familiile lui, apoi fiecare loc cu id, stiluri și cod de copiat.

{% include cards.html items=page.cards_kinds %}

## Documentație

{% include cards.html items=page.cards %}

## Instalare în 2 minute

Pune folderul `disdev-ipl` în folderul `resources`, apoi în `server.cfg` (după ce ai scos `ensure bob74_ipl` sau orice alt loader de IPL):

```cfg
ensure disdev-ipl
```

Detalii: [Instalare](installation.md).

## De ce DisDev IPL în loc de bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), de Bob74, este încărcătorul de IPL istoric al FiveM și referința pe care am studiat-o loc cu loc. DisDev IPL păstrează ce face și adaugă ce urmează. Cifre numărate în catalogul nostru și în bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Cum am numărat |
|---|---:|---:|---|
| **Locuri** | 172 | **270** (+98) | Intrările catalogului nostru; pentru bob74_ipl, cele ale căror surse citează un fișier bob74_ipl (pull request-urile deschise nu sunt numărate). |
| **Entity seturi** | 870 | **1292** (+422) | Nume distincte de entity seturi din catalogul nostru; pentru bob74_ipl, cele scrise și în fișierele sale Lua. |
| **Nume de IPL** | 369 | **629** (+260) | Nume distincte de IPL din catalogul nostru; pentru bob74_ipl, cele scrise și în fișierele sale Lua. |
| **Iahturi** | 2 | **44** (+42) | Locuri cu „yacht” în id; pentru bob74_ipl, cele pe care le încarcă. |
| **Stări ale lumii din poveste** | 0 | **12** (+12) | Locuri <code>world.state.*</code> (stări ale hărții puse de misiunile poveștii); pentru bob74_ipl, cele pe care le încarcă. |

### Ce adaugă DisDev IPL

- **Meniu în joc `/ipl`**: fiecare loc cu imagini din joc (galerie), un panou pe loc pentru a-l schimba și codul de copiat în propriul script.
- **Setări salvate de server**: ce alegi în meniu, consolă sau API rămâne după o repornire, fără să editezi vreun fișier.
- **Mai multe locuri**: iahturi private, Terrorbyte, Avenger, submarinul, silozul și IAA din Doomsday, complexul de pe Cayo Perico, arena și atelierul din Arena War, zonele din spate ale jafului de la Diamond Casino, aparatele din sala de jocuri, stări ale lumii din poveste.
- **Surse din joc pentru fiecare loc**: fiecare intrare spune de unde vin datele sale (fișiere și scripturi ale jocului), iar controale automate (formatul catalogului, locuri, teste offline) rulează la fiecare schimbare.
- **Opțiuni doar în stilul potrivit**: o opțiune pe care jocul o are doar în unele stiluri este oferită doar în acele stiluri.
- **Teleportare pe o podea**: punctul de intrare măsurat, altfel o podea găsită sub loc.
- **Exporturi documentate**: 9 exporturi de server și 10 de client, o singură formă pentru toate locurile, fiecare cu semnătură și exemplu pe pagina [API pentru dezvoltatori](api.md).
- **Unelte de depanare**: `/ipldebug` cu `dump` (starea fiecărui loc din jurul tău), `entry` (măsurarea unui punct de intrare), `find` (cel mai apropiat obiect de hartă al unui model) și `pictures`.
- **Site de documentație în 14 limbi**; meniul din joc în engleză și franceză.

### Trecerea de la bob74_ipl în 2 minute

În `server.cfg`, scoate `ensure bob74_ipl` și adaugă `ensure disdev-ipl`: fiecare loc al lumii normale se încarcă cu stilul său implicit, nimic altceva de făcut. Obiectele bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) nu au o copie cu același nume: fiecare corespunde unui id din catalog, iar `SetStyle(id, choices)` îi înlocuiește apelurile de stil. [Pagina de migrare](migrate-from-bob74.md) dă id-ul fiecărui obiect.

## Linkuri

- Cod sursă și versiuni: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Ajutor și noutăți: [Discord](https://discord.gg/DrSNm7w7tP) (deschide un ticket)
- Susține resursele gratuite: [Patreon](https://www.patreon.com/disdevoff)
- Mai multe date GTA V pentru dezvoltatori: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Aviz

DisDev IPL nu este afiliat, aprobat, sponsorizat sau recomandat de Rockstar Games sau Take-Two Interactive. Nu conține niciun fișier al jocului: fiecare IPL, interior și entity set se încarcă după nume din jocul propriu al jucătorului. Imaginile nu sunt stocate niciodată pe acest site; linkurile duc la GTA Wiki.

<p class="dd-note-small">Ilustrațiile bannerului și ale cardurilor au fost generate cu IA (ChatGPT): nu sunt grafică Rockstar. Imaginile sunt legate de pe GTA Wiki (textele lui sunt sub CC BY-SA 3.0) și nu sunt niciodată stocate pe acest site. Aparțin Rockstar Games.</p>
