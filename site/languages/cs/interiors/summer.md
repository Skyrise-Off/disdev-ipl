---
title: "Los Santos Summer Special"
parent: "Interiéry"
nav_order: 18
permalink: "/cs/interiors/summer.html"
lang: "cs"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Los Santos Summer Special

<figure class="dd-banner"><img src="https://static.wikia.nocookie.net/gtawiki/images/e/ef/LosSantosSummerSpecial-GTAO.png/revision/latest/scale-to-width-down/960" alt="" width="960" height="270" decoding="async"><figcaption>Obrázek: GTA Wiki, článek <a href="https://gta.fandom.com/wiki/GTA_Online:_Los_Santos_Summer_Special" target="_blank" rel="noopener">GTA Online: Los Santos Summer Special</a> (CC BY-SA 3.0)</figcaption></figure>

Balíček DLC: <code>mpsum</code> (Los Santos Summer Special). Minimální build hry: <code>2060</code>.

<ul class="dd-pcards">
<li><a class="dd-pcard" href="#summer-yacht-lost"><span class="dd-pcard-body"><span class="dd-pcard-name">The Lost MC yacht</span><span class="dd-pcard-id">summer.yacht.lost</span></span></a></li>
</ul>

<h2 id="summer-yacht-lost">The Lost MC yacht</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum</code> Los Santos Summer Special</span><span class="dd-pill">Minimální build <code>2060</code></span><span class="dd-pill dd-pill--warn">Ještě netestováno ve hře</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>summer.yacht.lost</code><button type="button" class="vcopy" data-copy="summer.yacht.lost" data-done="Zkopírováno" aria-label="Kopírovat summer.yacht.lost" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Skupina</dt><dd><code>online</code></dd></div><div><dt>Balíček DLC</dt><dd><code>mpsum</code> <span class="muted">Los Santos Summer Special</span></dd></div><div><dt>Minimální build</dt><dd><code>2060</code></dd></div><div><dt>Načteno ve výchozím stavu</dt><dd>Ne</dd></div><div><dt>Lze vypnout</dt><dd>Ano</dd></div><div><dt>Souřadnice</dt><dd><span class="dd-code"><code>vector3(3622.4673, -4781.03, 9.7116)</code><button type="button" class="vcopy" data-copy="vector3(3622.4673, -4781.03, 9.7116)" data-done="Zkopírováno" aria-label="Kopírovat vector3(3622.4673, -4781.03, 9.7116)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Bod vstupu</dt><dd><span class="dd-code"><code>vector4(3635.0, -4781.02, 10.71, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3635.0, -4781.02, 10.71, 0.0)" data-done="Zkopírováno" aria-label="Kopírovat vector4(3635.0, -4781.02, 10.71, 0.0)" title="Kopírovat"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidátní bod ze souborů hry, zatím nezměřený ve hře</span></dd></div><div><dt>Archetyp</dt><dd><span class="muted">nezaznamenáno (pro tento interiér není kontrola MLO)</span></dd></div><div><dt>Poloměr</dt><dd><code>200</code></dd></div><div><dt>Ověřeno ve hře</dt><dd><span class="muted">Ještě netestováno ve hře</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">není v bob74_ipl</span></dd></div></dl>

**IPL**

- Vždy načteno: <code>sum_lost_yacht</code> <code>sum_lost_yacht_int</code>

- Poznámky: Not in bob74. Off by default (mission location). Archetype probably sum_mpapa_yacht (S2), not matched to these coords.
- Zdroje: <code>S1</code>
- [Obrázky na GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=The%20Lost%20MC%20yacht)

**Příklad**

```lua
-- server: stejné volby pro každého hráče, uchované po restartu
exports['disdev-ipl']:SetEnabled('summer.yacht.lost', true)
```
