---
title: "Instrument de depanare"
icon: "target"
nav_order: 7
permalink: "/ro/debug-tool.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Instrument de depanare

Un mic instrument din joc pentru verificarea interioarelor: în ce interior ești, ce entity set-uri sunt active și o teleportare de la un interior al catalogului la următorul. Este dezactivat implicit și nu costă nimic cât timp este dezactivat: comanda doar răspunde că este dezactivat și nu rulează niciun thread.

## Activare

În `server.cfg` sau în consola serverului (`setr` trimite valoarea jucătorilor):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Dezactivează-l la loc cu `setr disdev_ipl_debug false`. Ține-l dezactivat pe un server live: orice jucător ar putea folosi teleportarea.

## Comenzi

| Comandă | Ce face |
|---|---|
| `/ipldebug` | Afișează sau ascunde panoul. |
| `/ipldebug next` | Te teleportează la următorul interior din catalog disponibil pe build-ul tău. |
| `/ipldebug prev` | Te teleportează la cel anterior. |
| `/ipldebug tp <id>` | Te teleportează la un interior, de exemplu `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Afișează linia `entry` a locului în care te afli, cu poziția și direcția ta, pentru a-i înregistra punctul de intrare. |
| `/ipldebug find <model> [radius]` | Afișează în consola F8 etichetele `hideModel:` și `object:` ale celui mai apropiat obiect de hartă al acelui model (rază implicită 30 m, cel mult 200 m). Doar obiecte (uși, props), nu clădiri fixe. |
| `/ipldebug dump` | Trimite în consola serverului starea fiecărui loc din jurul tău așa cum o vede jocul: interioare, entity seturi, IPL-uri, timecycle-uri, obiecte. |
| `/ipldebug pictures [family]` | Verifică fiecare imagine a meniului, apoi deschide un vizualizator. Tastat din nou: îl închide. |

Teleportarea duce la punctul de intrare măsurat al locului; altfel la un punct candidat din fișierele jocului când există o podea sub el; altfel la o podea găsită la coordonatele sale.

## Panoul

- build-ul jocului și platforma (Legacy sau Enhanced);
- `outside` cu poziția ta, sau handle-ul interiorului și hash-ul numelui lui;
- id-ul și numele din catalog, sau `not in the catalogue`;
- archetype-ul așteptat, cu `DIFFERENT (custom MLO?)` când interiorul găsit aici nu este cel din joc;
- entity set-urile acestui interior active acum;
- stilul și nuanța curente și dacă interiorul este gata.

## Raportează o problemă

Ai găsit o gaură în podea, un interior gol sau întunecat ori un stil implicit greșit? Deschide un issue pe [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) cu id-ul, build-ul jocului și ce arată panoul.
