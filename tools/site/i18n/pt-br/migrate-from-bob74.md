# Migrar do bob74_ipl

O [bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, de Bob74) oferece um objeto de cliente por lugar. O disdev-ipl oferece um id por interior e a mesma API para todos, decidida pelo servidor.

## Passos

1. No `server.cfg`, remova ou comente `ensure bob74_ipl` e adicione `ensure disdev-ipl`. Não execute os dois: eles brigam pelos mesmos interiores (o disdev-ipl mostra um aviso se o bob74_ipl estiver iniciado).
2. Se você tinha editado arquivos do bob74_ipl para mudar estilos, defina os mesmos estilos em `Config.Interiors` ou com o [comando de console](console-command.md).
3. Se você tinha comentado lugares para manter um MLO personalizado, adicione os ids deles a `Config.Disabled` (veja [Configuração](configuration.md)).
4. Nos seus scripts, substitua os objetos do bob74_ipl pelos exports do disdev-ipl (tabela abaixo).

## Antes e depois

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Os nomes de estilos, opções e variantes estão na página de cada interior; muitos mantêm os nomes usados pelo bob74_ipl (por exemplo, os nove estilos de escritório). Um script de cliente que só precisa de uma mudança local pode usar `Preview` (veja a [API para desenvolvedores](api.md)).

## Objetos e ids

A partir da versão 2.7.1 do bob74_ipl. Um objeto do bob74_ipl pode cobrir vários interiores do disdev-ipl (por exemplo, os três níveis e a oficina de uma garagem de CEO).

@@BOB74_TABLE@@

@@WHY@@
