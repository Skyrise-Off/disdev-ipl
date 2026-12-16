---
title: "Vaše první změna"
icon: "target"
nav_order: 4
permalink: "/cs/first-change.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vaše první změna

Příklad: změna stylu nočního klubu ve hře nebo v souboru.

## 1. Ve hře

Napište ve hře `/ipl`, vyhledejte „Noční klub“ a vyberte styl. Změna platí okamžitě pro všechny hráče a zůstane i po restartu. Část „Kód“ vám dá řádek vaší volby.

## 2. V config.lua

Otevřete `disdev-ipl/config.lua` a přidejte tento řádek:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Použijte to

Restartujte zdroj příkazem `restart disdev-ipl` v konzoli serveru. Změna z nabídky nebo příkazem má přednost před `config.lua`, dokud nestisknete „Obnovit“.

{: .note }
Dále: stránka každého místa uvádí vše, co můžete změnit, s řádkem ke zkopírování.
