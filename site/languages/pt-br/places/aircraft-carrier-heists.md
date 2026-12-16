---
title: "Aircraft carrier (Heists)"
parent: "Heists"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/pt-br/interiors/heist.html"
permalink: "/pt-br/places/aircraft-carrier-heists.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Aircraft carrier (Heists)

<figure class="dd-place-photos"><a href="https://gta.fandom.com/wiki/USS_Luxington_ATT-16" target="_blank" rel="noopener" title="USS Luxington ATT-16 (GTA Wiki)"><img class="dd-hero-photo" src="https://static.wikia.nocookie.net/gtawiki/images/f/f9/USSLuxington-GTAO-front.jpg/revision/latest/scale-to-width-down/960" alt="" width="960" height="540" decoding="async"></a><figcaption>Imagem: GTA Wiki, artigo USS Luxington ATT-16 (CC BY-SA 3.0)</figcaption></figure>

<p class="dd-place-sentence">Faz parte de &quot;Heists&quot; (Heists).</p>

<p class="dd-warn-small">Ainda não testado no jogo. Os dados vêm dos arquivos do jogo e do bob74_ipl: teste primeiro em um servidor de testes.</p>

## Onde fica {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(3082.3117, -4717.1191, 15.2622)</code><button type="button" class="vcopy" data-copy="vector3(3082.3117, -4717.1191, 15.2622)" data-done="Copiado" aria-label="Copiar vector3(3082.3117, -4717.1191, 15.2622)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ponto de entrada</dt> <dd><span class="dd-code"><code>vector4(3058.0, -4700.8, 6.08, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3058.0, -4700.8, 6.08, 0.0)" data-done="Copiado" aria-label="Copiar vector4(3058.0, -4700.8, 6.08, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ponto candidato tirado dos arquivos do jogo, ainda não medido no jogo</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>heist.carrier.main</code><button type="button" class="vcopy" data-copy="heist.carrier.main" data-done="Copiado" aria-label="Copiar heist.carrier.main" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## O que você pode mudar {#change}

Aqui não há nada a ajustar, só ligar ou desligar.

### Ligar ou desligar

Carregado por padrão: Sim.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Exemplo completo {#example}

```lua
-- config.lua: suas escolhas, aplicadas a cada inicialização
Config.Interiors['heist.carrier.main'] = {
    -- nada a escolher aqui, só ligar ou desligar
}

-- servidor: as mesmas escolhas para todos os jogadores, mantidas após uma reinicialização
exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Detalhes técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>online</code></dd> </div><div><dt>Pacote DLC</dt> <dd><code>mpheist</code> <span class="muted">Heists</span></dd> </div><div><dt>Build mínima</dt> <dd><code>1604</code></dd> </div><div><dt>Carregado por padrão</dt> <dd>Sim</dd> </div><div><dt>Pode ser desativado</dt> <dd>Sim</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">não registrado (sem verificação de MLO para este interior)</span></dd> </div><div><dt>Raio</dt> <dd><code>300</code></dd> </div><div><dt>Verificado no jogo</dt> <dd><span class="muted">Ainda não testado no jogo</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetHeistCarrierObject</code></dd> </div></dl>

**IPLs**

- Sempre carregados: <code>hei_carrier</code> <code>hei_carrier_int1</code> <code>hei_carrier_int2</code> <code>hei_carrier_int3</code> <code>hei_carrier_int4</code> <code>hei_carrier_int5</code> <code>hei_carrier_int6</code> <code>hei_carrier_lodlights</code>

- Fontes: <code>S1</code> <code>S6:bob74_ipl/dlc_heists/carrier</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20carrier" target="_blank" rel="noopener">Imagens na GTA Wiki</a>

</details>
