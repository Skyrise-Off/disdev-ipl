---
title: "Bottom Dollar Bounties workshop (Enhanced)"
parent: "Bottom Dollar Bounties"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/bounties.html"
permalink: "/pl/places/bottom-dollar-bounties-workshop-enhanced.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bottom Dollar Bounties workshop (Enhanced)

<div class="dd-place-head"><p class="dd-place-sentence">Część „Bottom Dollar Bounties (Enhanced)” (Bottom Dollar Bounties).</p></div>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt><dd><span class="dd-code"><code>vector3(649.74, -2688.76, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(649.74, -2688.76, -50.0)" data-done="Skopiowano" aria-label="Kopiuj vector3(649.74, -2688.76, -50.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punkt wejścia</dt><dd><span class="dd-code"><code>vector4(649.74, -2688.76, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(649.74, -2688.76, -50.0, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(649.74, -2688.76, -50.0, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>bounties.workshop.enhanced</code><button type="button" class="vcopy" data-copy="bounties.workshop.enhanced" data-done="Skopiowano" aria-label="Kopiuj bounties.workshop.enhanced" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co możesz zmienić {#change}

Nie ma tu nic do ustawienia poza włączeniem lub wyłączeniem.

### Włącz lub wyłącz

Ładowane domyślnie: Tak.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['bounties.workshop.enhanced'] = {
    -- nie ma tu nic do wyboru, tylko włączenie lub wyłączenie
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt><dd><code>online</code></dd></div><div><dt>Paczka DLC</dt><dd><code>mp2024_01_g9ec</code> <span class="muted">Bottom Dollar Bounties (Enhanced)</span></dd></div><div><dt>Minimalny build</dt><dd><code>3889</code></dd></div><div><dt>Ładowane domyślnie</dt><dd>Tak</dd></div><div><dt>Można wyłączyć</dt><dd>Tak</dd></div><div><dt>Tylko Enhanced</dt><dd>Tak</dd></div><div><dt>Archetyp</dt><dd><code>m24_1_dlc_int_mod</code></dd></div><div><dt>Promień</dt><dd><code>80</code></dd></div><div><dt>Sprawdzone w grze</dt><dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">brak w bob74_ipl</span></dd></div></dl>

**IPL-e**

- Zawsze ładowane: <code>m24_1_int_placement_m24_1_g9ec_interior_0_dlc_int_mod_milo_</code>

- Uwagi: Not in bob74. Interior of the Enhanced edition only (pack mp2024_01_g9ec). Listing only: no entity set.
- Źródła: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bottom%20Dollar%20Bounties%20workshop" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
