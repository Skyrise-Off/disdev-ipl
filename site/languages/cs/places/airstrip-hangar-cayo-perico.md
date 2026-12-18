---
title: "Airstrip hangar (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Místa"
nav_exclude: true
nav_url: "/cs/interiors/cayoperico.html"
permalink: "/cs/places/airstrip-hangar-cayo-perico.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Airstrip hangar (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.hangar.airstrip/1-full.webp' | relative_url }}" alt="Airstrip hangar (Cayo Perico), snímek obrazovky ze hry" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.hangar.airstrip/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.hangar.airstrip/2-card.webp' | relative_url }}" alt="Airstrip hangar (Cayo Perico), pohled 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.hangar.airstrip/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.hangar.airstrip/3-card.webp' | relative_url }}" alt="Airstrip hangar (Cayo Perico), pohled 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Snímky obrazovky ze hry od DisDev. Obsah hry © Rockstar Games / Take-Two Interactive. Tyto obrázky nejsou pod licencí MIT.</figcaption></figure>

<p class="dd-place-sentence">Součást „The Cayo Perico Heist“ (Cayo Perico).</p>

<p class="dd-warn-small">Ve hře zatím netestováno. Data pocházejí ze souborů hry a z bob74_ipl: nejprve to vyzkoušejte na testovacím serveru.</p>

## Kde to je {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Souřadnice</dt> <dd><span class="dd-code"><code>vector3(4439.82, -4461.72, 4.7)</code><button type="button" class="vcopy" data-copy="vector3(4439.82, -4461.72, 4.7)" data-done="Zkopírováno" aria-label="Kopírovat vector3(4439.82, -4461.72, 4.7)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Bod vstupu</dt> <dd><span class="dd-code"><code>vector4(4439.82, -4461.72, 4.7, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(4439.82, -4461.72, 4.7, 0.0)" data-done="Zkopírováno" aria-label="Kopírovat vector4(4439.82, -4461.72, 4.7, 0.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">zatím nezaznamenáno: tento vector4 používá heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.hangar.airstrip</code><button type="button" class="vcopy" data-copy="cayoperico.hangar.airstrip" data-done="Zkopírováno" aria-label="Kopírovat cayoperico.hangar.airstrip" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Co můžete změnit {#change}

Zde není co nastavovat, kromě zapnutí nebo vypnutí.

### Zapnout nebo vypnout

Toto místo je vždy součástí mapy: není přepínač, kterým by šlo vypnout.

## Úplný příklad {#example}

```lua
-- config.lua: vaše volby, použité při každém startu
Config.Interiors['cayoperico.hangar.airstrip'] = {
    -- zde není co vybírat, jen zapnout nebo vypnout
}

-- server: stejné volby pro každého hráče, uchované po restartu
local interior = exports['disdev-ipl']:GetInterior('cayoperico.hangar.airstrip')
```

<details class="dd-tech" markdown="1">
<summary>Technické podrobnosti</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Skupina</dt> <dd><code>cayoperico</code></dd> </div><div><dt>Balíček DLC</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Minimální build</dt> <dd><code>2189</code></dd> </div><div><dt>Načteno ve výchozím stavu</dt> <dd>Ano</dd> </div><div><dt>Lze vypnout</dt> <dd>Ne <span class="muted">(patří k {ID})</span></dd> </div><div><dt>Archetyp</dt> <dd><code>h4_airstrip_hanger</code></dd> </div><div><dt>Poloměr</dt> <dd><code>60</code></dd> </div><div><dt>Ověřeno ve hře</dt> <dd><span class="muted">Ještě netestováno ve hře</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">není v bob74_ipl</span></dd> </div></dl>

- Poznámky: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. Listing only: no entity set.
- Zdroje: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Airstrip%20hangar" target="_blank" rel="noopener">Obrázky na GTA Wiki</a>

</details>
