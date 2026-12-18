---
title: "Casino staff area"
parent: "The Diamond Casino Heist"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/casinoheist.html"
permalink: "/sv/places/casino-staff-area.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Casino staff area

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casinoheist.back.main/1-full.webp' | relative_url }}" alt="Casino staff area, skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casinoheist.back.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.back.main/2-card.webp' | relative_url }}" alt="Casino staff area, vy 2" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”The Diamond Casino Heist” (The Diamond Casino Heist).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(2523.4, -270.0, -58.7)</code><button type="button" class="vcopy" data-copy="vector3(2523.4, -270.0, -58.7)" data-done="Kopierat" aria-label="Kopiera vector3(2523.4, -270.0, -58.7)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(2517.65, -263.4, -55.12, 10.3)</code><button type="button" class="vcopy" data-copy="vector4(2517.65, -263.4, -55.12, 10.3)" data-done="Kopierat" aria-label="Kopiera vector4(2517.65, -263.4, -55.12, 10.3)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casinoheist.back.main</code><button type="button" class="vcopy" data-copy="casinoheist.back.main" data-done="Kopierat" aria-label="Kopiera casinoheist.back.main" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Alternativ

| Alternativ | Laddas som standard | Rad att kopiera |
|---|---|---|
| laundrydamage | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('casinoheist.back.main', { options = { laundrydamage = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['casinoheist.back.main'] = {
    options = {
        laundrydamage = false, -- laundrydamage
    },
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('casinoheist.back.main', false)

-- klient: placera dina egna objekt när interiören är redo
exports['disdev-ipl']:OnReady('casinoheist.back.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>online</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mpheist3</code> <span class="muted">The Diamond Casino Heist</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>2060</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>ch_dlc_casino_back</code></dd> </div><div><dt>Radie</dt> <dd><code>80</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">finns inte i bob74_ipl</span></dd> </div></dl>

**IPL:er**

- Rum som spelet laddar (tas bort när platsen stängs av): <code>ch_int_placement_ch_interior_3_dlc_casino_back_milo_</code>

**Alternativ**

| Alternativ | Laddas som standard | Entity sets |
|---|---|---|
| <code>laundrydamage</code> | Nej | <code>Casino_Back_Laundry_Damage</code> |

- Anteckningar: Not in bob74. coords and archetype from S5 fm_mission_controller (ch_DLC_Casino_Back). S5: the finale shows Casino_Back_Laundry_Damage when the crew came through the laundry (state after the break-in), and switches it off at cleanup.
- Källor: <code>S2</code> <code>S5:fm_mission_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20staff%20area" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
