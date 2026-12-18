---
title: "Compound vault (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/cayoperico.html"
permalink: "/de/places/compound-vault-cayo-perico.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Compound vault (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.vault.main/1-full.webp' | relative_url }}" alt="Compound vault (Cayo Perico), Bildschirmfoto aus dem Spiel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.vault.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/2-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), Ansicht 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.vault.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/3-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), Ansicht 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Spiel-Screenshots von DisDev. Spielinhalte © Rockstar Games / Take-Two Interactive. Diese Bilder stehen nicht unter der MIT-Lizenz.</figcaption></figure>

<p class="dd-place-sentence">Teil von „The Cayo Perico Heist“ (Cayo Perico).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(5000.18, -5743.84, 13.84)</code><button type="button" class="vcopy" data-copy="vector3(5000.18, -5743.84, 13.84)" data-done="Kopiert" aria-label="Kopieren vector3(5000.18, -5743.84, 13.84)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(5000.18, -5743.84, 13.84, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5000.18, -5743.84, 13.84, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(5000.18, -5743.84, 13.84, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">noch nicht erfasst: dieser vector4 nutzt Heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.vault.main</code><button type="button" class="vcopy" data-copy="cayoperico.vault.main" data-done="Kopiert" aria-label="Kopieren cayoperico.vault.main" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

### Ein- oder ausschalten

Dieser Ort ist immer Teil der Karte: Es gibt keinen Schalter zum Ausschalten.

Jeder Button kopiert eine vollständige Zeile, die allein funktioniert (Server-Skript, dieselben Auswahlen wie in config.lua). Das vollständige Beispiel unten fasst alles zusammen.

### Varianten

**Primary target**

<div class="dd-values"><span class="dd-value">Tequila bottle<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pearl necklace<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Bearer bonds<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pink diamond<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Files<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Panther statue<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Keine <span class="dd-tag">Standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['cayoperico.vault.main'] = {
    variants = {
        loot = false, -- Primary target: Tequila bottle / Pearl necklace / Bearer bonds / Pink diamond / Files / Panther statue
    },
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
local interior = exports['disdev-ipl']:GetInterior('cayoperico.vault.main')

-- Client: eigene Objekte platzieren, sobald das Interior bereit ist
exports['disdev-ipl']:OnReady('cayoperico.vault.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>cayoperico</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>2189</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Ja</dd> </div><div><dt>Abschaltbar</dt> <dd>Nein <span class="muted">(gehört zu {ID})</span></dd> </div><div><dt>Archetyp</dt> <dd><code>h4_dlc_island_vault</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">nicht in bob74_ipl</span></dd> </div></dl>

**Varianten**

| Gruppe | Werte | Entity Sets |
|---|---|---|
| <code>loot</code><br><span class="muted">Standard: keine</span> | <code>tequila</code> | <code>tequila_set</code> |
|  | <code>necklace</code> | <code>pearl_necklace_set</code> |
|  | <code>bonds</code> | <code>bonds_set</code> |
|  | <code>diamond</code> | <code>pink_diamond_set</code> |
|  | <code>files</code> | <code>files_set</code> |
|  | <code>panther</code> | <code>panther_set</code> |

- Hinweise: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. The primary target of the heist in the vault, one at a time (mission content scripts, shared table, interior 22); none by default.
- Quellen: <code>S2</code> <code>S9</code> <code>S5:fm_content_cargo</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20vault" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
