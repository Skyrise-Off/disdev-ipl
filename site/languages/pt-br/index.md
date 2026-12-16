---
title: "Início"
nav_order: 1
permalink: "/pt-br/"
cards_kinds:
  - title: "Jogo base e história"
    url: "/pt-br/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Correções do mapa, lojas, hospitais, as casas do modo história e North Yankton."
    badge: "62 interiores"
  - title: "Moradias"
    url: "/pt-br/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Apartamentos, flats High Life, coberturas, casas sobre palafitas e esconderijos."
    badge: "31 interiores"
  - title: "Iates"
    url: "/pt-br/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Cada iate privado do GTA Online, com seus estilos e acabamentos."
    badge: "42 interiores"
  - title: "Escritórios e agências"
    url: "/pt-br/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "Escritórios de CEO, agências, armazéns e os lugares da atualização Money Fronts."
    badge: "26 interiores"
  - title: "Negócios criminosos"
    url: "/pt-br/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Sedes de motoqueiros, garagens, bunkers, hangares, oficinas e laboratórios."
    badge: "51 interiores"
  - title: "Assaltos e bases"
    url: "/pt-br/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Salas de planejamento dos assaltos, a instalação Doomsday, o cofre do Casino, Cayo Perico e o Kortz Center."
    badge: "48 interiores"
  - title: "Clubes, arena e cassino"
    url: "/pt-br/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Casas noturnas, a arena do Arena War e o Diamond Casino."
    badge: "10 interiores"
cards:
  - title: "Instalação"
    url: "/pt-br/installation.html"
    placeholder: "basics"
    text: "Dois minutos: uma pasta, uma linha no server.cfg."
  - title: "Menu no jogo"
    url: "/pt-br/menu.html"
    placeholder: "tool"
    text: "O menu /ipl: altere qualquer lugar no jogo, com imagens."
  - title: "API para desenvolvedores"
    url: "/pt-br/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Exports de servidor e de cliente, com um exemplo em Lua para cada um."
  - title: "Ferramenta de debug"
    url: "/pt-br/debug-tool.html"
    placeholder: "tutorial"
    text: "Verificar lugares no jogo: dump, ponto de entrada, teletransporte."
  - title: "Interiores"
    url: "/pt-br/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Cada interior com seu id, coordenadas, estilos e entity sets."
    badge: "270"
  - title: "Migrar do bob74_ipl"
    url: "/pt-br/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Qual id do disdev-ipl substitui cada objeto do bob74_ipl."
  - title: "Configuração"
    url: "/pt-br/configuration.html"
    placeholder: "resource"
    text: "Opcional: grupos de lugares, estilos e lugares que ficam intocados."
  - title: "Comando de console"
    url: "/pt-br/console-command.html"
    placeholder: "library"
    text: "Altere qualquer lugar pelo console do servidor."
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Todos os interiores e estados do mapa do GTA V e do GTA Online em um único recurso gratuito do FiveM. Adicione-o e cada interior do mundo normal é carregado com um estilo padrão limpo. Uma API de servidor muda o estilo de qualquer interior e todos os jogadores veem a mesma coisa.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/pt-br/installation.html' | relative_url }}">Instalação</a><a class="btn btn-outline" href="{{ '/pt-br/interiors/' | relative_url }}">Interiores</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interiores</li><li><b>31</b>famílias</li><li><b>14</b>idiomas</li><li><b>MIT</b>licença</li></ul>
</div>

{: .warning }
Ainda não testado no jogo. A versão 1.0.0 não foi lançada: o catálogo e o código passam nos testes offline, e a verificação no jogo vem antes da primeira versão.

- **270 interiores** em 31 famílias, do jogo base até The Kortz Center Heist (build 3889 do jogo).
- **Independente**: funciona com ESX, QBCore, Qbox, qualquer outro framework ou nenhum. Sem banco de dados, sem dependências.
- **Sincronizado pelo servidor**: os jogadores que entram depois veem os mesmos estilos; visões por jogador para scripts de moradia.
- **Gratuito e de código aberto** sob a licença MIT, utilizável em scripts pagos.

## Explorar por tipo de lugar

Sete tipos de lugares, do jogo base à última atualização do GTA Online. Abra um para ver suas famílias e depois cada lugar com seu id, seus estilos e o código para copiar.

{% include cards.html items=page.cards_kinds %}

## Documentação

{% include cards.html items=page.cards %}

## Instalar em 2 minutos

