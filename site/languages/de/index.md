---
title: "Startseite"
nav_order: 1
permalink: "/de/"
cards_kinds:
  - title: "Basisspiel und Story"
    url: "/de/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Kartenkorrekturen, Läden, Krankenhäuser, die Häuser der Story und North Yankton."
    badge: "62 Interiors"
  - title: "Wohnungen und Häuser"
    url: "/de/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Apartments, High-Life-Wohnungen, Penthäuser, Stelzenhäuser und Verstecke."
    badge: "31 Interiors"
  - title: "Yachten"
    url: "/de/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Jede private Yacht von GTA Online mit ihren Stilen und Ausstattungen."
    badge: "42 Interiors"
  - title: "Büros und Agenturen"
    url: "/de/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "CEO-Büros, Agenturen, Lagerhallen und die Orte des Money-Fronts-Updates."
    badge: "26 Interiors"
  - title: "Kriminelle Geschäfte"
    url: "/de/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Clubhäuser, Garagen, Bunker, Hangars, Werkstätten und Labore."
    badge: "51 Interiors"
  - title: "Überfälle und Basen"
    url: "/de/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Planungsräume der Überfälle, die Doomsday-Anlage, der Casino-Tresor, Cayo Perico und das Kortz Center."
    badge: "48 Interiors"
  - title: "Clubs, Arena und Casino"
    url: "/de/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Nachtclubs, die Arena von Arena War und das Diamond Casino."
    badge: "10 Interiors"
cards:
  - title: "Installation"
    url: "/de/installation.html"
    placeholder: "basics"
    text: "Zwei Minuten: ein Ordner, eine Zeile in server.cfg."
  - title: "Menü im Spiel"
    url: "/de/menu.html"
    placeholder: "tool"
    text: "Das Menü /ipl: jeden Ort im Spiel ändern, mit Bildern."
  - title: "Entwickler-API"
    url: "/de/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Server- und Client-Exports, jeweils mit einem Lua-Beispiel."
  - title: "Debug-Tool"
    url: "/de/debug-tool.html"
    placeholder: "tutorial"
    text: "Orte im Spiel prüfen: Dump, Eingangspunkt, Teleport."
  - title: "Interiors"
    url: "/de/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Jedes Interior mit ID, Koordinaten, Stilen und Entity Sets."
    badge: "270"
  - title: "Von bob74_ipl wechseln"
    url: "/de/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Welche disdev-ipl-ID jedes bob74_ipl-Objekt ersetzt."
  - title: "Konfiguration"
    url: "/de/configuration.html"
    placeholder: "resource"
    text: "Optional: Gruppen von Orten, Stile und Orte, die unberührt bleiben."
  - title: "Konsolenbefehl"
    url: "/de/console-command.html"
    placeholder: "library"
    text: "Jeden Ort über die Server-Konsole ändern."
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Jedes Interior und jeder Kartenzustand von GTA V und GTA Online in einer kostenlosen FiveM-Resource. Füge sie hinzu, und jedes Interior der normalen Welt wird mit einem sauberen Standardstil geladen. Eine Server-API ändert den Stil jedes Interiors, und alle Spieler sehen dasselbe.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/de/installation.html' | relative_url }}">Installation</a><a class="btn btn-outline" href="{{ '/de/interiors/' | relative_url }}">Interiors</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>Interiors</li><li><b>31</b>Familien</li><li><b>14</b>Sprachen</li><li><b>MIT</b>Lizenz</li></ul>
</div>

{: .warning }
Noch nicht im Spiel getestet. Version 1.0.0 ist nicht veröffentlicht: Der Katalog und der Code bestehen die Offline-Tests, die Prüfung im Spiel kommt vor der ersten Version.

- **270 Interiors** in 31 Familien, vom Basisspiel bis zu The Kortz Center Heist (Spiel-Build 3889).
- **Standalone**: funktioniert mit ESX, QBCore, Qbox, jedem anderen Framework oder ohne. Keine Datenbank, keine Abhängigkeit.
- **Vom Server synchronisiert**: Spieler, die später beitreten, sehen dieselben Stile; Ansichten pro Spieler für Housing-Scripts.
- **Kostenlos und Open Source** unter der MIT License, auch in kostenpflichtigen Scripts nutzbar.

## Nach Art des Ortes stöbern

Sieben Arten von Orten, vom Basisspiel bis zum neuesten GTA-Online-Update. Öffne eine, um ihre Familien zu sehen, dann jeden Ort mit ID, Stilen und Code zum Kopieren.

{% include cards.html items=page.cards_kinds %}

## Dokumentation

{% include cards.html items=page.cards %}

## In 2 Minuten installieren

Lege den Ordner `disdev-ipl` in deinen Ordner `resources`, dann in `server.cfg` (nachdem du `ensure bob74_ipl` oder einen anderen IPL-Loader entfernt hast):

