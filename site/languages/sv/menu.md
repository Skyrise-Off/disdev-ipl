---
title: "Meny i spelet"
nav_order: 3
permalink: "/sv/menu.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Meny i spelet `/ipl`

{: .warning }
Menyn och platser från flera familjer har kontrollerats i spelet, inte alla 270.

Skriv `/ipl` i spelet för att öppna menyn. Den listar varje plats i katalogen med bilder från spelet och låter dig ändra den. Det du väljer gäller för alla spelare och finns kvar efter en omstart (`Config.Persist`). Menyn finns på engelska och franska och följer spelets språk.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Menyn i en testrendering i webbläsaren: spelets bilder finns bara i spelet, här är de platshållare.</figcaption></figure>

{: .note }
Vem som kan använda den: spelare med ACE `command.ipl`, samma som öppnar [konsolkommandot](console-command.md) i F8-konsolen.

## Vad du kan göra

- **Hitta en plats**: välj en familj till vänster eller skriv i sökrutan. Filtret “Modified” listar platserna som skiljer sig från sin inställning i `config.lua`.
- **Se innan du väljer**: varje stil, variant och alternativ visar en bild från spelets webbplats när spelet har en.
- **Ändra den**: slå på eller av en plats, välj en stil, en nyans, en variant eller ett alternativ, eller skriv namnet som visas på en skylt. Ändringen gäller direkt för alla spelare.
- **Ingen brytare på vissa platser**: spelet har alltid dessa rum på kartan, så menyn visar bara deras alternativ. När ett rum finns kvar efter att platsen stängts av, eller när en annan plats håller en del av det laddat, säger menyn det.
- **Ångra**: “Undo” efter en ändring, “Reset” för en plats, “Reset all” för alla platser.
- **Redigera på plats**: när du står i en plats öppnar “Edit on the spot” en liten panel vid sidan av skärmen. Du fortsätter gå; tangenten F3 (kan ändras i FiveM:s tangentinställningar) växlar mellan musen och spelet.
- **Kopiera koden**: delen “Code” skriver dina val som rader för `config.lua`, som serverskript eller som natives för ett klientskript, redo att klistra in.
- **Gå dit**: teleporterar dig till platsen, bara för admins som får använda [felsökningsverktyget](debug-tool.md).
