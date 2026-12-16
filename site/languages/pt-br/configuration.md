---
title: "Configuração"
icon: "tool"
nav_order: 6
permalink: "/pt-br/configuration.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Configuração

Não há nada para configurar: com o arquivo `config.lua` como é entregue, cada interior do mundo normal é carregado com o estilo padrão. O arquivo é curto e comentado; altere-o só se quiser algo diferente.

## Opções do config.lua

| Opção | Tipo | Padrão | O que faz |
|---|---|---|---|
| `Config.Groups.world` | booleano | `true` | Correções do mapa e lugares do jogo base (hospital Pillbox, lobby do FIB, Vanilla Unicorn...). |
| `Config.Groups.online` | booleano | `true` | Todos os interiores do GTA Online que a sua build do jogo tem (escritórios, sedes de clube, bunkers, boates...). |
| `Config.Groups.northyankton` | booleano | `false` | North Yankton, longe do mapa (para cenas). |
| `Config.Groups.cayoperico` | booleano | `false` | A ilha de Cayo Perico (muda o oceano, o minimapa e os peds ao redor). |
| `Config.Interiors` | tabela `id = choices` | `{}` | Estilo, tint, variantes, opções ou placa de um interior. Verificado ao iniciar: um valor incorreto mostra uma mensagem clara e o valor de fábrica permanece. |
| `Config.Disabled` | lista de ids | `{}` | Interiores que nunca são alterados. Um MLO personalizado no mesmo lugar já é detectado sozinho quando o catálogo conhece o archetype. |
| `Config.Persist` | booleano | `true` | Mantém após uma reinicialização as escolhas feitas com o comando de console ou a API (KVP do recurso, sem SQL). |
| `Config.Signage` | booleano | `true` | Mostra os nomes (organização, clube) nas telas que o jogo tem para eles. |

Cada interior pertence a um grupo; a página dele no [catálogo](interiors/index.md) informa o grupo.

## Exemplo

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Substituir um lugar pelo seu MLO: desative este lugar (o id dele em `Config.Disabled`). O DisDev IPL carrega o que o jogo carrega no estado normal, incluindo o interior do hospital Pillbox.

## Escolhas {#choices}

A mesma tabela de escolhas é usada por `Config.Interiors`, pelo comando de console e pela API. Todos os campos são opcionais; os nomes vêm da página do interior.

| Campo | Formato | Exemplo |
|---|---|---|
| `style` | um valor dos estilos do interior | `style = 'rich'` |
| `tint` | número inteiro de 0 até o máximo do tint principal | `tint = 3` |
| `tints` | `{ group = number }` para interiores com vários grupos de tint | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, `false` para nenhuma | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | texto de no máximo 32 caracteres, para interiores com placa | `sign = 'My Company'` |

Uma escolha com um único valor errado é recusada por inteiro: nada é aplicado e o console lista os valores possíveis.

## Prioridade

Da mais forte para a mais fraca: prévia local (`Preview`) > visão do jogador (`SetPlayerView`) > estado global (API ou console, mantido após uma reinicialização) > `Config.Interiors` > padrão do catálogo.

Assim, um estilo definido pelo console continua mais forte que o `config.lua` até você digitar `ipl reset <id>`.

## Ferramenta de debug

```cfg
setr disdev_ipl_debug true
```

Ativa o comando `/ipldebug` para testes (desativado por padrão). Veja [Ferramenta de debug](debug-tool.md). Não existe nenhum outro convar.
