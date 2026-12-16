---
title: "Aircraft carrier (Heists)"
parent: "Heists"
grand_parent: "Orte"
nav_exclude: true
nav_url: "/de/interiors/heist.html"
permalink: "/de/places/aircraft-carrier-heists.html"
lang: "de"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Aircraft carrier (Heists)

<figure class="dd-place-photos"><a href="https://gta.fandom.com/wiki/USS_Luxington_ATT-16" target="_blank" rel="noopener" title="USS Luxington ATT-16 (GTA Wiki)"><img class="dd-hero-photo" src="https://static.wikia.nocookie.net/gtawiki/images/f/f9/USSLuxington-GTAO-front.jpg/revision/latest/scale-to-width-down/960" alt="" width="960" height="540" decoding="async"></a><figcaption>Bild: GTA Wiki, Artikel USS Luxington ATT-16 (CC BY-SA 3.0)</figcaption></figure>

<p class="dd-place-sentence">Teil von „Heists“ (Heists).</p>

<p class="dd-warn-small">Noch nicht im Spiel getestet. Die Daten stammen aus den Spieldateien und aus bob74_ipl: Probieren Sie es zuerst auf einem Testserver.</p>

## Wo er liegt {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinaten</dt> <dd><span class="dd-code"><code>vector3(3082.3117, -4717.1191, 15.2622)</code><button type="button" class="vcopy" data-copy="vector3(3082.3117, -4717.1191, 15.2622)" data-done="Kopiert" aria-label="Kopieren vector3(3082.3117, -4717.1191, 15.2622)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Eingangspunkt</dt> <dd><span class="dd-code"><code>vector4(3058.0, -4700.8, 6.08, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3058.0, -4700.8, 6.08, 0.0)" data-done="Kopiert" aria-label="Kopieren vector4(3058.0, -4700.8, 6.08, 0.0)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">Kandidatenpunkt aus den Spieldateien, noch nicht im Spiel gemessen</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>heist.carrier.main</code><button type="button" class="vcopy" data-copy="heist.carrier.main" data-done="Kopiert" aria-label="Kopieren heist.carrier.main" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Was Sie ändern können {#change}

Hier gibt es nichts einzustellen außer An und Aus.

### Ein- oder ausschalten

Standardmäßig geladen: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" data-done="Kopiert" aria-label="Kopieren exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" title="Kopieren"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Vollständiges Beispiel {#example}

```lua
-- config.lua: Ihre Auswahl, bei jedem Start angewendet
Config.Interiors['heist.carrier.main'] = {
    -- hier ist nichts auszuwählen, nur An oder Aus
}

-- Server: dieselben Auswahlen für alle Spieler, nach einem Neustart erhalten
exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Technische Details</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppe</dt> <dd><code>online</code></dd> </div><div><dt>DLC-Paket</dt> <dd><code>mpheist</code> <span class="muted">Heists</span></dd> </div><div><dt>Minimaler Build</dt> <dd><code>1604</code></dd> </div><div><dt>Standardmäßig geladen</dt> <dd>Ja</dd> </div><div><dt>Abschaltbar</dt> <dd>Ja</dd> </div><div><dt>Archetyp</dt> <dd><span class="muted">nicht erfasst (keine MLO-Prüfung für dieses Interior)</span></dd> </div><div><dt>Radius</dt> <dd><code>300</code></dd> </div><div><dt>Im Spiel geprüft</dt> <dd><span class="muted">Noch nicht im Spiel getestet</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetHeistCarrierObject</code></dd> </div></dl>

**IPLs**

- Immer geladen: <code>hei_carrier</code> <code>hei_carrier_int1</code> <code>hei_carrier_int2</code> <code>hei_carrier_int3</code> <code>hei_carrier_int4</code> <code>hei_carrier_int5</code> <code>hei_carrier_int6</code> <code>hei_carrier_lodlights</code>

- Quellen: <code>S1</code> <code>S6:bob74_ipl/dlc_heists/carrier</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20carrier" target="_blank" rel="noopener">Bilder im GTA Wiki</a>

</details>
