---
title: "Kortz Center loading bay"
parent: "The Kortz Center Heist"
grand_parent: "Plekken"
nav_exclude: true
nav_url: "/nl/interiors/kortz.html"
permalink: "/nl/places/kortz-center-loading-bay.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center loading bay

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.loadingbay/1-full.webp' | relative_url }}" alt="Kortz Center loading bay, schermafbeelding uit het spel" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.loadingbay/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/2-card.webp' | relative_url }}" alt="Kortz Center loading bay, beeld 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.loadingbay/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/3-card.webp' | relative_url }}" alt="Kortz Center loading bay, beeld 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermafbeeldingen van het spel door DisDev. Spelinhoud © Rockstar Games / Take-Two Interactive. Deze afbeeldingen vallen niet onder de MIT-licentie.</figcaption></figure>

<p class="dd-place-sentence">Onderdeel van &quot;The Kortz Center Heist&quot; (The Kortz Center Heist).</p>

<p class="dd-warn-small">Nog niet getest in het spel. De gegevens komen uit de spelbestanden en uit bob74_ipl: probeer het eerst op een testserver.</p>

## Waar het is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coördinaten</dt> <dd><span class="dd-code"><code>vector3(2693.7, 5877.5, -61.0)</code><button type="button" class="vcopy" data-copy="vector3(2693.7, 5877.5, -61.0)" data-done="Gekopieerd" aria-label="Kopiëren vector3(2693.7, 5877.5, -61.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingangspunt</dt> <dd><span class="dd-code"><code>vector4(2665.93, 5882.87, -57.14, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2665.93, 5882.87, -57.14, 0.0)" data-done="Gekopieerd" aria-label="Kopiëren vector4(2665.93, 5882.87, -57.14, 0.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidaatpunt uit de spelbestanden, nog niet in het spel gemeten</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.loadingbay</code><button type="button" class="vcopy" data-copy="kortz.interior.loadingbay" data-done="Gekopieerd" aria-label="Kopiëren kortz.interior.loadingbay" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Wat je kunt wijzigen {#change}

Hier valt niets in te stellen, behalve aan of uit zetten.

### Aan of uit zetten

Deze plek maakt altijd deel uit van de kaart: er is geen schakelaar om hem uit te zetten.

## Volledig voorbeeld {#example}

```lua
-- config.lua: jouw keuzes, bij elke start toegepast
Config.Interiors['kortz.interior.loadingbay'] = {
    -- hier valt niets te kiezen, alleen aan of uit
}

-- server: dezelfde keuzes voor elke speler, bewaard na een herstart
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.loadingbay')
```

<details class="dd-tech" markdown="1">
<summary>Technische details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groep</dt> <dd><code>online</code></dd> </div><div><dt>DLC-pakket</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Minimale build</dt> <dd><code>3889</code></dd> </div><div><dt>Standaard geladen</dt> <dd>Ja</dd> </div><div><dt>Kan worden uitgezet</dt> <dd>Nee <span class="muted">(hoort altijd bij de kaart)</span></dd> </div><div><dt>Archetype</dt> <dd><code>m26_1_int_loading_bay_tun</code></dd> </div><div><dt>Straal</dt> <dd><code>80</code></dd> </div><div><dt>In de game gecontroleerd</dt> <dd><span class="muted">Nog niet getest in de game</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzLoadingBay</code></dd> </div></dl>

- Opmerkingen: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). S5: the game scripts activate no entity set in the loading bay (interior m26_1_int_loading_bay_tun). set_mule_cargo, set_keypads_loading_bay and set_cameras_04 (bob74) are never used by the game and were removed; listing and debug teleport only.
- Bronnen: <code>S5:freemode</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/dlc_kortz/loadingbay</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20loading%20bay" target="_blank" rel="noopener">Afbeeldingen op de GTA Wiki</a>

</details>
