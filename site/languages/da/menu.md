---
title: "Menu i spillet"
nav_order: 3
permalink: "/da/menu.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menu i spillet `/ipl`

{: .warning }
Menuen og steder fra flere familier er kontrolleret i spillet, ikke alle 270.

Skriv `/ipl` i spillet for at åbne menuen. Den viser hvert sted i kataloget med billeder fra spillet og lader dig ændre det. Det, du vælger, gælder for alle spillere og bevares efter en genstart (`Config.Persist`). Menuen findes på engelsk og fransk og følger spillets sprog.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Menuen i en testgengivelse i browseren: spillets billeder findes kun i spillet, her er de pladsholdere.</figcaption></figure>

{: .note }
Hvem der kan bruge den: spillere med ACE `command.ipl`, den samme, der giver adgang til [konsolkommandoen](console-command.md) i F8-konsollen.

## Hvad du kan gøre

- **Finde et sted**: vælg en familie til venstre eller skriv i søgefeltet. Filteret “Modified” viser de steder, der afviger fra deres indstilling i `config.lua`.
- **Se, før du vælger**: hver stilart, variant og indstilling viser et billede fra spillets websted, når spillet har et.
- **Ændre det**: slå et sted til eller fra, vælg en stilart, en nuance, en variant eller en indstilling, eller skriv navnet på et skilt. Ændringen gælder med det samme for alle spillere.
- **Ingen kontakt på nogle steder**: spillet har altid disse rum på kortet, så menuen viser kun deres valgmuligheder. Når et rum bliver stående, efter at stedet er slået fra, eller når et andet sted holder en del af det indlæst, siger menuen det.
- **Fortryd**: “Undo” efter en ændring, “Reset” for ét sted, “Reset all” for alle steder.
- **Redigere på stedet**: når du står i et sted, åbner “Edit on the spot” et lille panel i siden af skærmen. Du går videre; tasten F3 (kan ændres i FiveM’s tastindstillinger) skifter mellem musen og spillet.
- **Kopiere koden**: delen “Code” skriver dine valg som linjer til `config.lua`, som serverscript eller som natives til et klientscript, klar til at indsætte.
- **Gå derhen**: teleporterer dig til stedet, kun for admins, der må bruge [fejlsøgningsværktøjet](debug-tool.md).
