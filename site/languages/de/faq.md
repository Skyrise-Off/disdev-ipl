---
title: "FAQ"
icon: "book"
nav_order: 10
permalink: "/de/faq.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FAQ

## Funktioniert es mit ESX, QBCore oder Qbox?

Ja. disdev-ipl ruft kein Framework und kein Inventar auf. Es funktioniert mit jedem Framework gleich, oder ohne.

## Wurde es im Spiel getestet?

Teilweise. Das Menü und Orte aus mehreren Familien wurden im Spiel geprüft, nicht jeder Ort. Der Katalog und der Code bestehen außerdem die Offline-Tests. Wurde ein Interior einzeln geprüft, zeigt seine Seite den Build.

## Kann ich bob74_ipl behalten?

Nein, nutze nur einen IPL-Loader: Zwei Loader streiten sich um dieselben Interiors. disdev-ipl gibt eine Warnung aus, wenn bob74_ipl (oder eine andere bekannte IPL-Resource) gestartet ist. Siehe [Von bob74_ipl wechseln](migrate-from-bob74.md).

## Mein Server hat ein eigenes MLO am selben Ort wie ein Interior

Wenn der Katalog den Archetyp des Interiors kennt, vergleicht jeder Client ihn mit dem an diesem Ort gefundenen Interior und lässt ein abweichendes unberührt. Bei vielen Einträgen ist der Archetyp noch nicht erfasst (ihre Seite sagt es): Trage in dem Fall die ID in `Config.Disabled` ein. Siehe [Konfiguration](configuration.md).

## Auf meinem Server fehlt ein Interior

Gib `ipl info` in der Serverkonsole ein: Übersprungene Interiors werden mit dem Grund aufgelistet. Der häufigste ist der Spiel-Build: Erhöhe `sv_enforceGameBuild` auf den minimalen Build, der auf der Interior-Seite steht.

## Enthält es Dateien des Spiels?

Nein. Jedes IPL, jedes Interior und jedes Entity Set wird per Name aus dem eigenen Spiel des Spielers geladen. Namen von IPLs und Entity Sets sind Fakten des Spiels.

## Was kostet es auf dem Client?

Die Resource ist auf 0.00 ms im Leerlauf ausgelegt: Entity Sets, Farbtöne und Schilder werden nur angewendet, wenn ein Spieler sich einem Interior nähert. Im Spiel wurde es noch nicht gemessen.

## Kann ein Spieler ändern, was andere sehen?

Nein. Nur der Server schreibt den geteilten Zustand (er funktioniert mit `sv_stateBagStrictMode true`), und es gibt kein Netzwerk-Event von den Clients. Ein Spieler kann immer ändern, was sein eigenes Spiel zeigt, was niemand sonst betrifft.

## Wie lade ich Cayo Perico oder North Yankton?

Setze `Config.Groups.cayoperico = true` oder `Config.Groups.northyankton = true` in `config.lua`. Beide sind standardmäßig aus, weil sie die Karte weit über ein Interior hinaus ändern.

## Wie mache ich jede mit der Konsole getroffene Änderung rückgängig?

Gib `ipl reset all` in der Serverkonsole ein.

## Funktioniert es mit GTA V Enhanced?

Die Resource erkennt Enhanced und überspringt Inhalte nur für Enhanced unter Legacy. Enhanced läuft nur mit dem neuesten Build, daher ist dort der vollständige Katalog verfügbar. Unter Enhanced wurde es noch nicht getestet.

## Kann ich es in einem kostenpflichtigen Script nutzen?

Ja. Die MIT License erlaubt es; behalte den Lizenzhinweis. Dein Script kann `GetResourceState('disdev-ipl') == 'started'` prüfen, bevor es die Exports aufruft.

## Wo bekomme ich Hilfe?

Auf dem [DisDev Discord](https://discord.gg/DrSNm7w7tP) (Ticket öffnen) oder mit einem Issue auf [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
