---
title: "Arena Workshop (upper level)"
parent: "Arena War"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/arena.html"
permalink: "/it/places/arena-workshop-upper-level.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Arena Workshop (upper level)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/arena.workshop.upper/1-full.webp' | relative_url }}" alt="Arena Workshop (upper level), schermata presa nel gioco" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/arena.workshop.upper/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/2-card.webp' | relative_url }}" alt="Arena Workshop (upper level), vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/arena.workshop.upper/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/arena.workshop.upper/3-card.webp' | relative_url }}" alt="Arena Workshop (upper level), vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermate del gioco di DisDev. Contenuti del gioco © Rockstar Games / Take-Two Interactive. Queste immagini non sono sotto licenza MIT.</figcaption></figure>

<p class="dd-place-sentence">Parte di «Arena War» (Arena War).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(170.0, 5190.0, 10.0)</code><button type="button" class="vcopy" data-copy="vector3(170.0, 5190.0, 10.0)" data-done="Copiato" aria-label="Copia vector3(170.0, 5190.0, 10.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(170.0, 5190.0, 10.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(170.0, 5190.0, 10.0, 0.0)" data-done="Copiato" aria-label="Copia vector4(170.0, 5190.0, 10.0, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">non ancora registrato: questo vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>arena.workshop.upper</code><button type="button" class="vcopy" data-copy="arena.workshop.upper" data-done="Copiato" aria-label="Copia arena.workshop.upper" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('arena.workshop.upper', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Ogni pulsante copia una riga completa che funziona da sola (script del server, le stesse scelte di config.lua). L'esempio completo qui sotto riunisce tutto.

### Stile

<div class="dd-style-cards"><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/1-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 1, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 1 <span class="dd-tag">predefinito</span></span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/4-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 2, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 2</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style02' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/5-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 3, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 3</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style03' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/6-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 4, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 4</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style04' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/7-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 5, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 5</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style05' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/8-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 6, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 6</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style06' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/9-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 7, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 7</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style07' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/10-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 8, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 8</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style08' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/arena.workshop.upper/11-card.webp' | relative_url }}" alt="Arena Workshop (upper level), stile Style 9, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Style 9</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style09' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div></div>

### Tinta

valore da 1 a 9, predefinito 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { tint = 1 })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Varianti

**Floor**

<div class="dd-values"><span class="dd-value is-default">B1 <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b1' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('arena.workshop.upper', { variants = { floor = 'b2' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['arena.workshop.upper'] = {
    style = 'style01', -- Stile: 9 valori
    tint = 1, -- Tinta: 1-9
    variants = {
        floor = 'b1', -- Floor: B1 / B2
    },
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetStyle('arena.workshop.upper', { style = 'style01' })

-- client: posiziona i tuoi oggetti quando l'interno è pronto
exports['disdev-ipl']:OnReady('arena.workshop.upper', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>online</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>mpchristmas2018</code> <span class="muted">Arena War</span></dd> </div><div><dt>Build minima</dt> <dd><code>1604</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>Sì</dd> </div><div><dt>Archetipo</dt> <dd><code>xs_x18_int_mod2</code></dd> </div><div><dt>Raggio</dt> <dd><code>60</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">non presente in bob74_ipl</span></dd> </div></dl>

**IPL**

- Sempre caricati: <code>xs_arena_interior_mod_2</code>

**Stili**

| Stile | Entity set |
|---|---|
| <code>style01</code> <span class="dd-tag">predefinito</span> | <code>Set_Mod2_Style_01</code> |
| <code>style02</code> | <code>Set_Mod2_Style_02</code> |
| <code>style03</code> | <code>Set_Mod2_Style_03</code> |
| <code>style04</code> | <code>Set_Mod2_Style_04</code> |
| <code>style05</code> | <code>Set_Mod2_Style_05</code> |
| <code>style06</code> | <code>Set_Mod2_Style_06</code> |
| <code>style07</code> | <code>Set_Mod2_Style_07</code> |
| <code>style08</code> | <code>Set_Mod2_Style_08</code> |
| <code>style09</code> | <code>Set_Mod2_Style_09</code> |

**Tinta**: <code>Set_Int_MOD2_B1</code> <code>Set_Int_MOD2_B2</code> <code>Set_Int_MOD2_B_TINT</code> <code>Set_Mod2_Style_01</code> <code>Set_Mod2_Style_02</code> <code>Set_Mod2_Style_03</code> <code>Set_Mod2_Style_04</code> <code>Set_Mod2_Style_05</code> <code>Set_Mod2_Style_06</code> <code>Set_Mod2_Style_07</code> <code>Set_Mod2_Style_08</code> <code>Set_Mod2_Style_09</code> (valore da 1 a 9, predefinito 1)

**Varianti**

| Gruppo | Valori | Entity set |
|---|---|---|
| <code>floor</code> | <code>b1</code> <span class="dd-tag">predefinito</span> | <code>Set_Int_MOD2_B1</code> |
|  | <code>b2</code> | <code>Set_Int_MOD2_B2</code> |

- Note: Not in bob74. S5 (am_mp_arena_garage, levels 1 and 2 = xs_x18_int_mod2 at 170, 5190, 10): the vehicle storage floors B1 and B2 share this interior; the game shows Set_Int_MOD2_B1 or Set_Int_MOD2_B2 with Set_Int_MOD2_B_TINT (always on) and one of nine styles (Set_Mod2_Style_01..09), all tinted 1 to 9 like the main workshop. The storage floors are an arenawar.tv upgrade (S8).
- Fonti: <code>S1</code> <code>S5:am_mp_arena_garage</code> <code>S8:arenawar.tv</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Arena%20workshop" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
