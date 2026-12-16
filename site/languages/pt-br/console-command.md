---
title: "Comando de console"
icon: "list-details"
nav_order: 7
permalink: "/pt-br/console-command.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Comando de console `ipl`

Um comando de servidor altera qualquer interior para todos os jogadores. As alterações são mantidas após uma reinicialização (`Config.Persist`). Cada comando verifica seus valores e responde em uma linha: o sucesso, ou o erro com os valores possíveis.

Quem pode usá-lo: o console do servidor sempre; os jogadores somente com o ACE `command.ipl` (eles recebem a resposta no console F8):

```cfg
add_ace group.admin command.ipl allow
```

## Comandos

| Comando | O que faz |
|---|---|
| `ipl info` | Versão, build do jogo, Legacy ou Enhanced, número de interiores ativos, interiores ignorados com o motivo, outros recursos de IPL em execução, erros do catálogo. |
| `ipl list [family]` | Cada id de interior com seu estado (`on`, `off` ou o motivo de ter sido ignorado) e seu estilo atual. |
| `ipl style <id> <style>` | Define o estilo. |
| `ipl tint <id> <n>` | Define o tint principal. |
| `ipl tint <id> <group> <n>` | Define um grupo de tint. |
| `ipl variant <id> <group> <value>` | Define uma variante; `none` para nenhum valor. |
| `ipl option <id> <option> on` | Ativa uma opção (`off` para desativá-la). |
| `ipl enable <id>` / `ipl disable <id>` | Carrega ou descarrega um interior. |
| `ipl reset <id>` | Volta um interior ao padrão (`config.lua` e depois o catálogo). |
| `ipl reset all` | Remove todas as alterações feitas pelo console ou pela API. |

Os ids, estilos, grupos e opções estão na página de cada interior do [catálogo](interiors/index.md).

## Exemplos

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Respostas

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Se você digitar só `ipl`, ou um comando com um valor faltando, a linha de uso é exibida.
