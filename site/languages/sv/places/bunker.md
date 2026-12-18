---
title: "Bunker"
parent: "Bunkers"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/gunrunning.html"
permalink: "/sv/places/bunker.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bunker

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/gunrunning.bunker.main/1-full.webp' | relative_url }}" alt="Bunker, skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/gunrunning.bunker.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/gunrunning.bunker.main/2-card.webp' | relative_url }}" alt="Bunker, vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/gunrunning.bunker.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/gunrunning.bunker.main/3-card.webp' | relative_url }}" alt="Bunker, vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”Gunrunning” (Bunkers).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(892.6384, -3245.8664, -98.2645)</code><button type="button" class="vcopy" data-copy="vector3(892.6384, -3245.8664, -98.2645)" data-done="Kopierat" aria-label="Kopiera vector3(892.6384, -3245.8664, -98.2645)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(890.55, -3245.86, -98.27, 91.6)</code><button type="button" class="vcopy" data-copy="vector4(890.55, -3245.86, -98.27, 91.6)" data-done="Kopierat" aria-label="Kopiera vector4(890.55, -3245.86, -98.27, 91.6)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>gunrunning.bunker.main</code><button type="button" class="vcopy" data-copy="gunrunning.bunker.main" data-done="Kopierat" aria-label="Kopiera gunrunning.bunker.main" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('gunrunning.bunker.main', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Stil

<div class="dd-style-cards"><div class="dd-style-card"><img src="{{ '/assets/images/places/gunrunning.bunker.main/1-card.webp' | relative_url }}" alt="Bunker, stil Grey, skärmdump från spelet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Grey <span class="dd-tag">standard</span></span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'grey' })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'grey' })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/gunrunning.bunker.main/4-card.webp' | relative_url }}" alt="Bunker, stil Blue, skärmdump från spelet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Blue</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'blue' })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'blue' })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div><div class="dd-style-card"><img src="{{ '/assets/images/places/gunrunning.bunker.main/5-card.webp' | relative_url }}" alt="Bunker, stil Yellow, skärmdump från spelet" width="640" height="360" loading="lazy" decoding="async"><span class="dd-style-foot"><span>Yellow</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'yellow' })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'yellow' })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div></div>

### Varianter

**Equipment level**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { tier = 'standard' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { tier = 'standard' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Upgraded<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { tier = 'upgrade' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { tier = 'upgrade' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Security**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { security = 'standard' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { security = 'standard' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Upgraded<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { security = 'upgrade' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { variants = { security = 'upgrade' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Alternativ

| Alternativ | Laddas som standard | Rad att kopiera |
|---|---|---|
| Office | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { office = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { office = false } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { office = false } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Office closed | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { officelocked = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { officelocked = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { officelocked = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gun locker | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { locker = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { locker = false } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { locker = false } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range lights | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelights = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelights = false } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelights = false } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range wall | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangewall = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangewall = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangewall = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Shooting range closed | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelocked = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelocked = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { rangelocked = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Schematics | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { schematics = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { schematics = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { schematics = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { exteriors = false } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { options = { exteriors = false } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['gunrunning.bunker.main'] = {
    style = 'grey', -- Stil: Grey / Blue / Yellow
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

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetStyle('gunrunning.bunker.main', { style = 'grey' })

-- klient: placera dina egna objekt när interiören är redo
exports['disdev-ipl']:OnReady('gunrunning.bunker.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>online</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mpgunrunning</code> <span class="muted">Gunrunning</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>1604</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>gr_grdlc_int_02</code></dd> </div><div><dt>Radie</dt> <dd><code>120</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetGunrunningBunkerObject</code></dd> </div></dl>

**IPL:er**

- Alltid laddade: <code>gr_grdlc_interior_placement_interior_1_grdlc_int_02_milo_</code>

**Stilar**

| Stil | Entity sets |
|---|---|
| <code>grey</code> <span class="dd-tag">standard</span> | <code>Bunker_Style_A</code> |
| <code>blue</code> | <code>Bunker_Style_B</code> |
| <code>yellow</code> | <code>Bunker_Style_C</code> |

**Varianter**

| Grupp | Värden | Entity sets |
|---|---|---|
| <code>tier</code> | <code>standard</code> <span class="dd-tag">standard</span> | <code>standard_bunker_set</code> |
|  | <code>upgrade</code> | <code>upgrade_bunker_set</code> |
| <code>security</code> | <code>standard</code> <span class="dd-tag">standard</span> | <code>standard_security_set</code> |
|  | <code>upgrade</code> | <code>security_upgrade</code> |

**Alternativ**

| Alternativ | Laddas som standard | Entity sets |
|---|---|---|
| <code>office</code> | Ja | <code>Office_Upgrade_set</code> |
| <code>officelocked</code> | Nej | <code>Office_blocker_set</code> |
| <code>locker</code> | Ja | <code>gun_locker_upgrade</code> |
| <code>rangelights</code> | Ja | <code>gun_range_lights</code> |
| <code>rangewall</code> | Nej | <code>gun_wall_blocker</code> |
| <code>rangelocked</code> | Nej | <code>gun_range_blocker_set</code> |
| <code>schematics</code> | Nej | <code>Gun_schematic_set</code> |
| <code>exteriors</code> | Ja | IPL:er: <code>gr_case0_bunkerclosed</code> <code>gr_case1_bunkerclosed</code> <code>gr_case2_bunkerclosed</code> <code>gr_case3_bunkerclosed</code> <code>gr_case4_bunkerclosed</code> <code>gr_case5_bunkerclosed</code> <code>gr_case6_bunkerclosed</code> <code>gr_case7_bunkerclosed</code> <code>gr_case9_bunkerclosed</code> <code>gr_case10_bunkerclosed</code> <code>gr_case11_bunkerclosed</code> |

- Anteckningar: Exterior entrances (bob74 comments): Desert 848.6,2996.6; Smoke Tree 2126.8,3335.0; Scrapyard 2493.7,3140.4; Oilfields 481.0,2995.1; Raton Canyon -391.3,4363.7; Grapeseed 1824.0,4708.1; Farmhouse 1570.4,2254.5; Paleto -783.1,5934.7; Route 68 24.4,2959.7; Zancudo -3058.7,3329.2; Great Ocean -3180.5,1374.2.
- Källor: <code>S2</code> <code>S6:bob74_ipl/dlc_gunrunning/bunkers</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bunker" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
