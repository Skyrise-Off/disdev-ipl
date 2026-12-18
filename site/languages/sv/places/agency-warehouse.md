---
title: "Agency warehouse"
parent: "The Contract"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/contract.html"
permalink: "/sv/places/agency-warehouse.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Agency warehouse

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/contract.warehouse.main/1-full.webp' | relative_url }}" alt="Agency warehouse, skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/contract.warehouse.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/contract.warehouse.main/2-card.webp' | relative_url }}" alt="Agency warehouse, vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/contract.warehouse.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/contract.warehouse.main/3-card.webp' | relative_url }}" alt="Agency warehouse, vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”The Contract” (The Contract).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(2920.0, 4470.0, -100.0)</code><button type="button" class="vcopy" data-copy="vector3(2920.0, 4470.0, -100.0)" data-done="Kopierat" aria-label="Kopiera vector3(2920.0, 4470.0, -100.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(2920.0, 4470.0, -100.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2920.0, 4470.0, -100.0, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(2920.0, 4470.0, -100.0, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">inte registrerad ännu: denna vector4 använder heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>contract.warehouse.main</code><button type="button" class="vcopy" data-copy="contract.warehouse.main" data-done="Kopierat" aria-label="Kopiera contract.warehouse.main" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

Här finns inget att ställa in, förutom att slå på eller av.

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['contract.warehouse.main'] = {
    -- inget att välja här, bara på eller av
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('contract.warehouse.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>online</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mpsecurity</code> <span class="muted">The Contract</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>2545</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>sf_dlc_warehouse_sec</code></dd> </div><div><dt>Radie</dt> <dd><code>80</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">finns inte i bob74_ipl</span></dd> </div></dl>

**IPL:er**

- Alltid laddade: <code>sf_int_placement_sec_interior_7_dlc_warehouse_sec_milo_</code>

- Anteckningar: Not in bob74. Mission interior of The Contract. Listing only: no entity set declared (S9).
- Källor: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Agency%20warehouse" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
