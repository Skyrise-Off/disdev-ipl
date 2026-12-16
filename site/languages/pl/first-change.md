---
title: "Twoja pierwsza zmiana"
icon: "target"
nav_order: 4
permalink: "/pl/first-change.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Twoja pierwsza zmiana

Przykład: zmiana stylu klubu nocnego w grze lub w pliku.

## 1. W grze

Wpisz `/ipl` w grze, wyszukaj „Klub nocny” i wybierz styl. Zmiana działa od razu dla wszystkich graczy i zostaje po restarcie. Część „Kod” podaje linię z Twoim wyborem.

## 2. W config.lua

Otwórz `disdev-ipl/config.lua` i dodaj tę linię:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Zastosuj

Zrestartuj zasób poleceniem `restart disdev-ipl` w konsoli serwera. Zmiana z menu lub z polecenia ma pierwszeństwo przed `config.lua`, dopóki nie naciśniesz „Resetuj”.

{: .note }
Dalej: strona każdego miejsca wymienia wszystko, co można zmienić, z linią do skopiowania.
