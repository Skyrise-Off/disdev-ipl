---
title: "Menu no jogo"
nav_order: 3
permalink: "/pt-br/menu.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menu no jogo `/ipl`

{: .warning }
O menu e lugares de várias famílias foram verificados no jogo, não todos os 270.

Digite `/ipl` no jogo para abrir o menu. Ele lista cada lugar do catálogo com imagens do jogo e permite alterá-lo. O que você escolher vale para todos os jogadores e é mantido após uma reinicialização (`Config.Persist`). O menu existe em inglês e francês e segue o idioma do jogo.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>O menu em uma renderização de teste no navegador: as imagens do jogo só existem no jogo, aqui são substitutas.</figcaption></figure>

{: .note }
Quem pode usar: jogadores com o ACE `command.ipl`, o mesmo que libera o [comando de console](console-command.md) no console F8.

## O que você pode fazer

- **Encontrar um lugar**: escolha uma família à esquerda ou digite na caixa de busca. O filtro “Modified” lista os lugares que diferem da configuração do `config.lua`.
- **Ver antes de escolher**: cada estilo, variante e opção mostra uma imagem do site do jogo quando o jogo tem uma.
- **Alterar**: ligue ou desligue um lugar, escolha um estilo, uma tonalidade, uma variante ou uma opção, ou digite o nome mostrado em uma placa. A mudança vale na hora para todos os jogadores.
- **Sem interruptor em alguns lugares**: o jogo sempre tem essas salas no mapa, então o menu mostra só as opções delas. Quando uma sala permanece depois que o lugar é desativado, ou quando outro lugar mantém uma parte carregada, o menu avisa.
- **Desfazer**: “Undo” depois de uma mudança, “Reset” para um lugar, “Reset all” para todos os lugares.
- **Editar no local**: dentro de um lugar, “Edit on the spot” abre um pequeno painel na lateral da tela. Você continua andando; a tecla F3 (alterável nas teclas do FiveM) alterna entre o mouse e o jogo.
- **Copiar o código**: a parte “Code” escreve suas escolhas como linhas para o `config.lua`, como script de servidor ou como natives para um script de cliente, prontas para colar.
- **Ir até lá**: teleporta você ao lugar, só para admins que podem usar a [ferramenta de depuração](debug-tool.md).
