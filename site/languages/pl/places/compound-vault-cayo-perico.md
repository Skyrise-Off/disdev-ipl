---
title: "Compound vault (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/cayoperico.html"
permalink: "/pl/places/compound-vault-cayo-perico.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Compound vault (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.vault.main/1-full.webp' | relative_url }}" alt="Compound vault (Cayo Perico), zrzut ekranu z gry" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.vault.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/2-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), widok 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.vault.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/3-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), widok 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Zrzuty ekranu z gry wykonane przez DisDev. Zawartość gry © Rockstar Games / Take-Two Interactive. Te obrazy nie podlegają licencji MIT.</figcaption></figure>

<p class="dd-place-sentence">Część „The Cayo Perico Heist” (Cayo Perico).</p>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt> <dd><span class="dd-code"><code>vector3(5000.18, -5743.84, 13.84)</code><button type="button" class="vcopy" data-copy="vector3(5000.18, -5743.84, 13.84)" data-done="Skopiowano" aria-label="Kopiuj vector3(5000.18, -5743.84, 13.84)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punkt wejścia</dt> <dd><span class="dd-code"><code>vector4(5000.18, -5743.84, 13.84, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5000.18, -5743.84, 13.84, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(5000.18, -5743.84, 13.84, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.vault.main</code><button type="button" class="vcopy" data-copy="cayoperico.vault.main" data-done="Skopiowano" aria-label="Kopiuj cayoperico.vault.main" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Co możesz zmienić {#change}

### Włącz lub wyłącz

To miejsce zawsze jest częścią mapy: nie ma przełącznika, aby je wyłączyć.

Każdy przycisk kopiuje kompletną linię, która działa sama (skrypt serwera, te same wybory co w config.lua). Pełny przykład poniżej łączy wszystko.

### Warianty

**Primary target**

<div class="dd-values"><span class="dd-value">Tequila bottle<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pearl necklace<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Bearer bonds<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pink diamond<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Files<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Panther statue<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Brak <span class="dd-tag">domyślny</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['cayoperico.vault.main'] = {
    variants = {
        loot = false, -- Primary target: Tequila bottle / Pearl necklace / Bearer bonds / Pink diamond / Files / Panther statue
    },
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
local interior = exports['disdev-ipl']:GetInterior('cayoperico.vault.main')

-- klient: umieść własne obiekty, gdy wnętrze jest gotowe
exports['disdev-ipl']:OnReady('cayoperico.vault.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt> <dd><code>cayoperico</code></dd> </div><div><dt>Paczka DLC</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Minimalny build</dt> <dd><code>2189</code></dd> </div><div><dt>Ładowane domyślnie</dt> <dd>Tak</dd> </div><div><dt>Można wyłączyć</dt> <dd>Nie <span class="muted">(należy do {ID})</span></dd> </div><div><dt>Archetyp</dt> <dd><code>h4_dlc_island_vault</code></dd> </div><div><dt>Promień</dt> <dd><code>60</code></dd> </div><div><dt>Sprawdzone w grze</dt> <dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">brak w bob74_ipl</span></dd> </div></dl>

**Warianty**

| Grupa | Wartości | Entity sety |
|---|---|---|
| <code>loot</code><br><span class="muted">Domyślnie: brak</span> | <code>tequila</code> | <code>tequila_set</code> |
|  | <code>necklace</code> | <code>pearl_necklace_set</code> |
|  | <code>bonds</code> | <code>bonds_set</code> |
|  | <code>diamond</code> | <code>pink_diamond_set</code> |
|  | <code>files</code> | <code>files_set</code> |
|  | <code>panther</code> | <code>panther_set</code> |

- Uwagi: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. The primary target of the heist in the vault, one at a time (mission content scripts, shared table, interior 22); none by default.
- Źródła: <code>S2</code> <code>S9</code> <code>S5:fm_content_cargo</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20vault" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
