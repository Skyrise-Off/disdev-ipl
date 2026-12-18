---
title: "Vanilla Unicorn"
parent: "Story mode"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/story.html"
permalink: "/sv/places/vanilla-unicorn.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vanilla Unicorn

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.club.stripclub/1-full.webp' | relative_url }}" alt="Vanilla Unicorn, skärmdump från spelet" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.club.stripclub/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.club.stripclub/2-card.webp' | relative_url }}" alt="Vanilla Unicorn, vy 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.club.stripclub/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.club.stripclub/3-card.webp' | relative_url }}" alt="Vanilla Unicorn, vy 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Skärmdumpar från spelet av DisDev. Spelinnehåll © Rockstar Games / Take-Two Interactive. Dessa bilder omfattas inte av MIT-licensen.</figcaption></figure>

<p class="dd-place-sentence">Del av ”Base game” (Story mode).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(128.79, -1292.1, 27.89)</code><button type="button" class="vcopy" data-copy="vector3(128.79, -1292.1, 27.89)" data-done="Kopierat" aria-label="Kopiera vector3(128.79, -1292.1, 27.89)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(126.12, -1278.51, 29.27, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(126.12, -1278.51, 29.27, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(126.12, -1278.51, 29.27, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.club.stripclub</code><button type="button" class="vcopy" data-copy="story.club.stripclub" data-done="Kopierat" aria-label="Kopiera story.club.stripclub" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Alternativ

| Alternativ | Laddas som standard | Rad att kopiera |
|---|---|---|
| Trevor’s mess | Nej | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['story.club.stripclub'] = {
    options = {
        trevormess = false, -- Trevor’s mess
    },
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)

-- klient: placera dina egna objekt när interiören är redo
exports['disdev-ipl']:OnReady('story.club.stripclub', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>world</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>1</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><code>v_strip3</code></dd> </div><div><dt>Radie</dt> <dd><code>60</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetStripClubObject</code></dd> </div></dl>

**IPL:er**

- Rum som spelet laddar (tas bort när platsen stängs av): <code>lr_sc1_04_interior_v_strip3_milo_</code>

**Alternativ**

| Alternativ | Laddas som standard | Entity sets |
|---|---|---|
| <code>trevormess</code> | Nej | <code>V_19_Trevor_Mess</code> |

- Källor: <code>S2</code> <code>S6:bob74_ipl/gtav/stripclub</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vanilla%20Unicorn" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
