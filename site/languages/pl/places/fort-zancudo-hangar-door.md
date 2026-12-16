---
title: "Fort Zancudo hangar door"
parent: "Agents of Sabotage"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/sabotage.html"
permalink: "/pl/places/fort-zancudo-hangar-door.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Fort Zancudo hangar door

<div class="dd-place-head"><p class="dd-place-sentence">Część „Agents of Sabotage” (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt><dd><span class="dd-code"><code>vector3(-2632.43, 2963.23, 8.5)</code><button type="button" class="vcopy" data-copy="vector3(-2632.43, 2963.23, 8.5)" data-done="Skopiowano" aria-label="Kopiuj vector3(-2632.43, 2963.23, 8.5)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punkt wejścia</dt><dd><span class="dd-code"><code>vector4(-2632.43, 2963.23, 8.5, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-2632.43, 2963.23, 8.5, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(-2632.43, 2963.23, 8.5, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.world.hangardoor</code><button type="button" class="vcopy" data-copy="sabotage.world.hangardoor" data-done="Skopiowano" aria-label="Kopiuj sabotage.world.hangardoor" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Co możesz zmienić {#change}

Nie ma tu nic do ustawienia poza włączeniem lub wyłączeniem.

### Włącz lub wyłącz

Ładowane domyślnie: Tak.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" data-done="Skopiowano" aria-label="Kopiuj exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['sabotage.world.hangardoor'] = {
    -- nie ma tu nic do wyboru, tylko włączenie lub wyłączenie
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt><dd><code>world</code></dd></div><div><dt>Paczka DLC</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Minimalny build</dt><dd><code>3407</code></dd></div><div><dt>Ładowane domyślnie</dt><dd>Tak</dd></div><div><dt>Można wyłączyć</dt><dd>Tak</dd></div><div><dt>Archetyp</dt><dd><span class="muted">niezapisany (brak sprawdzenia MLO dla tego wnętrza)</span></dd></div><div><dt>Promień</dt><dd><code>60</code></dd></div><div><dt>Sprawdzone w grze</dt><dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetAgentsHangarDoor</code></dd></div></dl>

**IPL-e**

- Zawsze ładowane: <code>m24_2_prop_m42_hangerdoor_02a</code>

- Źródła: <code>S1</code> <code>S6:bob74_ipl/dlc_agents/hangar_door</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Fort%20Zancudo%20hangar%20door" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
