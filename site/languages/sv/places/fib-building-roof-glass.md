---
title: "FIB building roof (glass)"
parent: "Base game world"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/world.html"
permalink: "/sv/places/fib-building-roof-glass.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# FIB building roof (glass)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.fibatrium/1-full.webp' | relative_url }}" alt="FIB building roof (glass), skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.fibatrium/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.fibatrium/2-card.webp' | relative_url }}" alt="FIB building roof (glass), vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.fibatrium/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.fibatrium/3-card.webp' | relative_url }}" alt="FIB building roof (glass), vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”Base game” (Base game world).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(136.1795, -750.701, 262.0516)</code><button type="button" class="vcopy" data-copy="vector3(136.1795, -750.701, 262.0516)" data-done="Kopierat" aria-label="Kopiera vector3(136.1795, -750.701, 262.0516)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(135.73, -749.22, 258.15, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(135.73, -749.22, 258.15, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(135.73, -749.22, 258.15, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.fibatrium</code><button type="button" class="vcopy" data-copy="world.fix.fibatrium" data-done="Kopierat" aria-label="Kopiera world.fix.fibatrium" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.fibatrium', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.fibatrium', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('world.fix.fibatrium', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Varianter

**Glass pane**

<div class="dd-values"><span class="dd-value">static<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.fix.fibatrium', { variants = { glass = 'static' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('world.fix.fibatrium', { variants = { glass = 'static' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">mission <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.fix.fibatrium', { variants = { glass = 'mission' } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('world.fix.fibatrium', { variants = { glass = 'mission' } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['world.fix.fibatrium'] = {
    variants = {
        glass = 'mission', -- Glass pane: static / mission
    },
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('world.fix.fibatrium', false)

-- klient: placera dina egna objekt när interiören är redo
exports['disdev-ipl']:OnReady('world.fix.fibatrium', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>world</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>1</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">inte registrerad (ingen MLO-kontroll för den här interiören)</span></dd> </div><div><dt>Radie</dt> <dd><code>60</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">laddas av bob74_ipl utan export (gtav/base.lua)</span></dd> </div></dl>

**Varianter**

| Grupp | Värden | Entity sets |
|---|---|---|
| <code>glass</code> | <code>static</code> | IPL:er: <code>atriumglstatic</code> |
|  | <code>mission</code> <span class="dd-tag">standard</span> | IPL:er: <code>atriumglmission</code> |

- Anteckningar: bob74 (gtav/base.lua, 'FIB Roof') loads atriumglmission: kept as the default. S5 agency_heist3a (world state 195 at 136.18, -750.70, 262.05): atriumglstatic, atriumglmission, atriumglcut are the three states of the atrium roof; atriumglcut is the cutscene state (not added).
- Källor: <code>S1</code> <code>S5:agency_heist3a</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=FIB%20building%20roof" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
