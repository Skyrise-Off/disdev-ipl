---
title: "Compound vault (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/cayoperico.html"
permalink: "/sv/places/compound-vault-cayo-perico.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Compound vault (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.vault.main/1-full.webp' | relative_url }}" alt="Compound vault (Cayo Perico), skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.vault.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/2-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.vault.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/3-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”The Cayo Perico Heist” (Cayo Perico).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(5000.18, -5743.84, 13.84)</code><button type="button" class="vcopy" data-copy="vector3(5000.18, -5743.84, 13.84)" data-done="Kopierat" aria-label="Kopiera vector3(5000.18, -5743.84, 13.84)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(5000.18, -5743.84, 13.84, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5000.18, -5743.84, 13.84, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(5000.18, -5743.84, 13.84, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">inte registrerad ännu: denna vector4 använder heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.vault.main</code><button type="button" class="vcopy" data-copy="cayoperico.vault.main" data-done="Kopierat" aria-label="Kopiera cayoperico.vault.main" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Den här platsen är alltid en del av kartan: det finns ingen strömbrytare för att stänga av den.

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Varianter

**Primary target**

<div class="dd-values"><span class="dd-value">Tequila bottle<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pearl necklace<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Bearer bonds<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pink diamond<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Files<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Panther statue<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Ingen <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['cayoperico.vault.main'] = {
    variants = {
        loot = false, -- Primary target: Tequila bottle / Pearl necklace / Bearer bonds / Pink diamond / Files / Panther statue
    },
}

-- server: samma val för alla spelare, behålls efter en omstart
local interior = exports['disdev-ipl']:GetInterior('cayoperico.vault.main')

-- klient: placera dina egna objekt när interiören är redo
exports['disdev-ipl']:OnReady('cayoperico.vault.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>cayoperico</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>2189</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Nej <span class="muted">(hör till {ID})</span></dd> </div><div><dt>Archetype</dt> <dd><code>h4_dlc_island_vault</code></dd> </div><div><dt>Radie</dt> <dd><code>60</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">finns inte i bob74_ipl</span></dd> </div></dl>

**Varianter**

| Grupp | Värden | Entity sets |
|---|---|---|
| <code>loot</code><br><span class="muted">Standard: ingen</span> | <code>tequila</code> | <code>tequila_set</code> |
|  | <code>necklace</code> | <code>pearl_necklace_set</code> |
|  | <code>bonds</code> | <code>bonds_set</code> |
|  | <code>diamond</code> | <code>pink_diamond_set</code> |
|  | <code>files</code> | <code>files_set</code> |
|  | <code>panther</code> | <code>panther_set</code> |

- Anteckningar: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. The primary target of the heist in the vault, one at a time (mission content scripts, shared table, interior 22); none by default.
- Källor: <code>S2</code> <code>S9</code> <code>S5:fm_content_cargo</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20vault" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
