---
title: "Vanilla Unicorn"
parent: "Story mode"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/story.html"
permalink: "/ro/places/vanilla-unicorn.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vanilla Unicorn

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.club.stripclub/1-full.webp' | relative_url }}" alt="Vanilla Unicorn, captură de ecran din joc" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.club.stripclub/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.club.stripclub/2-card.webp' | relative_url }}" alt="Vanilla Unicorn, vedere 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.club.stripclub/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.club.stripclub/3-card.webp' | relative_url }}" alt="Vanilla Unicorn, vedere 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturi din joc realizate de DisDev. Conținutul jocului © Rockstar Games / Take-Two Interactive. Aceste imagini nu sunt sub licența MIT.</figcaption></figure>

<p class="dd-place-sentence">Face parte din „Base game” (Story mode).</p>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt> <dd><span class="dd-code"><code>vector3(128.79, -1292.1, 27.89)</code><button type="button" class="vcopy" data-copy="vector3(128.79, -1292.1, 27.89)" data-done="Copiat" aria-label="Copiază vector3(128.79, -1292.1, 27.89)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punct de intrare</dt> <dd><span class="dd-code"><code>vector4(126.12, -1278.51, 29.27, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(126.12, -1278.51, 29.27, 0.0)" data-done="Copiat" aria-label="Copiază vector4(126.12, -1278.51, 29.27, 0.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punct candidat luat din fișierele jocului, încă nemăsurat în joc</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.club.stripclub</code><button type="button" class="vcopy" data-copy="story.club.stripclub" data-done="Copiat" aria-label="Copiază story.club.stripclub" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce poți schimba {#change}

### Pornește-l sau oprește-l

Încărcat implicit: Da.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Fiecare buton copiază o linie completă care funcționează singură (script de server, aceleași alegeri ca în config.lua). Exemplul complet de mai jos le grupează pe toate.

### Opțiuni

| Opțiune | Încărcat implicit | Linie de copiat |
|---|---|---|
| Trevor’s mess | Nu | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['story.club.stripclub'] = {
    options = {
        trevormess = false, -- Trevor’s mess
    },
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)

-- client: pune-ți propriile obiecte când interiorul este gata
exports['disdev-ipl']:OnReady('story.club.stripclub', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>world</code></dd> </div><div><dt>Pachet DLC</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Build minim</dt> <dd><code>1</code></dd> </div><div><dt>Încărcat implicit</dt> <dd>Da</dd> </div><div><dt>Poate fi dezactivat</dt> <dd>Da</dd> </div><div><dt>Archetype</dt> <dd><code>v_strip3</code></dd> </div><div><dt>Rază</dt> <dd><code>60</code></dd> </div><div><dt>Verificat în joc</dt> <dd><span class="muted">Netestat încă în joc</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetStripClubObject</code></dd> </div></dl>

**IPL-uri**

- Încăpere încărcată de joc (eliminată la dezactivare): <code>lr_sc1_04_interior_v_strip3_milo_</code>

**Opțiuni**

| Opțiune | Încărcat implicit | Entity set-uri |
|---|---|---|
| <code>trevormess</code> | Nu | <code>V_19_Trevor_Mess</code> |

- Surse: <code>S2</code> <code>S6:bob74_ipl/gtav/stripclub</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vanilla%20Unicorn" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
