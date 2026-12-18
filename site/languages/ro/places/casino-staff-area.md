---
title: "Casino staff area"
parent: "The Diamond Casino Heist"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/casinoheist.html"
permalink: "/ro/places/casino-staff-area.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Casino staff area

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casinoheist.back.main/1-full.webp' | relative_url }}" alt="Casino staff area, captură de ecran din joc" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casinoheist.back.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.back.main/2-card.webp' | relative_url }}" alt="Casino staff area, vedere 2" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturi din joc realizate de DisDev. Conținutul jocului © Rockstar Games / Take-Two Interactive. Aceste imagini nu sunt sub licența MIT.</figcaption></figure>

<p class="dd-place-sentence">Face parte din „The Diamond Casino Heist” (The Diamond Casino Heist).</p>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt> <dd><span class="dd-code"><code>vector3(2523.4, -270.0, -58.7)</code><button type="button" class="vcopy" data-copy="vector3(2523.4, -270.0, -58.7)" data-done="Copiat" aria-label="Copiază vector3(2523.4, -270.0, -58.7)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punct de intrare</dt> <dd><span class="dd-code"><code>vector4(2517.65, -263.4, -55.12, 10.3)</code><button type="button" class="vcopy" data-copy="vector4(2517.65, -263.4, -55.12, 10.3)" data-done="Copiat" aria-label="Copiază vector4(2517.65, -263.4, -55.12, 10.3)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punct candidat luat din fișierele jocului, încă nemăsurat în joc</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casinoheist.back.main</code><button type="button" class="vcopy" data-copy="casinoheist.back.main" data-done="Copiat" aria-label="Copiază casinoheist.back.main" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce poți schimba {#change}

### Pornește-l sau oprește-l

Încărcat implicit: Da.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Fiecare buton copiază o linie completă care funcționează singură (script de server, aceleași alegeri ca în config.lua). Exemplul complet de mai jos le grupează pe toate.

### Opțiuni

| Opțiune | Încărcat implicit | Linie de copiat |
|---|---|---|
| laundrydamage | Nu | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['casinoheist.back.main'] = {
    options = {
        laundrydamage = false, -- laundrydamage
    },
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)

-- client: pune-ți propriile obiecte când interiorul este gata
exports['disdev-ipl']:OnReady('casinoheist.back.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>online</code></dd> </div><div><dt>Pachet DLC</dt> <dd><code>mpheist3</code> <span class="muted">The Diamond Casino Heist</span></dd> </div><div><dt>Build minim</dt> <dd><code>2060</code></dd> </div><div><dt>Încărcat implicit</dt> <dd>Da</dd> </div><div><dt>Poate fi dezactivat</dt> <dd>Da</dd> </div><div><dt>Archetype</dt> <dd><code>ch_dlc_casino_back</code></dd> </div><div><dt>Rază</dt> <dd><code>80</code></dd> </div><div><dt>Verificat în joc</dt> <dd><span class="muted">Netestat încă în joc</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nu este în bob74_ipl</span></dd> </div></dl>

**IPL-uri**

- Încăpere încărcată de joc (eliminată la dezactivare): <code>ch_int_placement_ch_interior_3_dlc_casino_back_milo_</code>

**Opțiuni**

| Opțiune | Încărcat implicit | Entity set-uri |
|---|---|---|
| <code>laundrydamage</code> | Nu | <code>Casino_Back_Laundry_Damage</code> |

- Note: Not in bob74. coords and archetype from S5 fm_mission_controller (ch_DLC_Casino_Back). S5: the finale shows Casino_Back_Laundry_Damage when the crew came through the laundry (state after the break-in), and switches it off at cleanup.
- Surse: <code>S2</code> <code>S5:fm_mission_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20staff%20area" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
