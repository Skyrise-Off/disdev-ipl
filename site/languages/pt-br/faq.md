---
title: "Perguntas frequentes"
icon: "book"
nav_order: 10
permalink: "/pt-br/faq.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Perguntas frequentes

## Funciona com ESX, QBCore ou Qbox?

Sim. O disdev-ipl não chama nenhum framework nem inventário. Funciona igual com qualquer framework, ou com nenhum.

## Já foi testado no jogo?

Em parte. O menu e lugares de várias famílias foram verificados no jogo, não todos os lugares. O catálogo e o código também passam nos testes offline. Quando um interior foi verificado individualmente, a página dele mostra a build.

## Posso manter o bob74_ipl?

Não, use um único carregador de IPL: dois carregadores brigam pelos mesmos interiores. O disdev-ipl mostra um aviso quando o bob74_ipl (ou outro recurso de IPL conhecido) está iniciado. Veja [Migrar do bob74_ipl](migrate-from-bob74.md).

## Meu servidor tem um MLO personalizado no mesmo lugar de um interior

Quando o catálogo conhece o archetype do interior, cada cliente o compara com o interior encontrado naquele lugar e deixa intacto um que seja diferente. Muitas entradas ainda não têm o archetype registrado (a página delas informa isso): para essas, adicione o id a `Config.Disabled`. Veja [Configuração](configuration.md).

## Está faltando um interior no meu servidor

Digite `ipl info` no console do servidor: os interiores ignorados aparecem com o motivo. O mais comum é a build do jogo: aumente `sv_enforceGameBuild` até a build mínima indicada na página do interior.

## Ele inclui arquivos do jogo?

Não. Cada IPL, interior e entity set é carregado pelo nome a partir do próprio jogo do jogador. Os nomes de IPLs e de entity sets são fatos do jogo.

## Qual é o custo no cliente?

O recurso foi projetado para 0.00 ms em repouso: entity sets, tints e placas são aplicados somente quando um jogador se aproxima de um interior. Ainda não foi medido no jogo.

## Um jogador pode mudar o que os outros veem?

Não. Somente o servidor escreve o estado compartilhado (funciona com `sv_stateBagStrictMode true`), e os clientes não têm nenhum evento de rede. Um jogador sempre pode mudar o que o próprio jogo mostra, e isso não afeta ninguém mais.

## Como carrego Cayo Perico ou North Yankton?

Defina `Config.Groups.cayoperico = true` ou `Config.Groups.northyankton = true` no `config.lua`. Os dois vêm desativados por padrão porque mudam o mapa muito além de um único interior.

## Como desfaço todas as alterações feitas pelo console?

Digite `ipl reset all` no console do servidor.

## Funciona no GTA V Enhanced?

O recurso detecta o Enhanced e ignora no Legacy o conteúdo exclusivo do Enhanced. O Enhanced roda somente na build mais recente, então o catálogo completo está disponível lá. Ainda não foi testado no Enhanced.

## Posso usar em um script pago?

Sim. A licença MIT permite; mantenha o aviso de licença. Seu script pode verificar `GetResourceState('disdev-ipl') == 'started'` antes de chamar os exports.

## Onde consigo ajuda?

No [Discord da DisDev](https://discord.gg/DrSNm7w7tP) (abra um ticket), ou com uma issue no [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
