---
title: "Special cargo warehouse (small)"
parent: "Executive offices"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/executive.html"
permalink: "/sv/places/special-cargo-warehouse-small.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Special cargo warehouse (small)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/executive.warehouse.small/1-full.webp' | relative_url }}" alt="Special cargo warehouse (small), skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/executive.warehouse.small/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/executive.warehouse.small/2-card.webp' | relative_url }}" alt="Special cargo warehouse (small), vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/executive.warehouse.small/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/executive.warehouse.small/3-card.webp' | relative_url }}" alt="Special cargo warehouse (small), vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”Further Adventures in Finance and Felony” (Executive offices).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(1095.0, -3100.0, -40.0)</code><button type="button" class="vcopy" data-copy="vector3(1095.0, -3100.0, -40.0)" data-done="Kopierat" aria-label="Kopiera vector3(1095.0, -3100.0, -40.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(1094.99, -3101.78, -39.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1094.99, -3101.78, -39.0, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(1094.99, -3101.78, -39.0, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>executive.warehouse.small</code><button type="button" class="vcopy" data-copy="executive.warehouse.small" data-done="Kopierat" aria-label="Kopiera executive.warehouse.small" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

Här finns inget att ställa in, förutom att slå på eller av.

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['executive.warehouse.small'] = {
    -- inget att välja här, bara på eller av
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('executive.warehouse.small', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>online</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mpexecutive</code> <span class="muted">Further Adventures in Finance and Felony</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>1604</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>ex_int_warehouse_s_dlc</code></dd> </div><div><dt>Radie</dt> <dd><code>60</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">finns inte i bob74_ipl</span></dd> </div></dl>

**IPL:er**

- Rum som spelet laddar (tas bort när platsen stängs av): <code>ex_exec_warehouse_placement_interior_1_int_warehouse_s_dlc_milo_</code>

- Anteckningar: Not in bob74. Listed for the site and the conflict check; entity sets (crate levels) to extract from S5.
- Källor: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Special%20cargo%20warehouse" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
