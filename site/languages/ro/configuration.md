---
title: "Configurare"
icon: "tool"
nav_order: 6
permalink: "/ro/configuration.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Configurare

Nu ai nimic de configurat: cu fișierul `config.lua` așa cum este livrat, fiecare interior al lumii normale se încarcă cu stilul lui implicit. Fișierul este scurt și comentat; schimbă-l doar dacă vrei altceva.

## Opțiunile din config.lua

| Opțiune | Tip | Implicit | Ce face |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Corecții de hartă și locuri din jocul de bază (spitalul Pillbox, lobby-ul FIB, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Fiecare interior GTA Online pe care îl are build-ul tău al jocului (birouri, clubhouse-uri, buncăre, cluburi de noapte...). |
| `Config.Groups.northyankton` | boolean | `false` | North Yankton, departe de hartă (pentru scene). |
| `Config.Groups.cayoperico` | boolean | `false` | Insula Cayo Perico (schimbă oceanul, minimapa și ped-urile din jur). |
| `Config.Interiors` | tabel `id = choices` | `{}` | Stilul, nuanța, variantele, opțiunile sau panoul unui interior. Verificat la pornire: o valoare greșită afișează un mesaj clar și rămâne valoarea din fabrică. |
| `Config.Disabled` | listă de id-uri | `{}` | Interioare la care nu se atinge niciodată. Un MLO custom în același loc este deja detectat singur când catalogul cunoaște archetype-ul. |
| `Config.Persist` | boolean | `true` | Păstrează după repornire alegerile făcute cu comanda de consolă sau cu API-ul (KVP al resursei, fără SQL). |
| `Config.Signage` | boolean | `true` | Afișează numele (organizație, club) pe ecranele pe care jocul le are pentru ele. |

Fiecare interior aparține unui grup; grupul este indicat pe pagina lui din [catalog](interiors/index.md).

## Exemplu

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
Înlocuirea unui loc cu MLO-ul tău: dezactivează acest loc (id-ul său în `Config.Disabled`). DisDev IPL încarcă ce încarcă jocul în starea sa normală, inclusiv interiorul spitalului Pillbox.

## Alegeri {#choices}

Același tabel de alegeri este folosit de `Config.Interiors`, de comanda de consolă și de API. Fiecare câmp este opțional; numele vin de pe pagina interiorului.

| Câmp | Formă | Exemplu |
|---|---|---|
| `style` | o valoare dintre stilurile interiorului | `style = 'rich'` |
| `tint` | număr întreg de la 0 până la maximul nuanței principale | `tint = 3` |
| `tints` | `{ group = number }` pentru interioare cu mai multe grupuri de nuanțe | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` pentru niciuna | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | text de cel mult 32 de caractere, pentru interioarele cu panou | `sign = 'My Company'` |

O alegere cu o singură valoare greșită este refuzată în întregime: nu se aplică nimic, iar consola listează valorile posibile.

## Prioritate

De la cea mai puternică la cea mai slabă: previzualizare locală (`Preview`) > vedere per jucător (`SetPlayerView`) > stare globală (API sau consolă, păstrată după repornire) > `Config.Interiors` > valoarea implicită din catalog.

Deci un stil setat din consolă rămâne mai puternic decât `config.lua` până scrii `ipl reset <id>`.

## Instrument de depanare

```cfg
setr disdev_ipl_debug true
```

Activează comanda `/ipldebug` pentru teste (dezactivată implicit). Vezi [Instrument de depanare](debug-tool.md). Nu există alt convar.
