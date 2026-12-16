---
title: "Sua primeira alteração"
icon: "target"
nav_order: 4
permalink: "/pt-br/first-change.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Sua primeira alteração

Exemplo: mudar o estilo da boate, no jogo ou em um arquivo.

## 1. No jogo

Digite `/ipl` no jogo, procure "Boate" e escolha um estilo. A mudança vale na hora para todos os jogadores e é mantida após uma reinicialização. A parte "Código" mostra a linha da sua escolha.

## 2. No config.lua

Abra `disdev-ipl/config.lua` e adicione esta linha:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Aplicar

Reinicie o recurso com `restart disdev-ipl` no console do servidor. Uma mudança feita no menu ou por comando prevalece sobre o `config.lua` até você apertar "Redefinir".

{: .note }
Em seguida: a página de cada lugar lista tudo o que você pode mudar, com uma linha para copiar.
