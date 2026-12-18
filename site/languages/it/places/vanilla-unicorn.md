---
title: "Vanilla Unicorn"
parent: "Story mode"
grand_parent: "Luoghi"
nav_exclude: true
nav_url: "/it/interiors/story.html"
permalink: "/it/places/vanilla-unicorn.html"
lang: "it"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Vanilla Unicorn

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.club.stripclub/1-full.webp' | relative_url }}" alt="Vanilla Unicorn, schermata presa nel gioco" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.club.stripclub/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.club.stripclub/2-card.webp' | relative_url }}" alt="Vanilla Unicorn, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.club.stripclub/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.club.stripclub/3-card.webp' | relative_url }}" alt="Vanilla Unicorn, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Schermate del gioco di DisDev. Contenuti del gioco © Rockstar Games / Take-Two Interactive. Queste immagini non sono sotto licenza MIT.</figcaption></figure>

<p class="dd-place-sentence">Parte di «Base game» (Story mode).</p>

<p class="dd-warn-small">Non ancora provato nel gioco. I dati vengono dai file del gioco e da bob74_ipl: provalo prima su un server di test.</p>

## Dove si trova {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordinate</dt> <dd><span class="dd-code"><code>vector3(128.79, -1292.1, 27.89)</code><button type="button" class="vcopy" data-copy="vector3(128.79, -1292.1, 27.89)" data-done="Copiato" aria-label="Copia vector3(128.79, -1292.1, 27.89)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punto di ingresso</dt> <dd><span class="dd-code"><code>vector4(126.12, -1278.51, 29.27, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(126.12, -1278.51, 29.27, 0.0)" data-done="Copiato" aria-label="Copia vector4(126.12, -1278.51, 29.27, 0.0)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punto candidato preso dai file del gioco, non ancora misurato in gioco</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.club.stripclub</code><button type="button" class="vcopy" data-copy="story.club.stripclub" data-done="Copiato" aria-label="Copia story.club.stripclub" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Cosa puoi cambiare {#change}

### Accenderlo o spegnerlo

Caricato per impostazione predefinita: Sì.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Ogni pulsante copia una riga completa che funziona da sola (script del server, le stesse scelte di config.lua). L'esempio completo qui sotto riunisce tutto.

### Opzioni

| Opzione | Caricato di default | Riga da copiare |
|---|---|---|
| Trevor’s mess | No | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })" data-done="Copiato" aria-label="Copia exports['disdev-ipl']:SetStyle('story.club.stripclub', { options = { trevormess = true } })" title="Copia"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Esempio completo {#example}

```lua
-- config.lua: le tue scelte, applicate a ogni avvio
Config.Interiors['story.club.stripclub'] = {
    options = {
        trevormess = false, -- Trevor’s mess
    },
}

-- server: stesse scelte per tutti i giocatori, mantenute dopo un riavvio
exports['disdev-ipl']:SetEnabled('story.club.stripclub', false)

-- client: posiziona i tuoi oggetti quando l'interno è pronto
exports['disdev-ipl']:OnReady('story.club.stripclub', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Dettagli tecnici</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Gruppo</dt> <dd><code>world</code></dd> </div><div><dt>Pacchetto DLC</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Build minima</dt> <dd><code>1</code></dd> </div><div><dt>Caricato di default</dt> <dd>Sì</dd> </div><div><dt>Disattivabile</dt> <dd>Sì</dd> </div><div><dt>Archetipo</dt> <dd><code>v_strip3</code></dd> </div><div><dt>Raggio</dt> <dd><code>60</code></dd> </div><div><dt>Verificato in gioco</dt> <dd><span class="muted">Non ancora testato in gioco</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetStripClubObject</code></dd> </div></dl>

**IPL**

- Stanza caricata dal gioco (rimossa quando si disattiva): <code>lr_sc1_04_interior_v_strip3_milo_</code>

**Opzioni**

| Opzione | Caricato di default | Entity set |
|---|---|---|
| <code>trevormess</code> | No | <code>V_19_Trevor_Mess</code> |

- Fonti: <code>S2</code> <code>S6:bob74_ipl/gtav/stripclub</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Vanilla%20Unicorn" target="_blank" rel="noopener">Immagini sul GTA Wiki</a>

</details>
