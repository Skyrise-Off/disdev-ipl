---
title: "API para desenvolvedores"
icon: "code"
nav_order: 8
permalink: "/pt-br/api.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# API para desenvolvedores

Todos os exports são chamados com `exports['disdev-ipl']:Name(...)`. Os ids de interior, estilos, variantes e opções estão na página de cada interior do [catálogo](interiors/index.md); a tabela de escolhas está descrita em [Configuração](configuration.md#choices).

- **Os exports de servidor** decidem para todos os jogadores: sincronizados por state bags e mantidos após uma reinicialização (a menos que `persist = false`).
- **Os exports de cliente** são locais a um jogador: prévia, estado de prontidão, qualquer IPL.
- **A ordem de início não importa**: uma chamada feita antes de o disdev-ipl estar pronto é guardada e executada assim que ele fica pronto (ela retorna `true, 'queued'`).
- **Toda chamada é verificada**: uma chamada inválida não altera nada e retorna `false` com um motivo. Nenhum cliente pode alterar o estado compartilhado: os clientes não têm nenhum evento de rede.

## Exports de servidor

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Define escolhas para todos os jogadores. `choices` é mesclado ao que já está definido. `opts.persist = false` mantém a alteração só até a próxima reinicialização.

```lua
local ok, reason, detail = exports['disdev-ipl']:SetStyle('executive.office.arcadius', {
    style = 'rich',
    options = { booze = true, cash_01 = true },
})
if not ok then print(reason, detail) end
```

### GetStyle

```lua
choices, reason = exports['disdev-ipl']:GetStyle(id)
```

Retorna as escolhas efetivas (todos os campos preenchidos, com os padrões mesclados), ou `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

Remove as escolhas definidas pela API ou pelo console para este interior: volta ao `config.lua` e depois ao padrão do catálogo.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled e IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Carrega (`true`) ou descarrega (`false`) um interior para todos os jogadores. Os interiores que dividem o mesmo lugar (`exclusiveWith`) se descarregam mutuamente. `IsEnabled` é `true` somente se o interior estiver ativado e disponível nesta build. As salas que o jogo sempre tem no mapa não têm interruptor (`switchable` é `false` em `GetInterior`): `SetEnabled(id, false)` responde `not_switchable`.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Escolhas vistas por um único jogador (por exemplo, o dono de um apartamento e os convidados para quem você também dá a visão). Se `choices` for `nil`, a visão é removida. As visões são removidas quando o jogador sai.

```lua
-- the owner and a guest see the same decoration
for _, playerId in ipairs({ owner, guest }) do
    exports['disdev-ipl']:SetPlayerView(playerId, 'apartment.penthouse.eclipse1', { style = 'regal' })
end
-- back to the shared style
exports['disdev-ipl']:SetPlayerView(guest, 'apartment.penthouse.eclipse1', nil)
```

### ListInteriors

```lua
list = exports['disdev-ipl']:ListInteriors(filter)
```

`filter` é opcional: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Cada item: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Fliperama (`casinoheist.arcade.main`): a máquina da cartomante que esconde a escada para o porão, fechada (`false`) ou aberta (`true`, o valor de fábrica), igual para todos os jogadores e mantida como uma mudança do console (`opts.persist = false`: até o próximo reinício). Atalho de `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })`. Ligue-o às suas próprias regras (dono do fliperama, emprego, item...): o DisDev IPL nunca decide quem pode abri-lo.

```lua
-- seu recurso, lado do servidor: o dono abre a passagem secreta
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

A entrada completa do catálogo e seu estado: os campos de `ListInteriors` mais `coords` (vector3), `entry` (vector4 ou nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` e `choices` (escolhas efetivas).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Motivos

| Motivo | Significado |
|---|---|
| `unknown_interior` | O id não está no catálogo. |
| `invalid_choice` | Um valor não é permitido; `detail` é a mensagem com os valores possíveis. Nada foi aplicado. |
| `needs_build` | O interior precisa de uma build do jogo mais recente; `detail` é essa build. |
| `enhanced_only` | O interior existe somente no GTA V Enhanced. |
| `disabled` | O interior está em `Config.Disabled`. |
| `not_switchable` | O lugar sempre faz parte do mapa, nada mudaria; `detail` é o id do lugar com o qual ele vem, se houver (uma sala da ilha de Cayo Perico). |
| `invalid_player` | `SetPlayerView` recebeu um jogador que não está conectado. |
| `too_many_views` | Visões demais para este jogador. |
| `not_ready` | Chamadas demais em espera enquanto o disdev-ipl inicia. |

### Evento de servidor

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## Exports de cliente

### Preview e EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Mostra escolhas somente a este jogador, por um momento (uma loja de decoração). A prévia é removida quando o jogador sai do interior, ou com `EndPreview`.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

As escolhas aplicadas para este jogador, ou `nil, 'not_active'` se o interior não estiver carregado.

### IsReady e OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady` chama `cb(interiorHandle)` uma única vez, quando o interior está carregado e configurado (imediatamente se já estiver). Use para colocar seus próprios objetos.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

O id do catálogo do interior gerenciado nessas coordenadas, ou `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl e UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Qualquer IPL do jogo, com verificação de build quando a build dele é conhecida. Local a este jogador. Os nomes dos IPLs estão listados no [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/).

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors e GetInterior

Igual ao do servidor, com a disponibilidade verificada no jogo deste jogador, mais `conflict` (um MLO personalizado foi encontrado neste lugar) e, em `GetInterior`, `ready`.

### Evento de cliente

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
