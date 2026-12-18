---
title: "Arena Workshop (upper level)"
parent: "Arena War"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/arena.html"
permalink: "/da/places/arena-workshop-upper-level.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Arena Workshop (upper level)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/arena.workshop.upper/1-full.webp' | relative_url }}" alt="Arena Workshop (upper level), skærmbillede fra spillet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/arena.workshop.upper/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/2-card.webp' | relative_url }}" alt="Arena Workshop (upper level), visning 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/arena.workshop.upper/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/3-card.webp' | relative_url }}" alt="Arena Workshop (upper level), visning 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skærmbilleder fra spillet af DisDev. Spilindhold © Rockstar Games / Take-Two Interactive. Disse billeder er ikke under MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del af »Arena War« (Arena War).</p>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(170.0, 5190.0, 10.0)</code><button type="button" class="vcopy" data-copy="vector3(170.0, 5190.0, 10.0)" data-done="Kopieret" aria-label="Kopiér vector3(170.0, 5190.0, 10.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Indgangspunkt</dt> <dd><span class="dd-code"><code>vector4(170.0, 5190.0, 10.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(170.0, 5190.0, 10.0, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(170.0, 5190.0, 10.0, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ikke registreret endnu: denne vector4 bruger heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>arena.workshop.upper</code><button type="button" class="vcopy" data-copy="arena.workshop.upper" data-done="Kopieret" aria-label="Kopiér arena.workshop.upper" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Hvad du kan ændre {#change}

### Slå til eller fra

Indlæses som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Hver knap kopierer en komplet linje, der virker for sig selv (serverscript, samme valg som i config.lua). Det komplette eksempel nedenfor samler det hele.

### Stil

<div class="dd-style-cards"><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/1-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 1, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 1 <span class="dd-tag">standard</span></span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/4-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 2, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 2</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/5-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 3, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 3</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/6-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 4, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 4</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/7-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 5, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 5</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/8-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 6, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 6</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/9-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 7, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 7</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/10-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 8, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 8</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/11-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stil Style 9, skærmbillede fra spillet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 9</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div></div>

### Farvetone

værdi 1 til 9, standard 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Varianter

**Floor**

<div class="dd-values"><span class="dd-value is-default">B1 <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
Config.Interiors['arena.workshop.upper'] = {
    style = 'style01', -- Stil: 9 værdier
    tint = 1, -- Farvetone: 1-9
    variants = {
        floor = 'b1', -- Floor: B1 / B2
    },
}

-- server: samme valg for alle spillere, beholdes efter en genstart
exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })

-- klient: placér dine egne objekter, når interiøren er klar
exports['disdev-ipl']:OnReady('arena.workshop.upper', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-pakke</dt> <dd><code>mpchristmas2018</code> <span class="muted">Arena War</span></dd> </div><div><dt>Laveste build</dt> <dd><code>1604</code></dd> </div><div><dt>Indlæses som standard</dt> <dd>Ja</dd> </div><div><dt>Kan slås fra</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>xs_x18_int_mod2</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Kontrolleret i spillet</dt> <dd><span class="muted">Ikke testet i spillet endnu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">findes ikke i bob74_ipl</span></dd> </div></dl>

**IPL'er**

- Altid indlæst: <code>xs_arena_interior_mod_2</code>

**Stilarter**

| Stil | Entity sets |
|---|---|
| <code>style01</code> <span class="dd-tag">standard</span> | <code>Set_Mod2_Style_01</code> |
| <code>style02</code> | <code>Set_Mod2_Style_02</code> |
| <code>style03</code> | <code>Set_Mod2_Style_03</code> |
| <code>style04</code> | <code>Set_Mod2_Style_04</code> |
| <code>style05</code> | <code>Set_Mod2_Style_05</code> |
| <code>style06</code> | <code>Set_Mod2_Style_06</code> |
| <code>style07</code> | <code>Set_Mod2_Style_07</code> |
| <code>style08</code> | <code>Set_Mod2_Style_08</code> |
| <code>style09</code> | <code>Set_Mod2_Style_09</code> |

**Farvetone**: <code>Set_Int_MOD2_B1</code> <code>Set_Int_MOD2_B2</code> <code>Set_Int_MOD2_B_TINT</code> <code>Set_Mod2_Style_01</code> <code>Set_Mod2_Style_02</code> <code>Set_Mod2_Style_03</code> <code>Set_Mod2_Style_04</code> <code>Set_Mod2_Style_05</code> <code>Set_Mod2_Style_06</code> <code>Set_Mod2_Style_07</code> <code>Set_Mod2_Style_08</code> <code>Set_Mod2_Style_09</code> (værdi 1 til 9, standard 1)

**Varianter**

| Gruppe | Værdier | Entity sets |
|---|---|---|
| <code>floor</code> | <code>b1</code> <span class="dd-tag">standard</span> | <code>Set_Int_MOD2_B1</code> |
|  | <code>b2</code> | <code>Set_Int_MOD2_B2</code> |

- Noter: Not in bob74. S5 (am_mp_arena_garage, levels 1 and 2 = xs_x18_int_mod2 at 170, 5190, 10): the vehicle storage floors B1 and B2 share this interior; the game shows Set_Int_MOD2_B1 or Set_Int_MOD2_B2 with Set_Int_MOD2_B_TINT (always on) and one of nine styles (Set_Mod2_Style_01..09), all tinted 1 to 9 like the main workshop. The storage floors are an arenawar.tv upgrade (S8).
- Kilder: <code>S1</code> <code>S5:am_mp_arena_garage</code> <code>S8:arenawar.tv</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Arena%20workshop" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
