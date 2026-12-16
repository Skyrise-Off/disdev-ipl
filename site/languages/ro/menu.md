---
title: "Meniu în joc"
nav_order: 3
permalink: "/ro/menu.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Meniu în joc `/ipl`

{: .warning }
Meniul și locuri din mai multe familii au fost verificate în joc, nu toate cele 270.

Scrie `/ipl` în joc pentru a deschide meniul. Listează fiecare loc din catalog cu imagini din joc și te lasă să-l schimbi. Ce alegi se aplică tuturor jucătorilor și rămâne după o repornire (`Config.Persist`). Meniul este în engleză și franceză și urmează limba jocului.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Meniul într-o randare de test în browser: imaginile jocului există doar în joc, aici sunt înlocuitoare.</figcaption></figure>

{: .note }
Cine îl poate folosi: jucătorii cu ACE `command.ipl`, același care dă acces la [comanda din consolă](console-command.md) în consola F8.

## Ce poți face

- **Găsește un loc**: alege o familie în stânga sau scrie în caseta de căutare. Filtrul „Modified” listează locurile care diferă de setarea lor din `config.lua`.
- **Vezi înainte să alegi**: fiecare stil, variantă și opțiune arată o imagine de pe site-ul jocului când jocul are una.
- **Schimbă**: pornește sau oprește un loc, alege un stil, o nuanță, o variantă sau o opțiune ori scrie numele afișat pe o firmă. Schimbarea se aplică imediat tuturor jucătorilor.
- **Fără comutator la unele locuri**: jocul are mereu aceste încăperi pe hartă, așa că meniul arată doar opțiunile lor. Când o încăpere rămâne după ce locul ei este dezactivat sau când alt loc păstrează încărcată o parte din ea, meniul o spune.
- **Anulează**: „Undo” după o schimbare, „Reset” pentru un loc, „Reset all” pentru toate locurile.
- **Editează pe loc**: când stai într-un loc, „Edit on the spot” deschide un mic panou pe marginea ecranului. Continui să mergi; tasta F3 (modificabilă în setările tastelor FiveM) comută între mouse și joc.
- **Copiază codul**: partea „Code” scrie alegerile tale ca linii pentru `config.lua`, ca script de server sau ca native pentru un script de client, gata de lipit.
- **Mergi acolo**: te teleportează în loc, doar pentru administratorii care pot folosi [instrumentul de depanare](debug-tool.md).
