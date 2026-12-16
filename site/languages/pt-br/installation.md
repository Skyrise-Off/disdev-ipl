---
title: "Instalação"
nav_order: 2
permalink: "/pt-br/installation.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Instalação

{: .warning }
Ainda não testado no jogo. Estes passos descrevem a versão 1.0.0, que ainda não foi lançada.

## Requisitos

- Um servidor FiveM (FXServer). Não é necessário nenhum framework, banco de dados ou outro recurso.
- Os interiores disponíveis dependem da build do jogo do seu servidor, definida por `sv_enforceGameBuild` no `server.cfg`. A página de cada interior informa a build mínima; a build 3889 dá o catálogo completo. Veja os [comandos de servidor do FiveM](https://docs.fivem.net/docs/server-manual/server-commands/).

## Passos

1. Baixe a versão mais recente no [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases).
2. Copie a pasta `disdev-ipl` (a que contém o `fxmanifest.lua`) para a sua pasta `resources`.
3. Pare qualquer outro carregador de IPL: remova ou comente `ensure bob74_ipl` (dois carregadores de IPL brigam pelos mesmos interiores).
4. Adicione esta linha ao `server.cfg`:

   ```cfg
   ensure disdev-ipl
   ```

5. Inicie o servidor. O console mostra uma linha de resumo, por exemplo:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Em uma build inferior, a linha informa quantos interiores precisam de uma build mais recente, por exemplo `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Não há mais nada a fazer: cada interior do mundo normal é carregado com o estilo padrão. Os números acima são exemplos; os seus dependem da sua build.

## Verificação

Digite `ipl info` no console do servidor: versão, build do jogo, número de interiores ativos, interiores ignorados com o motivo e outros recursos de IPL em execução. Veja [Comando de console](console-command.md).

## Dar o comando à sua equipe

O console do servidor sempre pode usar `ipl`. Para que um grupo de jogadores o use pelo console F8, adicione uma regra ACE ao `server.cfg`:

```cfg
add_ace group.admin command.ipl allow
```

## Atualização

Substitua a pasta `disdev-ipl` pela nova e reinicie o recurso. As escolhas feitas com o comando de console ou a API ficam guardadas no KVP do recurso e permanecem (veja `Config.Persist` em [Configuração](configuration.md)).

## Desinstalação

Digite `ipl reset all` no console do servidor para remover as escolhas guardadas e depois remova `ensure disdev-ipl`.
