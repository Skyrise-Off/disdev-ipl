---
title: "Vanilla Unicorn"
parent: "Story mode"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/story.html"
permalink: "/de/places/vanilla-unicorn.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vanilla Unicorn

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.club.stripclub/1-full.webp' | relative_url }}" alt="Vanilla Unicorn, Bildschirmfoto aus dem Spiel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.club.stripclub/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.club.stripclub/2-card.webp' | relative_url }}" alt="Vanilla Unicorn, Ansicht 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.club.stripclub/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.club.stripclub/3-card.webp' | relative_url }}" alt="Vanilla Unicorn, Ansicht 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Spiel-Screenshots von DisDev. Spielinhalte © Rockstar Games / Take-Two Interactive. Diese Bilder stehen nicht unter der MIT-Lizenz.</figcaption></figure>

<p class="dd-place-sentence">Teil von „Base game“ (Story mode).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(128.79, -1292.1, 27.89)</code><button type="button" class="vcopy" data-copy="vector3(128.79, -1292.1, 27.89)" data-done="Kopiert" aria-label="Kopieren vector3(128.79, -1292.1, 27.89)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(126.12, -1278.51, 29.27, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(126.12, -1278.51, 29.27, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(126.12, -1278.51, 29.27, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">Kandidatenpunkt aus den Spieldateien, noch nicht im Spiel gemessen</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.club.stripclub</code><button type="button" class="vcopy" data-copy="story.club.stripclub" data-done="Kopiert" aria-label="Kopieren story.club.stripclub" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Jeder Button kopiert eine vollständige Zeile, die allein funktioniert (Server-Skript, dieselben Auswahlen wie in config.lua). Das vollständige Beispiel unten fasst alles zusammen.

### Optionen

| Option | Standardmäßig geladen | Zeile zum Kopieren |
|---|---|---|
| Trevor’s mess | Nein | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['story.club.stripclub'] = {
    options = {
        trevormess = false, -- Trevor’s mess
    },
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)

-- Client: eigene Objekte platzieren, sobald das Interior bereit ist
exports['disdev-ipl']:OnReady('story.club.stripclub', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>world</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>1</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Ja</dd> </div><div><dt>Abschaltbar</dt> <dd>Ja</dd> </div><div><dt>Archetyp</dt> <dd><code>v_strip3</code></dd> </div><div><dt>Radius</dt> <dd><code>60</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetStripClubObject</code></dd> </div></dl>

**IPLs**

- Vom Spiel geladener Raum (entfernt beim Ausschalten): <code>lr_sc1_04_interior_v_strip3_milo_</code>

**Optionen**

| Option | Standardmäßig geladen | Entity Sets |
|---|---|---|
| <code>trevormess</code> | Nein | <code>V_19_Trevor_Mess</code> |

- Quellen: <code>S2</code> <code>S6:bob74_ipl/gtav/stripclub</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vanilla%20Unicorn" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
