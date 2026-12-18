---
title: "Arena Workshop (upper level)"
parent: "Arena War"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/arena.html"
permalink: "/ro/places/arena-workshop-upper-level.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Arena Workshop (upper level)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/arena.workshop.upper/1-full.webp' | relative_url }}" alt="Arena Workshop (upper level), captură de ecran din joc" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/arena.workshop.upper/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/2-card.webp' | relative_url }}" alt="Arena Workshop (upper level), vedere 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/arena.workshop.upper/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/3-card.webp' | relative_url }}" alt="Arena Workshop (upper level), vedere 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturi din joc realizate de DisDev. Conținutul jocului © Rockstar Games / Take-Two Interactive. Aceste imagini nu sunt sub licența MIT.</figcaption></figure>

<p class="dd-place-sentence">Face parte din „Arena War” (Arena War).</p>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt> <dd><span class="dd-code"><code>vector3(170.0, 5190.0, 10.0)</code><button type="button" class="vcopy" data-copy="vector3(170.0, 5190.0, 10.0)" data-done="Copiat" aria-label="Copiază vector3(170.0, 5190.0, 10.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punct de intrare</dt> <dd><span class="dd-code"><code>vector4(170.0, 5190.0, 10.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(170.0, 5190.0, 10.0, 0.0)" data-done="Copiat" aria-label="Copiază vector4(170.0, 5190.0, 10.0, 0.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">neînregistrat încă: acest vector4 folosește heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>arena.workshop.upper</code><button type="button" class="vcopy" data-copy="arena.workshop.upper" data-done="Copiat" aria-label="Copiază arena.workshop.upper" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce poți schimba {#change}

### Pornește-l sau oprește-l

Încărcat implicit: Da.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Fiecare buton copiază o linie completă care funcționează singură (script de server, aceleași alegeri ca în config.lua). Exemplul complet de mai jos le grupează pe toate.

### Stil

<div class="dd-style-cards"><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/1-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 1, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 1 <span class="dd-tag">implicit</span></span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/4-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 2, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 2</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/5-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 3, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 3</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/6-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 4, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 4</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/7-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 5, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 5</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/8-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 6, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 6</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/9-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 7, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 7</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/10-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 8, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 8</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/11-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stilul Style 9, captură de ecran din joc" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 9</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div></div>

### Nuanță

valoare de la 1 la 9, implicit 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Variante

**Floor**

<div class="dd-values"><span class="dd-value is-default">B1 <span class="dd-tag">implicit</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['arena.workshop.upper'] = {
    style = 'style01', -- Stil: 9 valori
    tint = 1, -- Nuanță: 1-9
    variants = {
        floor = 'b1', -- Floor: B1 / B2
    },
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })

-- client: pune-ți propriile obiecte când interiorul este gata
exports['disdev-ipl']:OnReady('arena.workshop.upper', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>online</code></dd> </div><div><dt>Pachet DLC</dt> <dd><code>mpchristmas2018</code> <span class="muted">Arena War</span></dd> </div><div><dt>Build minim</dt> <dd><code>1604</code></dd> </div><div><dt>Încărcat implicit</dt> <dd>Da</dd> </div><div><dt>Poate fi dezactivat</dt> <dd>Da</dd> </div><div><dt>Archetype</dt> <dd><code>xs_x18_int_mod2</code></dd> </div><div><dt>Rază</dt> <dd><code>60</code></dd> </div><div><dt>Verificat în joc</dt> <dd><span class="muted">Netestat încă în joc</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nu este în bob74_ipl</span></dd> </div></dl>

**IPL-uri**

- Mereu încărcate: <code>xs_arena_interior_mod_2</code>

**Stiluri**

| Stil | Entity set-uri |
|---|---|
| <code>style01</code> <span class="dd-tag">implicit</span> | <code>Set_Mod2_Style_01</code> |
| <code>style02</code> | <code>Set_Mod2_Style_02</code> |
| <code>style03</code> | <code>Set_Mod2_Style_03</code> |
| <code>style04</code> | <code>Set_Mod2_Style_04</code> |
| <code>style05</code> | <code>Set_Mod2_Style_05</code> |
| <code>style06</code> | <code>Set_Mod2_Style_06</code> |
| <code>style07</code> | <code>Set_Mod2_Style_07</code> |
| <code>style08</code> | <code>Set_Mod2_Style_08</code> |
| <code>style09</code> | <code>Set_Mod2_Style_09</code> |

**Nuanță**: <code>Set_Int_MOD2_B1</code> <code>Set_Int_MOD2_B2</code> <code>Set_Int_MOD2_B_TINT</code> <code>Set_Mod2_Style_01</code> <code>Set_Mod2_Style_02</code> <code>Set_Mod2_Style_03</code> <code>Set_Mod2_Style_04</code> <code>Set_Mod2_Style_05</code> <code>Set_Mod2_Style_06</code> <code>Set_Mod2_Style_07</code> <code>Set_Mod2_Style_08</code> <code>Set_Mod2_Style_09</code> (valoare de la 1 la 9, implicit 1)

**Variante**

| Grup | Valori | Entity set-uri |
|---|---|---|
| <code>floor</code> | <code>b1</code> <span class="dd-tag">implicit</span> | <code>Set_Int_MOD2_B1</code> |
|  | <code>b2</code> | <code>Set_Int_MOD2_B2</code> |

- Note: Not in bob74. S5 (am_mp_arena_garage, levels 1 and 2 = xs_x18_int_mod2 at 170, 5190, 10): the vehicle storage floors B1 and B2 share this interior; the game shows Set_Int_MOD2_B1 or Set_Int_MOD2_B2 with Set_Int_MOD2_B_TINT (always on) and one of nine styles (Set_Mod2_Style_01..09), all tinted 1 to 9 like the main workshop. The storage floors are an arenawar.tv upgrade (S8).
- Surse: <code>S1</code> <code>S5:am_mp_arena_garage</code> <code>S8:arenawar.tv</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Arena%20workshop" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
