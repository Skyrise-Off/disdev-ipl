---
title: "Menu in de game"
nav_order: 3
permalink: "/nl/menu.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menu in de game `/ipl`

{: .warning }
Het menu en plekken uit meerdere families zijn in de game gecontroleerd, niet alle 270.

Typ `/ipl` in de game om het menu te openen. Het toont elke plek van de catalogus met afbeeldingen uit de game en laat je die wijzigen. Wat je kiest geldt voor alle spelers en blijft na een herstart bewaard (`Config.Persist`). Het menu is er in het Engels en Frans en volgt de taal van de game.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Het menu in een testweergave in de browser: de afbeeldingen van de game bestaan alleen in de game, hier zijn het plaatshouders.</figcaption></figure>

{: .note }
Wie het mag gebruiken: spelers met de ACE `command.ipl`, dezelfde die het [consolecommando](console-command.md) in de F8-console geeft.

## Wat je kunt doen

- **Een plek vinden**: kies links een familie of typ in het zoekvak. Het filter “Modified” toont de plekken die afwijken van hun instelling in `config.lua`.
- **Zien voor je kiest**: elke stijl, variant en optie toont een afbeelding van de website van de game als de game er een heeft.
- **Wijzigen**: zet een plek aan of uit, kies een stijl, een tint, een variant of een optie, of typ de naam op een bord. De wijziging geldt direct voor alle spelers.
- **Geen schakelaar bij sommige plekken**: de game heeft deze ruimtes altijd op de kaart, dus het menu toont alleen hun opties. Als een ruimte blijft staan nadat zijn plek is uitgezet, of als een andere plek een deel ervan geladen houdt, zegt het menu dat.
- **Ongedaan maken**: “Undo” na een wijziging, “Reset” voor één plek, “Reset all” voor alle plekken.
- **Ter plekke bewerken**: sta je in een plek, dan opent “Edit on the spot” een klein paneel aan de zijkant van het scherm. Je blijft lopen; de toets F3 (aanpasbaar in de FiveM-toetsinstellingen) wisselt tussen muis en game.
- **De code kopiëren**: het onderdeel “Code” schrijft je keuzes als regels voor `config.lua`, als serverscript of als natives voor een clientscript, klaar om te plakken.
- **Ernaartoe gaan**: teleporteert je naar de plek, alleen voor admins die de [debugtool](debug-tool.md) mogen gebruiken.
