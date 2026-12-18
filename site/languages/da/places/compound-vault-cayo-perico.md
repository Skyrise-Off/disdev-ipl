---
title: "Compound vault (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Steder"
nav_exclude: true
nav_url: "/da/interiors/cayoperico.html"
permalink: "/da/places/compound-vault-cayo-perico.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Compound vault (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.vault.main/1-full.webp' | relative_url }}" alt="Compound vault (Cayo Perico), skærmbillede fra spillet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.vault.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/2-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), visning 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.vault.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/3-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), visning 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skærmbilleder fra spillet af DisDev. Spilindhold © Rockstar Games / Take-Two Interactive. Disse billeder er ikke under MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del af »The Cayo Perico Heist« (Cayo Perico).</p>

<p class="dd-warn-small">Endnu ikke testet i spillet. Dataene kommer fra spilfilerne og fra bob74_ipl: prøv det først på en testserver.</p>

## Hvor det er {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(5000.18, -5743.84, 13.84)</code><button type="button" class="vcopy" data-copy="vector3(5000.18, -5743.84, 13.84)" data-done="Kopieret" aria-label="Kopiér vector3(5000.18, -5743.84, 13.84)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Indgangspunkt</dt> <dd><span class="dd-code"><code>vector4(5000.18, -5743.84, 13.84, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5000.18, -5743.84, 13.84, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(5000.18, -5743.84, 13.84, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ikke registreret endnu: denne vector4 bruger heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.vault.main</code><button type="button" class="vcopy" data-copy="cayoperico.vault.main" data-done="Kopieret" aria-label="Kopiér cayoperico.vault.main" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Hvad du kan ændre {#change}

### Slå til eller fra

Dette sted er altid en del af kortet: der er ingen kontakt til at slå det fra.

Hver knap kopierer en komplet linje, der virker for sig selv (serverscript, samme valg som i config.lua). Det komplette eksempel nedenfor samler det hele.

### Varianter

**Primary target**

<div class="dd-values"><span class="dd-value">Tequila bottle<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pearl necklace<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Bearer bonds<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pink diamond<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Files<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Panther statue<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Ingen <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" data-done="Kopieret" aria-label="Kopiér exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Komplet eksempel {#example}

```lua
-- config.lua: dine valg, anvendt ved hver start
Config.Interiors['cayoperico.vault.main'] = {
    variants = {
        loot = false, -- Primary target: Tequila bottle / Pearl necklace / Bearer bonds / Pink diamond / Files / Panther statue
    },
}

-- server: samme valg for alle spillere, beholdes efter en genstart
local interior = exports['disdev-ipl']:GetInterior('cayoperico.vault.main')

-- klient: placér dine egne objekter, når interiøren er klar
exports['disdev-ipl']:OnReady('cayoperico.vault.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniske detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>cayoperico</code></dd> </div><div><dt>DLC-pakke</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Laveste build</dt> <dd><code>2189</code></dd> </div><div><dt>Indlæses som standard</dt> <dd>Ja</dd> </div><div><dt>Kan slås fra</dt> <dd>Nej <span class="muted">(hører til {ID})</span></dd> </div><div><dt>Archetype</dt> <dd><code>h4_dlc_island_vault</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Kontrolleret i spillet</dt> <dd><span class="muted">Ikke testet i spillet endnu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">findes ikke i bob74_ipl</span></dd> </div></dl>

**Varianter**

| Gruppe | Værdier | Entity sets |
|---|---|---|
| <code>loot</code><br><span class="muted">Standard: ingen</span> | <code>tequila</code> | <code>tequila_set</code> |
|  | <code>necklace</code> | <code>pearl_necklace_set</code> |
|  | <code>bonds</code> | <code>bonds_set</code> |
|  | <code>diamond</code> | <code>pink_diamond_set</code> |
|  | <code>files</code> | <code>files_set</code> |
|  | <code>panther</code> | <code>panther_set</code> |

- Noter: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. The primary target of the heist in the vault, one at a time (mission content scripts, shared table, interior 22); none by default.
- Kilder: <code>S2</code> <code>S9</code> <code>S5:fm_content_cargo</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20vault" target="_blank" rel="noopener">Billeder på GTA Wiki</a>

</details>