Coloque a pasta `disdev-ipl` na sua pasta `resources` e, no `server.cfg` (depois de remover `ensure bob74_ipl` ou qualquer outro carregador de IPL):

```cfg
ensure disdev-ipl
```

Detalhes: [Instalação](installation.md).

## Por que DisDev IPL em vez de bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), de Bob74, é o carregador de IPL histórico do FiveM e a referência que estudamos lugar por lugar. O DisDev IPL mantém o que ele faz e acrescenta o seguinte. Números contados no nosso catálogo e no bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Como contamos |
|---|---:|---:|---|
| **Lugares** | 172 | **270** (+98) | Entradas do nosso catálogo; para o bob74_ipl, as que citam um arquivo do bob74_ipl nas fontes (pull requests abertos não contados). |
| **Entity sets** | 870 | **1292** (+422) | Nomes distintos de entity sets do nosso catálogo; para o bob74_ipl, os que também aparecem nos arquivos Lua dele. |
| **Nomes de IPL** | 369 | **629** (+260) | Nomes distintos de IPL do nosso catálogo; para o bob74_ipl, os que também aparecem nos arquivos Lua dele. |
| **Iates** | 2 | **44** (+42) | Lugares com "yacht" no id; para o bob74_ipl, os que ele carrega. |
| **Estados do mundo da história** | 0 | **12** (+12) | Lugares <code>world.state.*</code> (estados do mapa definidos pelas missões da história); para o bob74_ipl, os que ele carrega. |

### O que o DisDev IPL acrescenta

- **Menu no jogo `/ipl`**: cada lugar com imagens do jogo (galeria), um painel no local para alterá-lo e o código para copiar no seu próprio script.
- **Ajustes salvos pelo servidor**: o que você escolhe no menu, no console ou na API continua após um reinício, sem editar nenhum arquivo.
- **Mais lugares**: iates privados, Terrorbyte, Avenger, submarino, silo e IAA do Doomsday, o complexo de Cayo Perico, arena e oficina da Arena War, as áreas dos fundos do golpe do Diamond Casino, máquinas do fliperama, estados do mundo da história.
- **Fontes do jogo para cada lugar**: cada entrada diz de onde vêm seus dados (arquivos e scripts do jogo), e verificações automáticas (formato do catálogo, lugares, testes offline) rodam a cada mudança.
- **Opções só no estilo certo**: uma opção que o jogo só tem em alguns estilos só é oferecida nesses estilos.
- **Teleporte sobre um piso**: o ponto de entrada medido, senão um piso encontrado sob o lugar.
- **Exports documentados**: 9 exports de servidor e 10 de cliente, uma só forma para todos os lugares, cada um com assinatura e exemplo na página [API para desenvolvedores](api.md).
- **Ferramentas de debug**: `/ipldebug` com `dump` (estado de cada lugar ao seu redor), `entry` (medir um ponto de entrada), `find` (objeto do mapa mais próximo de um modelo) e `pictures`.
- **Site de documentação em 14 idiomas**; menu no jogo em inglês e francês.

### Migrar do bob74_ipl em 2 minutos

No `server.cfg`, remova `ensure bob74_ipl` e adicione `ensure disdev-ipl`: cada lugar do mundo normal é carregado com seu estilo padrão, nada mais a fazer. Os objetos do bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) não têm cópia com o mesmo nome: cada um corresponde a um id do catálogo, e `SetStyle(id, choices)` substitui suas chamadas de estilo. A [página de migração](migrate-from-bob74.md) dá o id de cada objeto.

## Links

- Código-fonte e versões: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Ajuda e novidades: [Discord](https://discord.gg/DrSNm7w7tP) (abra um ticket)
- Apoie os recursos gratuitos: [Patreon](https://www.patreon.com/disdevoff)
- Mais dados do GTA V para desenvolvedores: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Aviso

O DisDev IPL não é afiliado, aprovado, patrocinado nem endossado pela Rockstar Games ou pela Take-Two Interactive. Ele não inclui nenhum arquivo do jogo: cada IPL, interior e entity set é carregado pelo nome a partir do próprio jogo do jogador. As imagens nunca são armazenadas neste site; os links apontam para a GTA Wiki.

<p class="dd-note-small">As ilustrações do banner e dos cartões foram geradas com IA (ChatGPT): não são arte da Rockstar. As imagens são vinculadas da GTA Wiki (seus textos estão sob CC BY-SA 3.0) e nunca são armazenadas neste site. Pertencem à Rockstar Games.</p>
