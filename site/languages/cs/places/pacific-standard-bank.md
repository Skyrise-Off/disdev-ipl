---
title: "Pacific Standard Bank"
parent: "Heists"
grand_parent: "Místa"
nav_exclude: true
nav_url: "/cs/interiors/heist.html"
permalink: "/cs/places/pacific-standard-bank.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Pacific Standard Bank

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/heist.bank.pacific/1-full.webp' | relative_url }}" alt="Pacific Standard Bank, snímek obrazovky ze hry" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/heist.bank.pacific/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/heist.bank.pacific/2-card.webp' | relative_url }}" alt="Pacific Standard Bank, pohled 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/heist.bank.pacific/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/heist.bank.pacific/3-card.webp' | relative_url }}" alt="Pacific Standard Bank, pohled 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Snímky obrazovky ze hry od DisDev. Obsah hry © Rockstar Games / Take-Two Interactive. Tyto obrázky nejsou pod licencí MIT.</figcaption></figure>

<p class="dd-place-sentence">Součást „Heists“ (Heists).</p>

<p class="dd-warn-small">Ve hře zatím netestováno. Data pocházejí ze souborů hry a z bob74_ipl: nejprve to vyzkoušejte na testovacím serveru.</p>

## Kde to je {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Souřadnice</dt> <dd><span class="dd-code"><code>vector3(247.91, 218.04, 106.28)</code><button type="button" class="vcopy" data-copy="vector3(247.91, 218.04, 106.28)" data-done="Zkopírováno" aria-label="Kopírovat vector3(247.91, 218.04, 106.28)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Bod vstupu</dt> <dd><span class="dd-code"><code>vector4(247.91, 218.04, 106.28, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(247.91, 218.04, 106.28, 0.0)" data-done="Zkopírováno" aria-label="Kopírovat vector4(247.91, 218.04, 106.28, 0.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">zatím nezaznamenáno: tento vector4 používá heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>heist.bank.pacific</code><button type="button" class="vcopy" data-copy="heist.bank.pacific" data-done="Zkopírováno" aria-label="Kopírovat heist.bank.pacific" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Co můžete změnit {#change}

Zde není co nastavovat, kromě zapnutí nebo vypnutí.

### Zapnout nebo vypnout

Načteno ve výchozím stavu: Ano.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('heist.bank.pacific', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('heist.bank.pacific', false)" data-done="Zkopírováno" aria-label="Kopírovat exports['disdev-ipl']:SetEnabled('heist.bank.pacific', false)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Úplný příklad {#example}

```lua
-- config.lua: vaše volby, použité při každém startu
Config.Interiors['heist.bank.pacific'] = {
    -- zde není co vybírat, jen zapnout nebo vypnout
}

-- server: stejné volby pro každého hráče, uchované po restartu
exports['disdev-ipl']:SetEnabled('heist.bank.pacific', false)
```

<details class="dd-tech" markdown="1">
<summary>Technické podrobnosti</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Skupina</dt> <dd><code>world</code></dd> </div><div><dt>Balíček DLC</dt> <dd><code>mpheist</code> <span class="muted">Heists</span></dd> </div><div><dt>Minimální build</dt> <dd><code>1604</code></dd> </div><div><dt>Načteno ve výchozím stavu</dt> <dd>Ano</dd> </div><div><dt>Lze vypnout</dt> <dd>Ano</dd> </div><div><dt>Archetyp</dt> <dd><code>hei_heist_ornate_bank</code></dd> </div><div><dt>Poloměr</dt> <dd><code>60</code></dd> </div><div><dt>Ověřeno ve hře</dt> <dd><span class="muted">Ještě netestováno ve hře</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">není v bob74_ipl</span></dd> </div></dl>

**IPL**

- Místnost načtená hrou (odebrána při vypnutí): <code>hei_hw1_02_interior_2_heist_ornate_bank_milo_</code>

- Poznámky: Not in bob74. Placement hei_hw1_02_interior_2_heist_ornate_bank_milo_. Part of the map: listed for the teleports and the custom MLO check, nothing is requested.
- Zdroje: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Pacific%20Standard%20Bank" target="_blank" rel="noopener">Obrázky na GTA Wiki</a>

</details>
