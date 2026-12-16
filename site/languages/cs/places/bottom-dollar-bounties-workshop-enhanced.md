---
title: "Bottom Dollar Bounties workshop (Enhanced)"
parent: "Bottom Dollar Bounties"
grand_parent: "Místa"
nav_exclude: true
nav_url: "/cs/interiors/bounties.html"
permalink: "/cs/places/bottom-dollar-bounties-workshop-enhanced.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bottom Dollar Bounties workshop (Enhanced)

<div class="dd-place-head"><p class="dd-place-sentence">Součást „Bottom Dollar Bounties (Enhanced)“ (Bottom Dollar Bounties).</p></div>

<p class="dd-warn-small">Ve hře zatím netestováno. Data pocházejí ze souborů hry a z bob74_ipl: nejprve to vyzkoušejte na testovacím serveru.</p>

## Kde to je {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Souřadnice</dt><dd><span class="dd-code"><code>vector3(649.74, -2688.76, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(649.74, -2688.76, -50.0)" data-done="Zkopírováno" aria-label="Kopírovat vector3(649.74, -2688.76, -50.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Bod vstupu</dt><dd><span class="dd-code"><code>vector4(649.74, -2688.76, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(649.74, -2688.76, -50.0, 0.0)" data-done="Zkopírováno" aria-label="Kopírovat vector4(649.74, -2688.76, -50.0, 0.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">zatím nezaznamenáno: tento vector4 používá heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>bounties.workshop.enhanced</code><button type="button" class="vcopy" data-copy="bounties.workshop.enhanced" data-done="Zkopírováno" aria-label="Kopírovat bounties.workshop.enhanced" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co můžete změnit {#change}

Zde není co nastavovat, kromě zapnutí nebo vypnutí.

### Zapnout nebo vypnout

Načteno ve výchozím stavu: Ano.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" data-done="Zkopírováno" aria-label="Kopírovat exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Úplný příklad {#example}

```lua
-- config.lua: vaše volby, použité při každém startu
Config.Interiors['bounties.workshop.enhanced'] = {
    -- zde není co vybírat, jen zapnout nebo vypnout
}

-- server: stejné volby pro každého hráče, uchované po restartu
exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)
```

<details class="dd-tech" markdown="1">
<summary>Technické podrobnosti</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Skupina</dt><dd><code>online</code></dd></div><div><dt>Balíček DLC</dt><dd><code>mp2024_01_g9ec</code> <span class="muted">Bottom Dollar Bounties (Enhanced)</span></dd></div><div><dt>Minimální build</dt><dd><code>3889</code></dd></div><div><dt>Načteno ve výchozím stavu</dt><dd>Ano</dd></div><div><dt>Lze vypnout</dt><dd>Ano</dd></div><div><dt>Jen Enhanced</dt><dd>Ano</dd></div><div><dt>Archetyp</dt><dd><code>m24_1_dlc_int_mod</code></dd></div><div><dt>Poloměr</dt><dd><code>80</code></dd></div><div><dt>Ověřeno ve hře</dt><dd><span class="muted">Ještě netestováno ve hře</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">není v bob74_ipl</span></dd></div></dl>

**IPL**

- Vždy načteno: <code>m24_1_int_placement_m24_1_g9ec_interior_0_dlc_int_mod_milo_</code>

- Poznámky: Not in bob74. Interior of the Enhanced edition only (pack mp2024_01_g9ec). Listing only: no entity set.
- Zdroje: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bottom%20Dollar%20Bounties%20workshop" target="_blank" rel="noopener">Obrázky na GTA Wiki</a>

</details>
