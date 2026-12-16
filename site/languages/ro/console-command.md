---
title: "Comandă de consolă"
icon: "list-details"
nav_order: 5
permalink: "/ro/console-command.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Comandă de consolă `ipl`

O singură comandă de server schimbă orice interior pentru toți jucătorii. Modificările se păstrează după repornire (`Config.Persist`). Fiecare comandă își verifică valorile și răspunde cu o linie: succes sau eroarea cu valorile posibile.

Cine o poate folosi: consola serverului mereu; jucătorii doar cu ACE `command.ipl` (primesc răspunsul în consola F8):

```cfg
add_ace group.admin command.ipl allow
```

## Comenzi

| Comandă | Ce face |
|---|---|
| `ipl info` | Versiune, build al jocului, Legacy sau Enhanced, numărul de interioare active, interioarele sărite cu motivul, alte resurse IPL care rulează, erori de catalog. |
| `ipl list [family]` | Fiecare id de interior cu starea lui (`on`, `off` sau motivul pentru care este sărit) și stilul curent. |
| `ipl style <id> <style>` | Setează stilul. |
| `ipl tint <id> <n>` | Setează nuanța principală. |
| `ipl tint <id> <group> <n>` | Setează un grup de nuanțe. |
| `ipl variant <id> <group> <value>` | Setează o variantă; `none` pentru nicio valoare. |
| `ipl option <id> <option> on` | Activează o opțiune (`off` pentru a o dezactiva). |
| `ipl enable <id>` / `ipl disable <id>` | Încarcă sau descarcă un interior. |
| `ipl reset <id>` | Readuce un interior la valoarea implicită (`config.lua`, apoi catalogul). |
| `ipl reset all` | Șterge toate modificările făcute din consolă sau cu API-ul. |

Id-urile, stilurile, grupurile și opțiunile sunt pe pagina fiecărui interior din [catalog](interiors/index.md).

## Exemple

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Răspunsuri

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Dacă scrii doar `ipl`, sau o comandă cu o valoare lipsă, se afișează linia de utilizare.
