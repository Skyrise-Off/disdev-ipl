---
title: "Other base map fixes"
parent: "Base game world"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/pt-br/interiors/world.html"
permalink: "/pt-br/places/other-base-map-fixes.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Other base map fixes

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.misc/1-full.webp' | relative_url }}" alt="Other base map fixes, captura feita no jogo" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.misc/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.misc/2-card.webp' | relative_url }}" alt="Other base map fixes, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.misc/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.misc/3-card.webp' | relative_url }}" alt="Other base map fixes, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturas do jogo por DisDev. Conteúdo do jogo © Rockstar Games / Take-Two Interactive. Estas imagens não estão sob a licença MIT.</figcaption></figure>

<p class="dd-place-sentence">Faz parte de &quot;Base game&quot; (Base game world).</p>

<p class="dd-warn-small">Ainda não testado no jogo. Os dados vêm dos arquivos do jogo e do bob74_ipl: teste primeiro em um servidor de testes.</p>

## Onde fica {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(18.9, -638.72, 19.69)</code><button type="button" class="vcopy" data-copy="vector3(18.9, -638.72, 19.69)" data-done="Copiado" aria-label="Copiar vector3(18.9, -638.72, 19.69)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ponto de entrada</dt> <dd><span class="dd-code"><code>vector4(18.9, -638.72, 19.69, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(18.9, -638.72, 19.69, 0.0)" data-done="Copiado" aria-label="Copiar vector4(18.9, -638.72, 19.69, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ainda não registrado: este vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.misc</code><button type="button" class="vcopy" data-copy="world.fix.misc" data-done="Copiado" aria-label="Copiar world.fix.misc" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## O que você pode mudar {#change}

Aqui não há nada a ajustar, só ligar ou desligar.

### Ligar ou desligar

Carregado por padrão: Sim.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.misc', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.misc', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('world.fix.misc', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemplo completo {#example}

```lua
-- config.lua: suas escolhas, aplicadas a cada inicialização
Config.Interiors['world.fix.misc'] = {
    -- nada a escolher aqui, só ligar ou desligar
}

-- servidor: as mesmas escolhas para todos os jogadores, mantidas após uma reinicialização
exports['disdev-ipl']:SetEnabled('world.fix.misc', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalhes técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>world</code></dd> </div><div><dt>Pacote DLC</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Build mínima</dt> <dd><code>1</code></dd> </div><div><dt>Carregado por padrão</dt> <dd>Sim</dd> </div><div><dt>Pode ser desativado</dt> <dd>Sim</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">não registrado (sem verificação de MLO para este interior)</span></dd> </div><div><dt>Raio</dt> <dd><code>60</code></dd> </div><div><dt>Verificado no jogo</dt> <dd><span class="muted">Ainda não testado no jogo</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">carregado pelo bob74_ipl sem export (gtav/base.lua)</span></dd> </div></dl>

**IPLs**

- Sempre carregados: <code>v_tunnel_hole</code> <code>Carwash_with_spinners</code> <code>id2_14_during_door</code> <code>id2_14_during1</code> <code>ch1_02_open</code> <code>methtrailer_grp1</code> <code>dt1_21_prop_lift_on</code>

- Notas: IPLs spread over the map; coords = v_tunnel_hole position (site and debug only).
- Fontes: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Other%20base%20map%20fixes" target="_blank" rel="noopener">Imagens na GTA Wiki</a>

</details>
