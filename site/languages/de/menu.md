---
title: "Menü im Spiel"
nav_order: 3
permalink: "/de/menu.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menü im Spiel `/ipl`

{: .warning }
Das Menü und Orte aus mehreren Familien wurden im Spiel geprüft, nicht alle 270.

Gib im Spiel `/ipl` ein, um das Menü zu öffnen. Es listet jeden Ort des Katalogs mit Bildern aus dem Spiel auf und lässt dich ihn ändern. Was du wählst, gilt für alle Spieler und bleibt nach einem Neustart erhalten (`Config.Persist`). Das Menü gibt es auf Englisch und Französisch und folgt der Sprache des Spiels.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Das Menü in einer Test-Darstellung im Browser: Die Bilder des Spiels gibt es nur im Spiel, hier sind es Platzhalter.</figcaption></figure>

{: .note }
Wer es benutzen kann: Spieler mit dem ACE `command.ipl`, demselben, der den [Konsolenbefehl](console-command.md) in der F8-Konsole freigibt.

## Was du tun kannst

- **Einen Ort finden**: Wähle links eine Familie oder tippe ins Suchfeld. Der Filter „Modified“ zeigt die Orte, die von ihrer Einstellung in `config.lua` abweichen.
- **Vor der Wahl sehen**: Jeder Stil, jede Variante und jede Option zeigt ein Bild der Spiele-Website, wenn das Spiel eines hat.
- **Ändern**: Einen Ort ein- oder ausschalten, einen Stil, eine Tönung, eine Variante oder eine Option wählen oder den Namen eintippen, der auf einem Schild steht. Die Änderung gilt sofort für alle Spieler.
- **Kein Schalter bei manchen Orten**: Das Spiel hat diese Räume immer auf der Karte, das Menü zeigt deshalb nur ihre Optionen. Bleibt ein Raum nach dem Ausschalten seines Ortes bestehen oder hält ein anderer Ort einen Teil davon geladen, sagt das Menü es.
- **Rückgängig**: „Undo“ nach einer Änderung, „Reset“ für einen Ort, „Reset all“ für alle Orte.
- **Vor Ort bearbeiten**: Wenn du in einem Ort stehst, öffnet „Edit on the spot“ ein kleines Panel am Bildschirmrand. Du läufst weiter; die Taste F3 (in den FiveM-Tasteneinstellungen änderbar) wechselt zwischen Maus und Spiel.
- **Code kopieren**: Der Teil „Code“ schreibt deine Auswahl als Zeilen für `config.lua`, als Server-Skript oder als Natives für ein Client-Skript, fertig zum Einfügen.
- **Hingehen**: Teleportiert dich zum Ort, nur für Admins, die das [Debug-Werkzeug](debug-tool.md) benutzen dürfen.
