---
title: "Los Santos Summer Special"
parent: "Belső terek"
nav_order: 18
permalink: "/hu/interiors/summer.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Los Santos Summer Special

<figure class="dd-banner"><img src="https://static.wikia.nocookie.net/gtawiki/images/e/ef/LosSantosSummerSpecial-GTAO.png/revision/latest/scale-to-width-down/960" alt="" width="960" height="270" decoding="async"><figcaption>Kép: GTA Wiki, <a href="https://gta.fandom.com/wiki/GTA_Online:_Los_Santos_Summer_Special" target="_blank" rel="noopener">GTA Online: Los Santos Summer Special</a> cikk (CC BY-SA 3.0)</figcaption></figure>

DLC-csomag: <code>mpsum</code> (Los Santos Summer Special). Minimális játék build: <code>2060</code>.

<ul class="dd-pcards">
<li><a class="dd-pcard" href="#summer-yacht-lost"><span class="dd-pcard-body"><span class="dd-pcard-name">The Lost MC yacht</span><span class="dd-pcard-id">summer.yacht.lost</span></span></a></li>
</ul>

<h2 id="summer-yacht-lost">The Lost MC yacht</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum</code> Los Santos Summer Special</span><span class="dd-pill">Minimális build <code>2060</code></span><span class="dd-pill dd-pill--warn">Játékban még nem tesztelve</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>Azonosító</dt><dd><span class="dd-code"><code>summer.yacht.lost</code><button type="button" class="vcopy" data-copy="summer.yacht.lost" data-done="Másolva" aria-label="Másolás summer.yacht.lost" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Csoport</dt><dd><code>online</code></dd></div><div><dt>DLC-csomag</dt><dd><code>mpsum</code> <span class="muted">Los Santos Summer Special</span></dd></div><div><dt>Minimális build</dt><dd><code>2060</code></dd></div><div><dt>Alapból betöltve</dt><dd>Nem</dd></div><div><dt>Kikapcsolható</dt><dd>Igen</dd></div><div><dt>Koordináták</dt><dd><span class="dd-code"><code>vector3(3622.4673, -4781.03, 9.7116)</code><button type="button" class="vcopy" data-copy="vector3(3622.4673, -4781.03, 9.7116)" data-done="Másolva" aria-label="Másolás vector3(3622.4673, -4781.03, 9.7116)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Belépési pont</dt><dd><span class="dd-code"><code>vector4(3635.0, -4781.02, 10.71, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3635.0, -4781.02, 10.71, 0.0)" data-done="Másolva" aria-label="Másolás vector4(3635.0, -4781.02, 10.71, 0.0)" title="Másolás"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">a játék fájljaiból vett jelölt pont, a játékban még nem mérték</span></dd></div><div><dt>Archetype</dt><dd><span class="muted">nincs rögzítve (ehhez a belső térhez nincs MLO-ellenőrzés)</span></dd></div><div><dt>Sugár</dt><dd><code>200</code></dd></div><div><dt>Játékban ellenőrizve</dt><dd><span class="muted">Játékban még nem tesztelve</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">nincs a bob74_ipl-ben</span></dd></div></dl>

**IPL-ek**

- Mindig betöltve: <code>sum_lost_yacht</code> <code>sum_lost_yacht_int</code>

- Megjegyzések: Not in bob74. Off by default (mission location). Archetype probably sum_mpapa_yacht (S2), not matched to these coords.
- Források: <code>S1</code>
- [Képek a GTA Wikin](https://gta.fandom.com/wiki/Special:Search?query=The%20Lost%20MC%20yacht)

**Példa**

```lua
-- szerver: ugyanaz a választás minden játékosnak, újraindítás után is megmarad
exports['disdev-ipl']:SetEnabled('summer.yacht.lost', true)
```
