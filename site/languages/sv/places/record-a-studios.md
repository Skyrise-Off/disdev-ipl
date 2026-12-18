---
title: "Record A Studios"
parent: "The Contract"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/contract.html"
permalink: "/sv/places/record-a-studios.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Record A Studios

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/contract.studio.main/1-full.webp' | relative_url }}" alt="Record A Studios, skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/contract.studio.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/contract.studio.main/2-card.webp' | relative_url }}" alt="Record A Studios, vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/contract.studio.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/contract.studio.main/3-card.webp' | relative_url }}" alt="Record A Studios, vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”The Contract” (The Contract).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(-1010.22, -52.21, -100.0)</code><button type="button" class="vcopy" data-copy="vector3(-1010.22, -52.21, -100.0)" data-done="Kopierat" aria-label="Kopiera vector3(-1010.22, -52.21, -100.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(-1009.99, -70.01, -99.4, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1009.99, -70.01, -99.4, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(-1009.99, -70.01, -99.4, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>contract.studio.main</code><button type="button" class="vcopy" data-copy="contract.studio.main" data-done="Kopierat" aria-label="Kopiera contract.studio.main" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('contract.studio.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('contract.studio.main', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('contract.studio.main', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Alternativ

| Alternativ | Laddas som standard | Rad att kopiera |
|---|---|---|
| Base set | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { base = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { base = false } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { base = false } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Fire | Ja | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { fire = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { fire = false } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { fire = false } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Mission: part 3 | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_p3a1 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_p3a1 = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_p3a1 = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Mission: trip | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_trip1 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_trip1 = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_trip1 = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Mission: part 1 | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_p1 = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_p1 = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('contract.studio.main', { options = { mission_p1 = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['contract.studio.main'] = {
    options = {
        base = true, -- Base set
        fire = true, -- Fire
        mission_p3a1 = false, -- Mission: part 3
        mission_trip1 = false, -- Mission: trip
        mission_p1 = false, -- Mission: part 1
    },
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('contract.studio.main', false)

-- klient: placera dina egna objekt när interiören är redo
exports['disdev-ipl']:OnReady('contract.studio.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>online</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mpsecurity</code> <span class="muted">The Contract</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>2545</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>sf_dlc_studio_sec</code></dd> </div><div><dt>Radie</dt> <dd><code>80</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetMpSecurityStudioObject</code></dd> </div></dl>

**IPL:er**

- Alltid laddade: <code>sf_int_placement_sec_interior_1_dlc_studio_sec_milo_</code>

**Alternativ**

| Alternativ | Laddas som standard | Entity sets |
|---|---|---|
| <code>base</code> | Ja | <code>entity_set_default</code> |
| <code>fire</code> | Ja | <code>Entity_Set_Fire</code> |
| <code>mission_p3a1</code> | Nej | <code>Entity_Set_FIX_STU_EXT_P3A1</code> |
| <code>mission_trip1</code> | Nej | <code>Entity_Set_FIX_TRIP1_INT_P2</code> |
| <code>mission_p1</code> | Nej | <code>Entity_Set_FIX_STU_EXT_P1</code> |

- Anteckningar: What Entity_Set_Fire shows (on in bob74) is to check in game.
- Källor: <code>S2</code> <code>S6:bob74_ipl/dlc_security/studio</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Record%20A%20Studios" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
