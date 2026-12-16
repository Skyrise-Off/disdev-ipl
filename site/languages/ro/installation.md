---
title: "Instalare"
nav_order: 2
permalink: "/ro/installation.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Instalare

{: .warning }
Netestat încă în joc. Acești pași descriu versiunea 1.0.0, care nu este încă lansată.

## Cerințe

- Un server FiveM (FXServer). Nu este nevoie de framework, bază de date sau altă resursă.
- Interioarele pe care le primești depind de build-ul jocului de pe server, setat prin `sv_enforceGameBuild` în `server.cfg`. Pagina fiecărui interior indică build-ul minim; build 3889 oferă tot catalogul. Vezi [comenzile serverului FiveM](https://docs.fivem.net/docs/server-manual/server-commands/).

## Pași

1. Descarcă ultima versiune de pe [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Copiază folderul `disdev-ipl` (cel care conține `fxmanifest.lua`) în folderul `resources`.
3. Oprește orice alt loader de IPL: scoate sau comentează `ensure bob74_ipl` (două loadere de IPL se luptă pentru aceleași interioare).
4. Adaugă această linie în `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Pornește serverul. Consola afișează o linie de sumar, de exemplu:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Pe un build mai mic, linia spune câte interioare au nevoie de un build mai nou, de exemplu `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Nu mai ai nimic de făcut: fiecare interior al lumii normale se încarcă cu stilul lui implicit. Numerele de mai sus sunt exemple; ale tale depind de build.

## Verificare

Scrie `ipl info` în consola serverului: versiune, build al jocului, numărul de interioare active, interioarele sărite cu motivul și celelalte resurse IPL care rulează. Vezi [Comandă de consolă](console-command.md).

## Dă comanda staff-ului

Consola serverului poate folosi mereu `ipl`. Ca un grup de jucători să o poată folosi din consola F8, adaugă o regulă ACE în `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Actualizare

Înlocuiește folderul `disdev-ipl` cu cel nou și repornește-l. Alegerile făcute cu comanda de consolă sau cu API-ul sunt stocate în KVP-ul resursei și rămân (vezi `Config.Persist` în [Configurare](configuration.md)).

## Dezinstalare

Scrie `ipl reset all` în consola serverului pentru a șterge alegerile stocate, apoi scoate `ensure disdev-ipl`.
