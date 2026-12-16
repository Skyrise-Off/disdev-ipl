---
title: "Los Santos Summer Special"
parent: "Interiører"
nav_order: 18
permalink: "/da/interiors/summer.html"
lang: "da"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Los Santos Summer Special

<figure class="dd-banner"><img src="https://static.wikia.nocookie.net/gtawiki/images/e/ef/LosSantosSummerSpecial-GTAO.png/revision/latest/scale-to-width-down/960" alt="" width="960" height="270" decoding="async"><figcaption>Billede: GTA Wiki, artiklen <a href="https://gta.fandom.com/wiki/GTA_Online:_Los_Santos_Summer_Special" target="_blank" rel="noopener">GTA Online: Los Santos Summer Special</a> (CC BY-SA 3.0)</figcaption></figure>

DLC-pakke: <code>mpsum</code> (Los Santos Summer Special). Laveste spilbuild: <code>2060</code>.

<ul class="dd-pcards">
<li><a class="dd-pcard" href="#summer-yacht-lost"><span class="dd-pcard-body"><span class="dd-pcard-name">The Lost MC yacht</span><span class="dd-pcard-id">summer.yacht.lost</span></span></a></li>
</ul>

<h2 id="summer-yacht-lost">The Lost MC yacht</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum</code> Los Santos Summer Special</span><span class="dd-pill">Laveste build <code>2060</code></span><span class="dd-pill dd-pill--warn">Ikke testet i spillet endnu</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>summer.yacht.lost</code><button type="button" class="vcopy" data-copy="summer.yacht.lost" data-done="Kopieret" aria-label="Kopiér summer.yacht.lost" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Gruppe</dt><dd><code>online</code></dd></div><div><dt>DLC-pakke</dt><dd><code>mpsum</code> <span class="muted">Los Santos Summer Special</span></dd></div><div><dt>Laveste build</dt><dd><code>2060</code></dd></div><div><dt>Indlæses som standard</dt><dd>Nej</dd></div><div><dt>Kan slås fra</dt><dd>Ja</dd></div><div><dt>Koordinater</dt><dd><span class="dd-code"><code>vector3(3622.4673, -4781.03, 9.7116)</code><button type="button" class="vcopy" data-copy="vector3(3622.4673, -4781.03, 9.7116)" data-done="Kopieret" aria-label="Kopiér vector3(3622.4673, -4781.03, 9.7116)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Indgangspunkt</dt><dd><span class="dd-code"><code>vector4(3635.0, -4781.02, 10.71, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3635.0, -4781.02, 10.71, 0.0)" data-done="Kopieret" aria-label="Kopiér vector4(3635.0, -4781.02, 10.71, 0.0)" title="Kopiér"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt fra spilfilerne, endnu ikke målt i spillet</span></dd></div><div><dt>Archetype</dt><dd><span class="muted">ikke registreret (ingen MLO-kontrol for denne interiør)</span></dd></div><div><dt>Radius</dt><dd><code>200</code></dd></div><div><dt>Kontrolleret i spillet</dt><dd><span class="muted">Ikke testet i spillet endnu</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">findes ikke i bob74_ipl</span></dd></div></dl>

**IPL'er**

- Altid indlæst: <code>sum_lost_yacht</code> <code>sum_lost_yacht_int</code>

- Noter: Not in bob74. Off by default (mission location). Archetype probably sum_mpapa_yacht (S2), not matched to these coords.
- Kilder: <code>S1</code>
- [Billeder på GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=The%20Lost%20MC%20yacht)

**Eksempel**

```lua
-- server: samme valg for alle spillere, beholdes efter en genstart
exports['disdev-ipl']:SetEnabled('summer.yacht.lost', true)
```
