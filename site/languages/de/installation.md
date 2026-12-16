---
title: "Installation"
nav_order: 2
permalink: "/de/installation.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Installation

{: .warning }
Noch nicht im Spiel getestet. Diese Schritte beschreiben Version 1.0.0, die noch nicht veröffentlicht ist.

## Voraussetzungen

- Ein FiveM-Server (FXServer). Kein Framework, keine Datenbank und keine andere Resource nötig.
- Welche Interiors du bekommst, hängt vom Spiel-Build deines Servers ab, gesetzt mit `sv_enforceGameBuild` in `server.cfg`. Jede Interior-Seite nennt ihren minimalen Build; Build 3889 liefert den vollständigen Katalog. Siehe die [FiveM-Serverbefehle](https://docs.fivem.net/docs/server-manual/server-commands/).

## Schritte

1. Lade das neueste Release auf [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases) herunter.
2. Kopiere den Ordner `disdev-ipl` (den, der `fxmanifest.lua` enthält) in deinen Ordner `resources`.
3. Stoppe jeden anderen IPL-Loader: Entferne oder kommentiere `ensure bob74_ipl` aus (zwei IPL-Loader streiten sich um dieselben Interiors).
4. Füge diese Zeile zu `server.cfg` hinzu:

   ```cfg
   ensure disdev-ipl
   ```

5. Starte den Server. Die Konsole gibt eine Zusammenfassungszeile aus, zum Beispiel:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Bei einem niedrigeren Build nennt die Zeile, wie viele Interiors einen neueren Build brauchen, zum Beispiel `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Mehr ist nicht zu tun: Jedes Interior der normalen Welt wird mit seinem Standardstil geladen. Die Zahlen oben sind Beispiele; deine hängen von deinem Build ab.

## Prüfen

Gib `ipl info` in der Serverkonsole ein: Version, Spiel-Build, Anzahl aktiver Interiors, übersprungene Interiors mit Grund und andere laufende IPL-Resources. Siehe [Konsolenbefehl](console-command.md).

## Den Befehl an dein Team geben

Die Serverkonsole kann `ipl` immer nutzen. Damit eine Spielergruppe ihn in der F8-Konsole nutzen kann, füge eine ACE-Regel in `server.cfg` hinzu:

```cfg
add_ace group.admin command.ipl allow
```

## Aktualisieren

Ersetze den Ordner `disdev-ipl` durch den neuen und starte ihn neu. Auswahlen, die mit dem Konsolenbefehl oder der API getroffen wurden, liegen im KVP der Resource und bleiben erhalten (siehe `Config.Persist` in [Konfiguration](configuration.md)).

## Deinstallieren

Gib `ipl reset all` in der Serverkonsole ein, um die gespeicherten Auswahlen zu entfernen, und entferne dann `ensure disdev-ipl`.
