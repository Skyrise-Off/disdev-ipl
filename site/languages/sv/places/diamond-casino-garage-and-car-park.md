---
title: "Diamond Casino garage and car park"
parent: "Diamond Casino"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/casino.html"
permalink: "/sv/places/diamond-casino-garage-and-car-park.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Diamond Casino garage and car park

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casino.garage.main/1-full.webp' | relative_url }}" alt="Diamond Casino garage and car park, skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casino.garage.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casino.garage.main/2-card.webp' | relative_url }}" alt="Diamond Casino garage and car park, vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/casino.garage.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casino.garage.main/3-card.webp' | relative_url }}" alt="Diamond Casino garage and car park, vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”The Diamond Casino &amp; Resort” (Diamond Casino).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(1100.0, 220.0, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(1100.0, 220.0, -50.0)" data-done="Kopierat" aria-label="Kopiera vector3(1100.0, 220.0, -50.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(1100.0, 220.0, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(1100.0, 220.0, -50.0, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(1100.0, 220.0, -50.0, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">inte registrerad ännu: denna vector4 använder heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casino.garage.main</code><button type="button" class="vcopy" data-copy="casino.garage.main" data-done="Kopierat" aria-label="Kopiera casino.garage.main" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

Här finns inget att ställa in, förutom att slå på eller av.

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casino.garage.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casino.garage.main', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('casino.garage.main', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['casino.garage.main'] = {
    -- inget att välja här, bara på eller av
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('casino.garage.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>online</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mpvinewood</code> <span class="muted">The Diamond Casino &amp; Resort</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>2060</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">inte registrerad (ingen MLO-kontroll för den här interiören)</span></dd> </div><div><dt>Radie</dt> <dd><code>120</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDiamondCasinoObject</code></dd> </div></dl>

**IPL:er**

- Alltid laddade: <code>vw_casino_garage</code> <code>vw_casino_carpark</code>

- Källor: <code>S1</code> <code>S6:bob74_ipl/dlc_casino/casino</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20garage%20and%20car%20park" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
