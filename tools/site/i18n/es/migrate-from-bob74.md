# Migrar desde bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, de Bob74) ofrece un objeto de cliente por lugar. disdev-ipl ofrece un id por interior y la misma API para todos, decidida por el servidor.

## Pasos

1. En `server.cfg`, elimina o comenta `ensure bob74_ipl` y añade `ensure disdev-ipl`. No ejecutes los dos: se pelean por los mismos interiores (disdev-ipl muestra un aviso si bob74_ipl está iniciado).
2. Si habías editado archivos de bob74_ipl para cambiar estilos, define los mismos estilos en `Config.Interiors` o con el [comando de consola](console-command.md).
3. Si habías comentado lugares para conservar un MLO personalizado, añade sus ids a `Config.Disabled` (consulta [Configuración](configuration.md)).
4. En tus scripts, sustituye los objetos de bob74_ipl por los exports de disdev-ipl (tabla de abajo).

## Antes y después

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Los nombres de estilos, opciones y variantes están en la página de cada interior; muchos conservan los nombres de bob74_ipl (por ejemplo, los nueve estilos de oficina). Un script de cliente que solo necesite un cambio local puede usar `Preview` (consulta la [API para desarrolladores](api.md)).

## Objetos e ids

Desde la versión 2.7.1 de bob74_ipl. Un objeto de bob74_ipl puede cubrir varios interiores de disdev-ipl (por ejemplo, los tres niveles y el taller de un garaje de CEO).

@@BOB74_TABLE@@

@@WHY@@
