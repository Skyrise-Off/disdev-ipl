---
title: "Lester’s factory (La Mesa)"
parent: "Story mode"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/story.html"
permalink: "/sv/places/lesters-factory-la-mesa.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Lester’s factory (La Mesa)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.factory.lester/1-full.webp' | relative_url }}" alt="Lester’s factory (La Mesa), skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.factory.lester/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.factory.lester/2-card.webp' | relative_url }}" alt="Lester’s factory (La Mesa), vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.factory.lester/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.factory.lester/3-card.webp' | relative_url }}" alt="Lester’s factory (La Mesa), vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”Base game” (Story mode).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(716.84, -962.05, 31.59)</code><button type="button" class="vcopy" data-copy="vector3(716.84, -962.05, 31.59)" data-done="Kopierat" aria-label="Kopiera vector3(716.84, -962.05, 31.59)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(712.72, -962.91, 30.4, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(712.72, -962.91, 30.4, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(712.72, -962.91, 30.4, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.factory.lester</code><button type="button" class="vcopy" data-copy="story.factory.lester" data-done="Kopierat" aria-label="Kopiera story.factory.lester" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Den här platsen är alltid en del av kartan: det finns ingen strömbrytare för att stänga av den.

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Alternativ

| Alternativ | Laddas som standard | Rad att kopiera |
|---|---|---|
| Blueprint | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Kit bag | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Firefighter gear | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Body armor | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gas masks | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Overalls | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['story.factory.lester'] = {
    options = {
        blueprint = false, -- Blueprint
        kitbag = false, -- Kit bag
        fireman = false, -- Firefighter gear
        armor = false, -- Body armor
        gasmasks = false, -- Gas masks
        overalls = false, -- Overalls
    },
}

-- server: samma val för alla spelare, behålls efter en omstart
local interior = exports['disdev-ipl']:GetInterior('story.factory.lester')

-- klient: placera dina egna objekt när interiören är redo
exports['disdev-ipl']:OnReady('story.factory.lester', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>world</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>1</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Nej <span class="muted">(alltid en del av kartan)</span></dd> </div><div><dt>Archetype</dt> <dd><span class="muted">inte registrerad (ingen MLO-kontroll för den här interiören)</span></dd> </div><div><dt>Radie</dt> <dd><code>60</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetLesterFactoryObject</code></dd> </div></dl>

**Alternativ**

| Alternativ | Laddas som standard | Entity sets |
|---|---|---|
| <code>blueprint</code> | Nej | <code>V_53_Agency_Blueprint</code> |
| <code>kitbag</code> | Nej | <code>V_35_KitBag</code> |
| <code>fireman</code> | Nej | <code>V_35_Fireman</code> |
| <code>armor</code> | Nej | <code>V_35_Body_Armour</code> |
| <code>gasmasks</code> | Nej | <code>Jewel_Gasmasks</code> |
| <code>overalls</code> | Nej | <code>v_53_agency _overalls</code> |

- Anteckningar: S5: the space in 'V_53_Agency _Overalls' is the real name used by the game scripts (kept as is).
- Källor: <code>S6:bob74_ipl/gtav/lester_factory</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Lester's%20factory" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
