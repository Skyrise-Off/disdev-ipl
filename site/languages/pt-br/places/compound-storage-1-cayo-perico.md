---
title: "Compound storage 1 (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/pt-br/interiors/cayoperico.html"
permalink: "/pt-br/places/compound-storage-1-cayo-perico.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Compound storage 1 (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.storage.north/1-full.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), captura feita no jogo" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.storage.north/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.storage.north/2-card.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.storage.north/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.storage.north/3-card.webp' | relative_url }}" alt="Compound storage 1 (Cayo Perico), vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturas do jogo por DisDev. Conteúdo do jogo © Rockstar Games / Take-Two Interactive. Estas imagens não estão sob a licença MIT.</figcaption></figure>

<p class="dd-place-sentence">Faz parte de &quot;The Cayo Perico Heist&quot; (Cayo Perico).</p>

<p class="dd-warn-small">Ainda não testado no jogo. Os dados vêm dos arquivos do jogo e do bob74_ipl: teste primeiro em um servidor de testes.</p>

## Onde fica {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(5027.08, -5736.02, 16.87)</code><button type="button" class="vcopy" data-copy="vector3(5027.08, -5736.02, 16.87)" data-done="Copiado" aria-label="Copiar vector3(5027.08, -5736.02, 16.87)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ponto de entrada</dt> <dd><span class="dd-code"><code>vector4(5027.08, -5736.02, 16.87, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5027.08, -5736.02, 16.87, 0.0)" data-done="Copiado" aria-label="Copiar vector4(5027.08, -5736.02, 16.87, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ainda não registrado: este vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.storage.north</code><button type="button" class="vcopy" data-copy="cayoperico.storage.north" data-done="Copiado" aria-label="Copiar cayoperico.storage.north" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## O que você pode mudar {#change}

Aqui não há nada a ajustar, só ligar ou desligar.

### Ligar ou desligar

Este lugar sempre faz parte do mapa: não há interruptor para desligá-lo.

## Exemplo completo {#example}

```lua
-- config.lua: suas escolhas, aplicadas a cada inicialização
Config.Interiors['cayoperico.storage.north'] = {
    -- nada a escolher aqui, só ligar ou desligar
}

-- servidor: as mesmas escolhas para todos os jogadores, mantidas após uma reinicialização
local interior = exports['disdev-ipl']:GetInterior('cayoperico.storage.north')
```

<details class="dd-tech" markdown="1">
<summary>Detalhes técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>cayoperico</code></dd> </div><div><dt>Pacote DLC</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Build mínima</dt> <dd><code>2189</code></dd> </div><div><dt>Carregado por padrão</dt> <dd>Sim</dd> </div><div><dt>Pode ser desativado</dt> <dd>Não <span class="muted">(vem com {ID})</span></dd> </div><div><dt>Archetype</dt> <dd><code>h4_dlc_island_store_2</code></dd> </div><div><dt>Raio</dt> <dd><code>60</code></dd> </div><div><dt>Verificado no jogo</dt> <dd><span class="muted">Ainda não testado no jogo</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">não está no bob74_ipl</span></dd> </div></dl>

- Notas: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. Listing only: no entity set.
- Fontes: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20storage%201" target="_blank" rel="noopener">Imagens na GTA Wiki</a>

</details>
