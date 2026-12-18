---
title: "Bahama Mamas West"
parent: "Base game world"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/world.html"
permalink: "/sv/places/bahama-mamas-west.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bahama Mamas West

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.bahamamamas/1-full.webp' | relative_url }}" alt="Bahama Mamas West, skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.bahamamamas/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.bahamamamas/2-card.webp' | relative_url }}" alt="Bahama Mamas West, vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.bahamamamas/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.bahamamamas/3-card.webp' | relative_url }}" alt="Bahama Mamas West, vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”Heists” (Base game world).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(-1395.68, -600.04, 29.75)</code><button type="button" class="vcopy" data-copy="vector3(-1395.68, -600.04, 29.75)" data-done="Kopierat" aria-label="Kopiera vector3(-1395.68, -600.04, 29.75)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(-1387.08, -588.4, 30.32, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1387.08, -588.4, 30.32, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(-1387.08, -588.4, 30.32, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.bahamamamas</code><button type="button" class="vcopy" data-copy="world.fix.bahamamamas" data-done="Kopierat" aria-label="Kopiera world.fix.bahamamamas" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

Här finns inget att ställa in, förutom att slå på eller av.

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.bahamamamas', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.bahamamamas', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('world.fix.bahamamamas', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['world.fix.bahamamamas'] = {
    -- inget att välja här, bara på eller av
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('world.fix.bahamamamas', false)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>world</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>mpheist</code> <span class="muted">Heists</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>1604</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>v_bahama</code></dd> </div><div><dt>Radie</dt> <dd><code>60</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetBahamaMamasObject</code></dd> </div></dl>

**IPL:er**

- Alltid laddade: <code>hei_sm_16_interior_v_bahama_milo_</code>

- Källor: <code>S1</code> <code>S2</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bahama%20Mamas%20West" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
