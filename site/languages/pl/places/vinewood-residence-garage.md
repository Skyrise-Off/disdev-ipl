---
title: "Vinewood Residence garage"
parent: "A Safehouse in the Hills"
grand_parent: "Miejsca"
nav_exclude: true
nav_url: "/pl/interiors/mansions.html"
permalink: "/pl/places/vinewood-residence-garage.html"
lang: "pl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vinewood Residence garage

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/mansions.garage.vinewood/1-full.webp' | relative_url }}" alt="Vinewood Residence garage, zrzut ekranu z gry" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/mansions.garage.vinewood/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/2-card.webp' | relative_url }}" alt="Vinewood Residence garage, widok 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/mansions.garage.vinewood/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/mansions.garage.vinewood/3-card.webp' | relative_url }}" alt="Vinewood Residence garage, widok 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Zrzuty ekranu z gry wykonane przez DisDev. Zawartość gry © Rockstar Games / Take-Two Interactive. Te obrazy nie podlegają licencji MIT.</figcaption></figure>

<p class="dd-place-sentence">Część „A Safehouse in the Hills” (A Safehouse in the Hills).</p>

<p class="dd-warn-small">Jeszcze nie przetestowane w grze. Dane pochodzą z plików gry i z bob74_ipl: najpierw wypróbuj na serwerze testowym.</p>

## Gdzie jest {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Współrzędne</dt> <dd><span class="dd-code"><code>vector3(554.22, 767.0, 190.24)</code><button type="button" class="vcopy" data-copy="vector3(554.22, 767.0, 190.24)" data-done="Skopiowano" aria-label="Kopiuj vector3(554.22, 767.0, 190.24)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punkt wejścia</dt> <dd><span class="dd-code"><code>vector4(554.22, 767.0, 190.24, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(554.22, 767.0, 190.24, 0.0)" data-done="Skopiowano" aria-label="Kopiuj vector4(554.22, 767.0, 190.24, 0.0)" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">jeszcze niezapisany: ten vector4 używa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>mansions.garage.vinewood</code><button type="button" class="vcopy" data-copy="mansions.garage.vinewood" data-done="Skopiowano" aria-label="Kopiuj mansions.garage.vinewood" title="Kopiuj"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Co możesz zmienić {#change}

Nie ma tu nic do ustawienia poza włączeniem lub wyłączeniem.

### Włącz lub wyłącz

To miejsce zawsze jest częścią mapy: nie ma przełącznika, aby je wyłączyć.

## Pełny przykład {#example}

```lua
-- config.lua: Twoje wybory, stosowane przy każdym starcie
Config.Interiors['mansions.garage.vinewood'] = {
    -- nie ma tu nic do wyboru, tylko włączenie lub wyłączenie
}

-- serwer: te same wybory dla każdego gracza, zachowane po restarcie
local interior = exports['disdev-ipl']:GetInterior('mansions.garage.vinewood')
```

<details class="dd-tech" markdown="1">
<summary>Szczegóły techniczne</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupa</dt> <dd><code>online</code></dd> </div><div><dt>Paczka DLC</dt> <dd><code>mp2025_02</code> <span class="muted">A Safehouse in the Hills</span></dd> </div><div><dt>Minimalny build</dt> <dd><code>3751</code></dd> </div><div><dt>Ładowane domyślnie</dt> <dd>Tak</dd> </div><div><dt>Można wyłączyć</dt> <dd>Nie <span class="muted">(należy do {ID})</span></dd> </div><div><dt>Archetyp</dt> <dd><code>m25_2_int_mansion_garage</code></dd> </div><div><dt>Promień</dt> <dd><code>60</code></dd> </div><div><dt>Sprawdzone w grze</dt> <dd><span class="muted">Jeszcze nie przetestowano w grze</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">brak w bob74_ipl</span></dd> </div></dl>

- Uwagi: Not in bob74. Garage of mansions.villa.vinewood: its IPL is loaded by the villa entry. Listing only: no entity set.
- Źródła: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vinewood%20Residence%20garage" target="_blank" rel="noopener">Zdjęcia na GTA Wiki</a>

</details>
