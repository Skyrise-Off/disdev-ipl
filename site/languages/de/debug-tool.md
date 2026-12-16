---
title: "Debug-Tool"
icon: "target"
nav_order: 7
permalink: "/de/debug-tool.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Debug-Tool

Ein kleines Tool im Spiel zum Prüfen von Interiors: in welchem Interior du bist, welche Entity Sets aktiv sind, und ein Teleport von einem Interior des Katalogs zum nächsten. Es ist standardmäßig aus und kostet nichts, solange es aus ist: Der Befehl antwortet nur, dass es aus ist, und es läuft kein Thread.

## Einschalten

In `server.cfg` oder in der Serverkonsole (`setr` sendet den Wert an die Spieler):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Mit `setr disdev_ipl_debug false` schaltest du es wieder aus. Lass es auf einem Live-Server aus: Jeder Spieler könnte den Teleport nutzen.

## Befehle

| Befehl | Was er bewirkt |
|---|---|
| `/ipldebug` | Zeigt oder versteckt das Panel. |
| `/ipldebug next` | Teleportiert zum nächsten Interior des Katalogs, das in deinem Build verfügbar ist. |
| `/ipldebug prev` | Teleportiert zum vorherigen. |
| `/ipldebug tp <id>` | Teleportiert zu einem Interior, zum Beispiel `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Gibt die `entry`-Zeile des Ortes aus, in dem du stehst, mit Position und Blickrichtung, um seinen Eingangspunkt zu erfassen. |
| `/ipldebug find <model> [radius]` | Gibt in der F8-Konsole die Tags `hideModel:` und `object:` des nächsten Kartenobjekts dieses Modells aus (Radius standardmäßig 30 m, höchstens 200 m). Nur Objekte (Türen, Props), keine festen Gebäude. |
| `/ipldebug dump` | Sendet an die Serverkonsole den Zustand jedes Ortes um dich herum, wie das Spiel ihn sieht: Interiors, Entity Sets, IPLs, Timecycles, Objekte. |
| `/ipldebug pictures [family]` | Prüft jedes Bild des Menüs und öffnet dann einen Betrachter. Erneut eingegeben: schließt ihn. |

Der Teleport führt zum gemessenen Eingangspunkt des Ortes; sonst zu einem Kandidatenpunkt aus den Spieldateien, wenn darunter ein Boden ist; sonst zu einem Boden an seinen Koordinaten.

## Das Panel

- Spiel-Build und Plattform (Legacy oder Enhanced);
- `outside` mit deiner Position, oder das Interior-Handle und sein Name-Hash;
- die Katalog-ID und der Name, oder `not in the catalogue`;
- der erwartete Archetyp, mit `DIFFERENT (custom MLO?)`, wenn das hier gefundene Interior nicht das des Spiels ist;
- die Entity Sets dieses Interiors, die gerade aktiv sind;
- der aktuelle Stil und Farbton und ob das Interior bereit ist.

## Ein Problem melden

Ein Loch im Boden, ein leeres oder dunkles Interior oder ein falscher Standardstil gefunden? Öffne ein Issue auf [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) mit der ID, deinem Spiel-Build und dem, was das Panel zeigt.
