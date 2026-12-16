---
title: "Agents of Sabotage map fixes"
parent: "Agents of Sabotage"
grand_parent: "Místa"
nav_exclude: true
nav_url: "/cs/interiors/sabotage.html"
permalink: "/cs/places/agents-of-sabotage-map-fixes.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Agents of Sabotage map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Součást „Agents of Sabotage“ (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Ve hře zatím netestováno. Data pocházejí ze souborů hry a z bob74_ipl: nejprve to vyzkoušejte na testovacím serveru.</p>

## Kde to je {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Souřadnice</dt><dd><span class="dd-code"><code>vector3(-781.4043, 1173.5452, 87.0786)</code><button type="button" class="vcopy" data-copy="vector3(-781.4043, 1173.5452, 87.0786)" data-done="Zkopírováno" aria-label="Kopírovat vector3(-781.4043, 1173.5452, 87.0786)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Bod vstupu</dt><dd><span class="dd-code"><code>vector4(-781.4043, 1173.5452, 87.0786, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-781.4043, 1173.5452, 87.0786, 0.0)" data-done="Zkopírováno" aria-label="Kopírovat vector4(-781.4043, 1173.5452, 87.0786, 0.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">zatím nezaznamenáno: tento vector4 používá heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.fix.base</code><button type="button" class="vcopy" data-copy="sabotage.fix.base" data-done="Zkopírováno" aria-label="Kopírovat sabotage.fix.base" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co můžete změnit {#change}

Zde není co nastavovat, kromě zapnutí nebo vypnutí.

### Zapnout nebo vypnout

Načteno ve výchozím stavu: Ano.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)" data-done="Zkopírováno" aria-label="Kopírovat exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Úplný příklad {#example}

```lua
-- config.lua: vaše volby, použité při každém startu
Config.Interiors['sabotage.fix.base'] = {
    -- zde není co vybírat, jen zapnout nebo vypnout
}

-- server: stejné volby pro každého hráče, uchované po restartu
exports['disdev-ipl']:SetEnabled('sabotage.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Technické podrobnosti</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Skupina</dt><dd><code>world</code></dd></div><div><dt>Balíček DLC</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Minimální build</dt><dd><code>3407</code></dd></div><div><dt>Načteno ve výchozím stavu</dt><dd>Ano</dd></div><div><dt>Lze vypnout</dt><dd>Ano</dd></div><div><dt>Archetyp</dt><dd><span class="muted">nezaznamenáno (pro tento interiér není kontrola MLO)</span></dd></div><div><dt>Poloměr</dt><dd><code>60</code></dd></div><div><dt>Ověřeno ve hře</dt><dd><span class="muted">Ještě netestováno ve hře</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">načítá bob74_ipl bez exportu (dlc_agents/base.lua)</span></dd></div></dl>

**IPL**

- Vždy načteno: <code>m24_2_legacy_fixes</code> <code>m24_2_hanger_additions</code>

- Poznámky: IPLs spread over the map; coords = m24_2_legacy_fixes centre (site only). m24_2_hanger_additions replaces m24_2_mp2024_02_additions (in no dump and no game script): S5 building_controller loads it with the legacy fixes.
- Zdroje: <code>S1</code> <code>S5:building_controller</code> <code>S6:bob74_ipl/dlc_agents/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Agents%20of%20Sabotage%20map%20fixes" target="_blank" rel="noopener">Obrázky na GTA Wiki</a>

</details>
