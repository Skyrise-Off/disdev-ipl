---
title: "Konfiguration"
icon: "tool"
nav_order: 6
permalink: "/de/configuration.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konfiguration

Nichts zu konfigurieren: Mit der mitgelieferten Datei `config.lua` wird jedes Interior der normalen Welt mit seinem Standardstil geladen. Die Datei ist kurz und kommentiert; ändere sie nur, wenn du etwas anderes willst.

## Optionen von config.lua

| Option | Typ | Standard | Was sie bewirkt |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Kartenkorrekturen und Orte des Basisspiels (Pillbox-Krankenhaus, FIB-Lobby, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Jedes GTA-Online-Interior, das dein Spiel-Build hat (Büros, Clubhäuser, Bunker, Nachtclubs...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, weit von der Karte entfernt (für Szenen). |
| `Config.Groups.cayoperico` | boolean | `false` | Die Insel Cayo Perico (ändert den Ozean, die Minimap und die Peds in der Umgebung). |
| `Config.Interiors` | table `id = choices` | `{}` | Stil, Farbton, Varianten, Optionen oder Schild eines Interiors. Beim Start geprüft: Ein falscher Wert gibt eine klare Meldung aus und der Werkswert bleibt. |
| `Config.Disabled` | Liste von IDs | `{}` | Interiors, die nie angefasst werden. Ein eigenes MLO am selben Ort wird von selbst erkannt, wenn der Katalog den Archetyp kennt. |
| `Config.Persist` | boolean | `true` | Die mit dem Konsolenbefehl oder der API getroffenen Auswahlen nach einem Neustart behalten (KVP der Resource, kein SQL). |
| `Config.Signage` | boolean | `true` | Die Namen (Organisation, Club) auf den Bildschirmen zeigen, die das Spiel dafür hat. |

Jedes Interior gehört zu einer Gruppe; seine Seite im [Katalog](interiors/index.md) nennt die Gruppe.

## Beispiel

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Einen Ort durch dein MLO ersetzen: deaktiviere diesen Ort (seine ID in `Config.Disabled`). DisDev IPL lädt, was das Spiel in seinem normalen Zustand lädt, auch das Innere des Pillbox-Krankenhauses.

## Auswahlen {#choices}

Dieselbe Tabelle mit Auswahlen wird von `Config.Interiors`, dem Konsolenbefehl und der API genutzt. Jedes Feld ist optional; die Namen stehen auf der Interior-Seite.

| Feld | Form | Beispiel |
|---|---|---|
| `style` | ein Wert aus den Stilen des Interiors | `style = 'rich'` |
| `tint` | ganze Zahl von 0 bis zum Maximum des Haupt-Farbtons | `tint = 3` |
| `tints` | `{ group = number }` für Interiors mit mehreren Farbton-Gruppen | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` für keine | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | Text mit höchstens 32 Zeichen, für Interiors mit Schild | `sign = 'My Company'` |

Eine Auswahl mit einem falschen Wert wird als Ganzes abgelehnt: Nichts wird angewendet und die Konsole listet die möglichen Werte auf.

## Priorität

Von der stärksten zur schwächsten: lokale Vorschau (`Preview`) > Spieleransicht (`SetPlayerView`) > globaler Zustand (API oder Konsole, nach einem Neustart erhalten) > `Config.Interiors` > Standard des Katalogs.

Ein mit der Konsole gesetzter Stil bleibt also stärker als `config.lua`, bis du `ipl reset <id>` eingibst.

## Debug-Tool

```cfg
setr disdev_ipl_debug true
```

Schaltet den Befehl `/ipldebug` zum Testen ein (standardmäßig aus). Siehe [Debug-Tool](debug-tool.md). Es gibt keine weitere Convar.
