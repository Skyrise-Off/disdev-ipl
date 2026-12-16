---
title: "Instalace"
nav_order: 2
permalink: "/cs/installation.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Instalace

{: .warning }
Ještě netestováno ve hře. Tyto kroky popisují verzi 1.0.0, která zatím není vydána.

## Požadavky

- Server FiveM (FXServer). Není potřeba žádný framework, databáze ani jiný resource.
- Interiéry, které dostaneš, závisí na buildu hry na tvém serveru, nastaveném přes `sv_enforceGameBuild` v `server.cfg`. Stránka každého interiéru uvádí jeho minimální build; build 3889 dává celý katalog. Viz [příkazy serveru FiveM](https://docs.fivem.net/docs/server-manual/server-commands/).

## Kroky

1. Stáhni nejnovější vydání z [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Zkopíruj složku `disdev-ipl` (tu, ve které je `fxmanifest.lua`) do složky `resources`.
3. Zastav každý jiný loader IPL: odstraň nebo zakomentuj `ensure bob74_ipl` (dva loadery IPL bojují o stejné interiéry).
4. Přidej tento řádek do `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Spusť server. Konzole vypíše jeden souhrnný řádek, například:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Na nižším buildu řádek říká, kolik interiérů potřebuje novější build, například `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Nic dalšího není potřeba: každý interiér běžného světa je načten se svým výchozím stylem. Čísla výše jsou příklady; tvoje závisí na buildu.

## Kontrola

Zadej `ipl info` v konzoli serveru: verze, build hry, počet aktivních interiérů, přeskočené interiéry s důvodem a další spuštěné resourcy IPL. Viz [Příkaz konzole](console-command.md).

## Dej příkaz svému týmu

Konzole serveru může `ipl` používat vždy. Aby ho skupina hráčů mohla používat z konzole F8, přidej do `server.cfg` pravidlo ACE:

```cfg
add_ace group.admin command.ipl allow
```

## Aktualizace

Nahraď složku `disdev-ipl` novou a restartuj ji. Volby provedené příkazem konzole nebo přes API jsou uložené v KVP resourcu a zůstanou (viz `Config.Persist` v [Konfiguraci](configuration.md)).

## Odinstalace

Zadej `ipl reset all` v konzoli serveru, aby se uložené volby odstranily, a pak odstraň `ensure disdev-ipl`.