```cfg
ensure disdev-ipl
```

Details: [Installation](installation.md).

## Warum DisDev IPL statt bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) von Bob74 ist der historische IPL-Loader von FiveM und die Referenz, die wir Ort für Ort untersucht haben. DisDev IPL behält, was es tut, und ergänzt Folgendes. Zahlen gezählt in unserem Katalog und in bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Wie gezählt |
|---|---:|---:|---|
| **Orte** | 172 | **270** (+98) | Einträge unseres Katalogs; für bob74_ipl die, deren Quellen eine Datei von bob74_ipl nennen (offene Pull Requests nicht gezählt). |
| **Entity Sets** | 870 | **1292** (+422) | Verschiedene Entity-Set-Namen unseres Katalogs; für bob74_ipl die, die auch in seinen Lua-Dateien stehen. |
| **IPL-Namen** | 369 | **629** (+260) | Verschiedene IPL-Namen unseres Katalogs; für bob74_ipl die, die auch in seinen Lua-Dateien stehen. |
| **Yachten** | 2 | **44** (+42) | Orte mit „yacht“ in der ID; für bob74_ipl die, die es lädt. |
| **Weltzustände der Story** | 0 | **12** (+12) | Orte <code>world.state.*</code> (Kartenzustände der Story-Missionen); für bob74_ipl die, die es lädt. |

### Was DisDev IPL ergänzt

- **Menü im Spiel `/ipl`**: jeder Ort mit Bildern aus dem Spiel (Galerie), ein Panel vor Ort zum Ändern und der Code zum Kopieren in dein eigenes Skript.
- **Vom Server gespeicherte Einstellungen**: was du im Menü, in der Konsole oder per API wählst, bleibt nach einem Neustart erhalten, ohne eine Datei zu bearbeiten.
- **Mehr Orte**: private Yachten, Terrorbyte, Avenger, U-Boot, Silo und IAA aus Doomsday, das Anwesen auf Cayo Perico, Arena und Werkstatt von Arena War, die Hinterräume des Diamond-Casino-Überfalls, Arcade-Automaten, Weltzustände der Story.
- **Spielquellen für jeden Ort**: jeder Eintrag nennt die Herkunft seiner Daten (Spieldateien und -skripte), und automatische Prüfungen (Katalogformat, Orte, Offline-Tests) laufen bei jeder Änderung.
- **Optionen nur im passenden Stil**: eine Option, die das Spiel nur in manchen Stilen hat, wird nur dort angeboten.
- **Teleport auf einen Boden**: der gemessene Eingangspunkt, sonst ein Boden unter dem Ort.
- **Dokumentierte Exports**: 9 Server- und 10 Client-Exports, eine Form für alle Orte, jeder mit Signatur und Beispiel auf der Seite [Entwickler-API](api.md).
- **Debug-Werkzeuge**: `/ipldebug` mit `dump` (Zustand jedes Ortes um dich herum), `entry` (Eingangspunkt messen), `find` (nächstes Kartenobjekt eines Modells) und `pictures`.
- **Dokumentationsseite in 14 Sprachen**; Menü im Spiel auf Englisch und Französisch.

### In 2 Minuten von bob74_ipl wechseln

Entferne in `server.cfg` `ensure bob74_ipl` und füge `ensure disdev-ipl` hinzu: jeder Ort der normalen Welt wird mit seinem Standardstil geladen, sonst ist nichts zu tun. Die Objekte von bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) haben keine gleichnamige Kopie: jedes entspricht einer Katalog-ID, und `SetStyle(id, choices)` ersetzt seine Stilaufrufe. Die [Umstiegsseite](migrate-from-bob74.md) nennt die ID jedes Objekts.

## Links

- Quellcode und Releases: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Hilfe und Neuigkeiten: [Discord](https://discord.gg/DrSNm7w7tP) (Ticket öffnen)
- Die kostenlosen Resources unterstützen: [Patreon](https://www.patreon.com/disdevoff)
- Mehr GTA-V-Daten für Entwickler: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Hinweis

DisDev IPL steht in keiner Verbindung zu Rockstar Games oder Take-Two Interactive und wird von diesen weder genehmigt, gesponsert noch unterstützt. Es enthält keine Datei des Spiels: Jedes IPL, jedes Interior und jedes Entity Set wird per Name aus dem eigenen Spiel des Spielers geladen. Bilder werden nie auf dieser Seite gespeichert; Links führen zum GTA Wiki.

<p class="dd-note-small">Die Illustrationen des Banners und der Karten wurden mit KI (ChatGPT) erzeugt: Es sind keine Artworks von Rockstar. Die Bilder sind vom GTA Wiki verlinkt (dessen Texte stehen unter CC BY-SA 3.0) und werden nie auf dieser Seite gespeichert. Sie gehören Rockstar Games.</p>
