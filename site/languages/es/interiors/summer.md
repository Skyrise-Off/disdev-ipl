---
title: "Los Santos Summer Special"
parent: "Interiores"
nav_order: 18
permalink: "/es/interiors/summer.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Los Santos Summer Special

<figure class="dd-banner"><img src="https://static.wikia.nocookie.net/gtawiki/images/e/ef/LosSantosSummerSpecial-GTAO.png/revision/latest/scale-to-width-down/960" alt="" width="960" height="270" decoding="async"><figcaption>Imagen: GTA Wiki, artículo <a href="https://gta.fandom.com/wiki/GTA_Online:_Los_Santos_Summer_Special" target="_blank" rel="noopener">GTA Online: Los Santos Summer Special</a> (CC BY-SA 3.0)</figcaption></figure>

Pack DLC: <code>mpsum</code> (Los Santos Summer Special). Build mínima del juego: <code>2060</code>.

<ul class="dd-pcards">
<li><a class="dd-pcard" href="#summer-yacht-lost"><span class="dd-pcard-body"><span class="dd-pcard-name">The Lost MC yacht</span><span class="dd-pcard-id">summer.yacht.lost</span></span></a></li>
</ul>

<h2 id="summer-yacht-lost">The Lost MC yacht</h2>

<div class="dd-place-head"><span class="dd-pills"><span class="dd-pill"><code>mpsum</code> Los Santos Summer Special</span><span class="dd-pill">Build mínima <code>2060</code></span><span class="dd-pill dd-pill--warn">Aún no probado en el juego</span></span></div>

<dl class="dd-facts dd-facts--interior"><div><dt>ID</dt><dd><span class="dd-code"><code>summer.yacht.lost</code><button type="button" class="vcopy" data-copy="summer.yacht.lost" data-done="Copiado" aria-label="Copiar summer.yacht.lost" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Grupo</dt><dd><code>online</code></dd></div><div><dt>Pack DLC</dt><dd><code>mpsum</code> <span class="muted">Los Santos Summer Special</span></dd></div><div><dt>Build mínima</dt><dd><code>2060</code></dd></div><div><dt>Cargado por defecto</dt><dd>No</dd></div><div><dt>Se puede desactivar</dt><dd>Sí</dd></div><div><dt>Coordenadas</dt><dd><span class="dd-code"><code>vector3(3622.4673, -4781.03, 9.7116)</code><button type="button" class="vcopy" data-copy="vector3(3622.4673, -4781.03, 9.7116)" data-done="Copiado" aria-label="Copiar vector3(3622.4673, -4781.03, 9.7116)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Punto de entrada</dt><dd><span class="dd-code"><code>vector4(3635.0, -4781.02, 10.71, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3635.0, -4781.02, 10.71, 0.0)" data-done="Copiado" aria-label="Copiar vector4(3635.0, -4781.02, 10.71, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato sacado de los archivos del juego, aún no medido en el juego</span></dd></div><div><dt>Arquetipo</dt><dd><span class="muted">no registrado (sin comprobación de MLO para este interior)</span></dd></div><div><dt>Radio</dt><dd><code>200</code></dd></div><div><dt>Comprobado en el juego</dt><dd><span class="muted">Aún no probado en el juego</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">no está en bob74_ipl</span></dd></div></dl>

**IPL**

- Siempre cargados: <code>sum_lost_yacht</code> <code>sum_lost_yacht_int</code>

- Notas: Not in bob74. Off by default (mission location). Archetype probably sum_mpapa_yacht (S2), not matched to these coords.
- Fuentes: <code>S1</code>
- [Imágenes en la GTA Wiki](https://gta.fandom.com/wiki/Special:Search?query=The%20Lost%20MC%20yacht)

**Ejemplo**

```lua
-- servidor: las mismas opciones para todos los jugadores, conservadas tras un reinicio
exports['disdev-ipl']:SetEnabled('summer.yacht.lost', true)
```
