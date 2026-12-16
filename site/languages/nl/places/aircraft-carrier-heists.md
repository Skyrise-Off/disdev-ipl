---
title: "Aircraft carrier (Heists)"
parent: "Heists"
grand_parent: "Plekken"
nav_exclude: true
nav_url: "/nl/interiors/heist.html"
permalink: "/nl/places/aircraft-carrier-heists.html"
lang: "nl"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Aircraft carrier (Heists)

<figure class="dd-place-photos"><a href="https://gta.fandom.com/wiki/USS_Luxington_ATT-16" target="_blank" rel="noopener" title="USS Luxington ATT-16 (GTA Wiki)"><img class="dd-hero-photo" src="https://static.wikia.nocookie.net/gtawiki/images/f/f9/USSLuxington-GTAO-front.jpg/revision/latest/scale-to-width-down/960" alt="" width="960" height="540" decoding="async"></a><figcaption>Afbeelding: GTA Wiki, artikel USS Luxington ATT-16 (CC BY-SA 3.0)</figcaption></figure>

<p class="dd-place-sentence">Onderdeel van &quot;Heists&quot; (Heists).</p>

<p class="dd-warn-small">Nog niet getest in het spel. De gegevens komen uit de spelbestanden en uit bob74_ipl: probeer het eerst op een testserver.</p>

## Waar het is {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coördinaten</dt> <dd><span class="dd-code"><code>vector3(3082.3117, -4717.1191, 15.2622)</code><button type="button" class="vcopy" data-copy="vector3(3082.3117, -4717.1191, 15.2622)" data-done="Gekopieerd" aria-label="Kopiëren vector3(3082.3117, -4717.1191, 15.2622)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingangspunt</dt> <dd><span class="dd-code"><code>vector4(3058.0, -4700.8, 6.08, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3058.0, -4700.8, 6.08, 0.0)" data-done="Gekopieerd" aria-label="Kopiëren vector4(3058.0, -4700.8, 6.08, 0.0)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidaatpunt uit de spelbestanden, nog niet in het spel gemeten</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>heist.carrier.main</code><button type="button" class="vcopy" data-copy="heist.carrier.main" data-done="Gekopieerd" aria-label="Kopiëren heist.carrier.main" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Wat je kunt wijzigen {#change}

Hier valt niets in te stellen, behalve aan of uit zetten.

### Aan of uit zetten

Standaard geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" data-done="Gekopieerd" aria-label="Kopiëren exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" title="Kopiëren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Volledig voorbeeld {#example}

```lua
-- config.lua: jouw keuzes, bij elke start toegepast
Config.Interiors['heist.carrier.main'] = {
    -- hier valt niets te kiezen, alleen aan of uit
}

-- server: dezelfde keuzes voor elke speler, bewaard na een herstart
exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groep</dt> <dd><code>online</code></dd> </div><div><dt>DLC-pakket</dt> <dd><code>mpheist</code> <span class="muted">Heists</span></dd> </div><div><dt>Minimale build</dt> <dd><code>1604</code></dd> </div><div><dt>Standaard geladen</dt> <dd>Ja</dd> </div><div><dt>Kan worden uitgezet</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">niet vastgelegd (geen MLO-controle voor deze interior)</span></dd> </div><div><dt>Straal</dt> <dd><code>300</code></dd> </div><div><dt>In de game gecontroleerd</dt> <dd><span class="muted">Nog niet getest in de game</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetHeistCarrierObject</code></dd> </div></dl>

**IPLs**

- Altijd geladen: <code>hei_carrier</code> <code>hei_carrier_int1</code> <code>hei_carrier_int2</code> <code>hei_carrier_int3</code> <code>hei_carrier_int4</code> <code>hei_carrier_int5</code> <code>hei_carrier_int6</code> <code>hei_carrier_lodlights</code>

- Bronnen: <code>S1</code> <code>S6:bob74_ipl/dlc_heists/carrier</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20carrier" target="_blank" rel="noopener">Afbeeldingen op de GTA Wiki</a>

</details>
