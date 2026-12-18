---
title: "Kortz Center loading bay"
parent: "The Kortz Center Heist"
grand_parent: "Místa"
nav_exclude: true
nav_url: "/cs/interiors/kortz.html"
permalink: "/cs/places/kortz-center-loading-bay.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center loading bay

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.loadingbay/1-full.webp' | relative_url }}" alt="Kortz Center loading bay, snímek obrazovky ze hry" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.loadingbay/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/2-card.webp' | relative_url }}" alt="Kortz Center loading bay, pohled 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.loadingbay/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/3-card.webp' | relative_url }}" alt="Kortz Center loading bay, pohled 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Snímky obrazovky ze hry od DisDev. Obsah hry © Rockstar Games / Take-Two Interactive. Tyto obrázky nejsou pod licencí MIT.</figcaption></figure>

<p class="dd-place-sentence">Součást „The Kortz Center Heist“ (The Kortz Center Heist).</p>

<p class="dd-warn-small">Ve hře zatím netestováno. Data pocházejí ze souborů hry a z bob74_ipl: nejprve to vyzkoušejte na testovacím serveru.</p>

## Kde to je {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Souřadnice</dt> <dd><span class="dd-code"><code>vector3(2693.7, 5877.5, -61.0)</code><button type="button" class="vcopy" data-copy="vector3(2693.7, 5877.5, -61.0)" data-done="Zkopírováno" aria-label="Kopírovat vector3(2693.7, 5877.5, -61.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Bod vstupu</dt> <dd><span class="dd-code"><code>vector4(2665.93, 5882.87, -57.14, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2665.93, 5882.87, -57.14, 0.0)" data-done="Zkopírováno" aria-label="Kopírovat vector4(2665.93, 5882.87, -57.14, 0.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidátní bod ze souborů hry, zatím nezměřený ve hře</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.loadingbay</code><button type="button" class="vcopy" data-copy="kortz.interior.loadingbay" data-done="Zkopírováno" aria-label="Kopírovat kortz.interior.loadingbay" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Co můžete změnit {#change}

Zde není co nastavovat, kromě zapnutí nebo vypnutí.

### Zapnout nebo vypnout

Toto místo je vždy součástí mapy: není přepínač, kterým by šlo vypnout.

## Úplný příklad {#example}

```lua
-- config.lua: vaše volby, použité při každém startu
Config.Interiors['kortz.interior.loadingbay'] = {
    -- zde není co vybírat, jen zapnout nebo vypnout
}

-- server: stejné volby pro každého hráče, uchované po restartu
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.loadingbay')
```

<details class="dd-tech" markdown="1">
<summary>Technické podrobnosti</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Skupina</dt> <dd><code>online</code></dd> </div><div><dt>Balíček DLC</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Minimální build</dt> <dd><code>3889</code></dd> </div><div><dt>Načteno ve výchozím stavu</dt> <dd>Ano</dd> </div><div><dt>Lze vypnout</dt> <dd>Ne <span class="muted">(vždy součástí mapy)</span></dd> </div><div><dt>Archetyp</dt> <dd><code>m26_1_int_loading_bay_tun</code></dd> </div><div><dt>Poloměr</dt> <dd><code>80</code></dd> </div><div><dt>Ověřeno ve hře</dt> <dd><span class="muted">Ještě netestováno ve hře</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzLoadingBay</code></dd> </div></dl>

- Poznámky: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). S5: the game scripts activate no entity set in the loading bay (interior m26_1_int_loading_bay_tun). set_mule_cargo, set_keypads_loading_bay and set_cameras_04 (bob74) are never used by the game and were removed; listing and debug teleport only.
- Zdroje: <code>S5:freemode</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/dlc_kortz/loadingbay</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20loading%20bay" target="_blank" rel="noopener">Obrázky na GTA Wiki</a>

</details>
