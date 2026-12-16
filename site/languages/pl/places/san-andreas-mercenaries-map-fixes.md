---
title: "San Andreas Mercenaries map fixes"
parent: "San Andreas Mercenaries"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/mercenaries.html"
permalink: "/pl/places/san-andreas-mercenaries-map-fixes.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# San Andreas Mercenaries map fixes

<div class="dd-place-head"><p class="dd-place-sentence">Część „San Andreas Mercenaries” (San Andreas Mercenaries).</p></div>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt><dd><span class="dd-code"><code>vector3(1745.5986, 278.1843, 23.5098)</code><button type="button" class="vcopy" data-copy="vector3(1745.5986, 278.1843, 23.5098)" data-done="Skopiowano" aria-label="Kopiuj vector3(1745.5986, 278.1843, 23.5098)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punkt wejścia</dt><dd><span class="dd-code"><code>vector4(1745.5986, 278.1843, 23.5098, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1745.5986, 278.1843, 23.5098, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(1745.5986, 278.1843, 23.5098, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>mercenaries.fix.legacy</code><button type="button" class="vcopy" data-copy="mercenaries.fix.legacy" data-done="Skopiowano" aria-label="Kopiuj mercenaries.fix.legacy" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co możesz zmienić {#change}

Nie ma tu nic do ustawienia poza włączeniem lub wyłączeniem.

### Włącz lub wyłącz

Ładowane domyślnie: Tak.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['mercenaries.fix.legacy'] = {
    -- nie ma tu nic do wyboru, tylko włączenie lub wyłączenie
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
exports['disdev-ipl']:SetEnabled('mercenaries.fix.legacy', false)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt><dd><code>world</code></dd></div><div><dt>Paczka DLC</dt><dd><code>mp2023_01</code> <span class="muted">San Andreas Mercenaries</span></dd></div><div><dt>Minimalny build</dt><dd><code>2944</code></dd></div><div><dt>Ładowane domyślnie</dt><dd>Tak</dd></div><div><dt>Można wyłączyć</dt><dd>Tak</dd></div><div><dt>Archetyp</dt><dd><span class="muted">niezapisany (brak sprawdzenia MLO dla tego wnętrza)</span></dd></div><div><dt>Promień</dt><dd><code>60</code></dd></div><div><dt>Sprawdzone w grze</dt><dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetMercenariesFixesObject</code></dd></div></dl>

**IPL-e**

- Zawsze ładowane: <code>m23_1_legacy_fixes</code>

- Uwagi: coords = S1 IPL centre (site and debug only).
- Źródła: <code>S1</code> <code>S6:bob74_ipl/dlc_mercenaries/fixes</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=San%20Andreas%20Mercenaries%20map%20fixes" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
