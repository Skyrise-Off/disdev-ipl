---
title: "Bunker"
parent: "Bunkers"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/gunrunning.html"
permalink: "/it/places/bunker.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bunker

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/gunrunning.bunker.main/1-full.webp' | relative_url }}" alt="Bunker, schermata presa nel gioco" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/gunrunning.bunker.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/gunrunning.bunker.main/2-card.webp' | relative_url }}" alt="Bunker, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/gunrunning.bunker.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/gunrunning.bunker.main/3-card.webp' | relative_url }}" alt="Bunker, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermate del gioco di DisDev. Contenuti del gioco © Rockstar Games / Take-Two Interactive. Queste immagini non sono sotto licenza MIT.</figcaption></figure>

<p class="dd-place-sentence">Parte di «Gunrunning» (Bunkers).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(892.6384, -3245.8664, -98.2645)</code><button type="button" class="vcopy" data-copy="vector3(892.6384, -3245.8664, -98.2645)" data-done="Copiato" aria-label="Copia vector3(892.6384, -3245.8664, -98.2645)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(890.55, -3245.86, -98.27, 91.6)</code><button type="button" class="vcopy" data-copy="vector4(890.55, -3245.86, -98.27, 91.6)" data-done="Copiato" aria-label="Copia vector4(890.55, -3245.86, -98.27, 91.6)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato preso dai file del gioco, non ancora misurato in gioco</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>gunrunning.bunker.main</code><button type="button" class="vcopy" data-copy="gunrunning.bunker.main" data-done="Copiato" aria-label="Copia gunrunning.bunker.main" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Ogni pulsante copia una riga completa che funziona da sola (script del server, le stesse scelte di config.lua). L'esempio completo qui sotto riunisce tutto.

### Stile

<div class="dd-style-cards"><div class="dd-style-card"><img src="{{ '/assets/images/places/gunrunning.bunker.main/1-card.webp' | relative_url }}" alt="Bunker, stile Grey, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Grey <span class="dd-tag">predefinito</span></span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'grey' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'grey' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/gunrunning.bunker.main/4-card.webp' | relative_url }}" alt="Bunker, stile Blue, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Blue</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'blue' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'blue' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/gunrunning.bunker.main/5-card.webp' | relative_url }}" alt="Bunker, stile Yellow, schermata presa nel gioco" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Yellow</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'yellow' })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'yellow' })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div></div>

### Varianti

**Equipment level**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { tier = 'standard' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { tier = 'standard' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Upgraded<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { tier = 'upgrade' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { tier = 'upgrade' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Security**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">predefinito</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { security = 'standard' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { security = 'standard' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Upgraded<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { security = 'upgrade' } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { security = 'upgrade' } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Opzioni

| Opzione | Caricato di default | Riga da copiare |
|---|---|---|
| Office | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { office = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { office = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { office = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Office closed | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { officelocked = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { officelocked = true } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { officelocked = true } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gun locker | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { locker = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { locker = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { locker = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range lights | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelights = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelights = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelights = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range wall | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangewall = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangewall = true } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangewall = true } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range closed | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelocked = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelocked = true } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelocked = true } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Schematics | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { schematics = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { schematics = true } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { schematics = true } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Sì | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { exteriors = false } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { exteriors = false } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['gunrunning.bunker.main'] = {
    style = 'grey', -- Stile: Grey / Blue / Yellow
    variants = {
        tier = 'standard', -- Equipment level: Standard / Upgraded
        security = 'standard', -- Security: Standard / Upgraded
    },
    options = {
        office = true, -- Office
        officelocked = false, -- Office closed
        locker = true, -- Gun locker
        rangelights = true, -- Shooting range lights
        rangewall = false, -- Shooting range wall
        rangelocked = false, -- Shooting range closed
        schematics = false, -- Schematics
        exteriors = true, -- Exterior
    },
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'grey' })

-- client: posiziona i tuoi oggetti quando l'interno è pronto
exports['disdev-ipl']:OnReady('gunrunning.bunker.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>online</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>mpgunrunning</code> <span class="muted">Gunrunning</span></dd> </div><div><dt>Build minima</dt> <dd><code>1604</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>Sì</dd> </div><div><dt>Archetipo</dt> <dd><code>gr_grdlc_int_02</code></dd> </div><div><dt>Raggio</dt> <dd><code>120</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetGunrunningBunkerObject</code></dd> </div></dl>

**IPL**

- Sempre caricati: <code>gr_grdlc_interior_placement_interior_1_grdlc_int_02_milo_</code>

**Stili**

| Stile | Entity set |
|---|---|
| <code>grey</code> <span class="dd-tag">predefinito</span> | <code>Bunker_Style_A</code> |
| <code>blue</code> | <code>Bunker_Style_B</code> |
| <code>yellow</code> | <code>Bunker_Style_C</code> |

**Varianti**

| Gruppo | Valori | Entity set |
|---|---|---|
| <code>tier</code> | <code>standard</code> <span class="dd-tag">predefinito</span> | <code>standard_bunker_set</code> |
|  | <code>upgrade</code> | <code>upgrade_bunker_set</code> |
| <code>security</code> | <code>standard</code> <span class="dd-tag">predefinito</span> | <code>standard_security_set</code> |
|  | <code>upgrade</code> | <code>security_upgrade</code> |

**Opzioni**

| Opzione | Caricato di default | Entity set |
|---|---|---|
| <code>office</code> | Sì | <code>Office_Upgrade_set</code> |
| <code>officelocked</code> | No | <code>Office_blocker_set</code> |
| <code>locker</code> | Sì | <code>gun_locker_upgrade</code> |
| <code>rangelights</code> | Sì | <code>gun_range_lights</code> |
| <code>rangewall</code> | No | <code>gun_wall_blocker</code> |
| <code>rangelocked</code> | No | <code>gun_range_blocker_set</code> |
| <code>schematics</code> | No | <code>Gun_schematic_set</code> |
| <code>exteriors</code> | Sì | IPL: <code>gr_case0_bunkerclosed</code> <code>gr_case1_bunkerclosed</code> <code>gr_case2_bunkerclosed</code> <code>gr_case3_bunkerclosed</code> <code>gr_case4_bunkerclosed</code> <code>gr_case5_bunkerclosed</code> <code>gr_case6_bunkerclosed</code> <code>gr_case7_bunkerclosed</code> <code>gr_case9_bunkerclosed</code> <code>gr_case10_bunkerclosed</code> <code>gr_case11_bunkerclosed</code> |

- Note: Exterior entrances (bob74 comments): Desert 848.6,2996.6; Smoke Tree 2126.8,3335.0; Scrapyard 2493.7,3140.4; Oilfields 481.0,2995.1; Raton Canyon -391.3,4363.7; Grapeseed 1824.0,4708.1; Farmhouse 1570.4,2254.5; Paleto -783.1,5934.7; Route 68 24.4,2959.7; Zancudo -3058.7,3329.2; Great Ocean -3180.5,1374.2.
- Fonti: <code>S2</code> <code>S6:bob74_ipl/dlc_gunrunning/bunkers</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bunker" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
