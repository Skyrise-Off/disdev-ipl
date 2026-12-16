---
title: "Ihre erste Änderung"
icon: "target"
nav_order: 4
permalink: "/de/first-change.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Ihre erste Änderung

Beispiel: den Stil des Nachtclubs ändern, im Spiel oder in einer Datei.

## 1. Im Spiel

Geben Sie `/ipl` im Spiel ein, suchen Sie „Nachtclub“ und wählen Sie einen Stil. Die Änderung gilt sofort für alle Spieler und bleibt nach einem Neustart erhalten. Der Bereich „Code“ liefert die Zeile Ihrer Auswahl.

## 2. In der Datei config.lua

Öffnen Sie `disdev-ipl/config.lua` und fügen Sie diese Zeile hinzu:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Anwenden

Starten Sie die Ressource mit `restart disdev-ipl` in der Serverkonsole neu. Eine Änderung über das Menü oder per Befehl bleibt stärker als `config.lua`, bis Sie „Zurücksetzen“ drücken.

{: .note }
Als Nächstes: Die Seite jedes Ortes listet alles auf, was Sie ändern können, mit einer Zeile zum Kopieren.
