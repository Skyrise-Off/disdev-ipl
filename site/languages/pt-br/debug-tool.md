---
title: "Ferramenta de debug"
icon: "target"
nav_order: 9
permalink: "/pt-br/debug-tool.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Ferramenta de debug

Uma pequena ferramenta no jogo para verificar interiores: em que interior você está, quais entity sets estão ativos e um teleporte de um interior do catálogo para o próximo. Ela vem desativada por padrão e não custa nada enquanto está desativada: o comando só responde que ela está desativada e nenhuma thread é executada.

## Ativar

No `server.cfg`, ou no console do servidor (`setr` envia o valor aos jogadores):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Desative de novo com `setr disdev_ipl_debug false`. Mantenha-a desativada em um servidor em produção: qualquer jogador poderia usar o teleporte.

## Comandos

| Comando | O que faz |
|---|---|
| `/ipldebug` | Mostra ou oculta o painel. |
| `/ipldebug next` | Teleporta para o próximo interior do catálogo disponível na sua build. |
| `/ipldebug prev` | Teleporta para o anterior. |
| `/ipldebug tp <id>` | Teleporta para um interior, por exemplo `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Mostra a linha `entry` do lugar onde você está, com sua posição e direção, para registrar o ponto de entrada. |
| `/ipldebug find <model> [radius]` | Mostra no console F8 as tags `hideModel:` e `object:` do objeto do mapa mais próximo desse modelo (raio de 30 m por padrão, 200 m no máximo). Só objetos (portas, props), não prédios fixos. |
| `/ipldebug dump` | Envia ao console do servidor o estado de cada lugar ao seu redor como o jogo o vê: interiores, entity sets, IPLs, timecycles, objetos. |
| `/ipldebug pictures [family]` | Verifica cada imagem do menu e depois abre um visualizador. Digitado de novo: fecha. |

O teleporte leva ao ponto de entrada medido do lugar; senão, a um ponto candidato dos arquivos do jogo quando há piso embaixo; senão, a um piso encontrado nas suas coordenadas.

## O painel

- build do jogo e plataforma (Legacy ou Enhanced);
- `outside` com a sua posição, ou o handle do interior e o hash do nome dele;
- o id e o nome no catálogo, ou `not in the catalogue`;
- o archetype esperado, com `DIFFERENT (custom MLO?)` quando o interior encontrado aqui não é o do jogo;
- os entity sets deste interior que estão ativos agora;
- o estilo e o tint atuais, e se o interior está pronto.

## Relatar um problema

Encontrou um buraco no chão, um interior vazio ou escuro, ou um estilo padrão errado? Abra uma issue no [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) com o id, a sua build do jogo e o que o painel mostra.
