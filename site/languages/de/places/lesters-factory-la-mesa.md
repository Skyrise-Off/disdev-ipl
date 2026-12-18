---
title: "Lester’s factory (La Mesa)"
parent: "Story mode"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/story.html"
permalink: "/de/places/lesters-factory-la-mesa.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Lester’s factory (La Mesa)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.factory.lester/1-full.webp' | relative_url }}" alt="Lester’s factory (La Mesa), Bildschirmfoto aus dem Spiel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.factory.lester/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.factory.lester/2-card.webp' | relative_url }}" alt="Lester’s factory (La Mesa), Ansicht 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.factory.lester/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.factory.lester/3-card.webp' | relative_url }}" alt="Lester’s factory (La Mesa), Ansicht 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Spiel-Screenshots von DisDev. Spielinhalte © Rockstar Games / Take-Two Interactive. Diese Bilder stehen nicht unter der MIT-Lizenz.</figcaption></figure>

<p class="dd-place-sentence">Teil von „Base game“ (Story mode).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(716.84, -962.05, 31.59)</code><button type="button" class="vcopy" data-copy="vector3(716.84, -962.05, 31.59)" data-done="Kopiert" aria-label="Kopieren vector3(716.84, -962.05, 31.59)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(712.72, -962.91, 30.4, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(712.72, -962.91, 30.4, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(712.72, -962.91, 30.4, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">Kandidatenpunkt aus den Spieldateien, noch nicht im Spiel gemessen</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.factory.lester</code><button type="button" class="vcopy" data-copy="story.factory.lester" data-done="Kopiert" aria-label="Kopieren story.factory.lester" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

### Ein- oder ausschalten

Dieser Ort ist immer Teil der Karte: Es gibt keinen Schalter zum Ausschalten.

Jeder Button kopiert eine vollständige Zeile, die allein funktioniert (Server-Skript, dieselben Auswahlen wie in config.lua). Das vollständige Beispiel unten fasst alles zusammen.

### Optionen

| Option | Standardmäßig geladen | Zeile zum Kopieren |
|---|---|---|
| Blueprint | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Kit bag | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Firefighter gear | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Body armor | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gas masks | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Overalls | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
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

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
local interior = exports['disdev-ipl']:GetInterior('story.factory.lester')

-- Client: eigene Objekte platzieren, sobald das Interior bereit ist
exports['disdev-ipl']:OnReady('story.factory.lester', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>world</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>1</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Ja</dd> </div><div><dt>Abschaltbar</dt> <dd>Nein <span class="muted">(gehört immer zur Karte)</span></dd> </div><div><dt>Archetyp</dt> <dd><span class="muted">nicht erfasst (keine MLO-Prüfung für dieses Interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetLesterFactoryObject</code></dd> </div></dl>

**Optionen**

| Option | Standardmäßig geladen | Entity Sets |
|---|---|---|
| <code>blueprint</code> | Nein | <code>V_53_Agency_Blueprint</code> |
| <code>kitbag</code> | Nein | <code>V_35_KitBag</code> |
| <code>fireman</code> | Nein | <code>V_35_Fireman</code> |
| <code>armor</code> | Nein | <code>V_35_Body_Armour</code> |
| <code>gasmasks</code> | Nein | <code>Jewel_Gasmasks</code> |
| <code>overalls</code> | Nein | <code>v_53_agency _overalls</code> |

- Hinweise: S5: the space in 'V_53_Agency _Overalls' is the real name used by the game scripts (kept as is).
- Quellen: <code>S6:bob74_ipl/gtav/lester_factory</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Lester's%20factory" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
