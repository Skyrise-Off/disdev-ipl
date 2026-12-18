---
title: "Casino loading bay"
parent: "The Diamond Casino Heist"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/pt-br/interiors/casinoheist.html"
permalink: "/pt-br/places/casino-loading-bay.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Casino loading bay

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/casinoheist.loading.main/1-full.webp' | relative_url }}" alt="Casino loading bay, captura feita no jogo" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/casinoheist.loading.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.loading.main/2-card.webp' | relative_url }}" alt="Casino loading bay, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/casinoheist.loading.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/casinoheist.loading.main/3-card.webp' | relative_url }}" alt="Casino loading bay, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturas do jogo por DisDev. Conteúdo do jogo © Rockstar Games / Take-Two Interactive. Estas imagens não estão sob a licença MIT.</figcaption></figure>

<p class="dd-place-sentence">Faz parte de &quot;The Diamond Casino Heist&quot; (The Diamond Casino Heist).</p>

<p class="dd-warn-small">Ainda não testado no jogo. Os dados vêm dos arquivos do jogo e do bob74_ipl: teste primeiro em um servidor de testes.</p>

## Onde fica {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(2554.0, -281.4, -64.7)</code><button type="button" class="vcopy" data-copy="vector3(2554.0, -281.4, -64.7)" data-done="Copiado" aria-label="Copiar vector3(2554.0, -281.4, -64.7)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ponto de entrada</dt> <dd><span class="dd-code"><code>vector4(2536.276, -278.98, -64.722, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2536.276, -278.98, -64.722, 0.0)" data-done="Copiado" aria-label="Copiar vector4(2536.276, -278.98, -64.722, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>casinoheist.loading.main</code><button type="button" class="vcopy" data-copy="casinoheist.loading.main" data-done="Copiado" aria-label="Copiar casinoheist.loading.main" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## O que você pode mudar {#change}

Aqui não há nada a ajustar, só ligar ou desligar.

### Ligar ou desligar

Carregado por padrão: Sim.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('casinoheist.loading.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('casinoheist.loading.main', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('casinoheist.loading.main', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemplo completo {#example}

```lua
-- config.lua: suas escolhas, aplicadas a cada inicialização
Config.Interiors['casinoheist.loading.main'] = {
    -- nada a escolher aqui, só ligar ou desligar
}

-- servidor: as mesmas escolhas para todos os jogadores, mantidas após uma reinicialização
exports['disdev-ipl']:SetEnabled('casinoheist.loading.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalhes técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>online</code></dd> </div><div><dt>Pacote DLC</dt> <dd><code>mpheist3</code> <span class="muted">The Diamond Casino Heist</span></dd> </div><div><dt>Build mínima</dt> <dd><code>2060</code></dd> </div><div><dt>Carregado por padrão</dt> <dd>Sim</dd> </div><div><dt>Pode ser desativado</dt> <dd>Sim</dd> </div><div><dt>Archetype</dt> <dd><code>ch_dlc_casino_loading</code></dd> </div><div><dt>Raio</dt> <dd><code>80</code></dd> </div><div><dt>Verificado no jogo</dt> <dd><span class="muted">Ainda não testado no jogo</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetDiamondCasinoObject</code></dd> </div></dl>

**IPLs**

- Sala carregada pelo jogo (removida ao desativar): <code>ch_int_placement_ch_interior_5_dlc_casino_loading_milo_</code>

- Notas: bob74 dlc_casino/casino.lua gives only its point ('Loading Bay Garage', entry). coords and archetype from S5 fm_mission_controller (ch_DLC_Casino_Loading). No entity set: listing and debug teleport only.
- Fontes: <code>S2</code> <code>S5:fm_mission_controller</code> <code>S6:bob74_ipl/dlc_casino/casino</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Diamond%20Casino%20loading%20bay" target="_blank" rel="noopener">Imagens na GTA Wiki</a>

</details>
