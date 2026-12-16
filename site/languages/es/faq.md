---
title: "Preguntas frecuentes"
icon: "book"
nav_order: 11
permalink: "/es/faq.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Preguntas frecuentes

## ¿Funciona con ESX, QBCore o Qbox?

Sí. disdev-ipl no llama a ningún framework ni inventario. Funciona igual con cualquier framework, o con ninguno.

## ¿Se ha probado en el juego?

En parte. El menú y lugares de varias familias se han comprobado en el juego, no todos los lugares. El catálogo y el código también pasan las pruebas offline. Cuando un interior se ha comprobado individualmente, su página muestra la build.

## ¿Puedo mantener bob74_ipl?

No, usa un solo cargador de IPL: dos cargadores se pelean por los mismos interiores. disdev-ipl muestra un aviso cuando bob74_ipl (u otro recurso de IPL conocido) está iniciado. Consulta [Migrar desde bob74_ipl](migrate-from-bob74.md).

## Mi servidor tiene un MLO personalizado en el mismo lugar que un interior

Cuando el catálogo conoce el arquetipo del interior, cada cliente lo compara con el interior encontrado en ese lugar y deja intacto uno distinto. Muchas entradas aún no tienen su arquetipo registrado (su página lo indica): para esas, añade el id a `Config.Disabled`. Consulta [Configuración](configuration.md).

## Falta un interior en mi servidor

Escribe `ipl info` en la consola del servidor: los interiores omitidos aparecen con el motivo. El más habitual es la build del juego: sube `sv_enforceGameBuild` hasta la build mínima que indica la página del interior.

## ¿Incluye archivos del juego?

No. Cada IPL, interior y entity set se carga por su nombre desde el propio juego del jugador. Los nombres de IPL y de entity sets son datos del juego.

## ¿Qué coste tiene en el cliente?

El recurso está diseñado para 0.00 ms en reposo: los entity sets, tintes y carteles se aplican solo cuando un jugador se acerca a un interior. Aún no se ha medido en el juego.

## ¿Puede un jugador cambiar lo que ven los demás?

No. Solo el servidor escribe el estado compartido (funciona con `sv_stateBagStrictMode true`), y los clientes no tienen ningún evento de red. Un jugador siempre puede cambiar lo que muestra su propio juego, y eso no afecta a nadie más.

## ¿Cómo cargo Cayo Perico o North Yankton?

Define `Config.Groups.cayoperico = true` o `Config.Groups.northyankton = true` en `config.lua`. Ambos están desactivados por defecto porque cambian el mapa mucho más allá de un solo interior.

## ¿Cómo deshago todos los cambios hechos con la consola?

Escribe `ipl reset all` en la consola del servidor.

## ¿Funciona en GTA V Enhanced?

El recurso detecta Enhanced y omite en Legacy el contenido exclusivo de Enhanced. Enhanced funciona solo con la última build, así que allí está disponible el catálogo completo. Aún no se ha probado en Enhanced.

## ¿Puedo usarlo en un script de pago?

Sí. La licencia MIT lo permite; conserva el aviso de licencia. Tu script puede comprobar `GetResourceState('disdev-ipl') == 'started'` antes de llamar a los exports.

## ¿Dónde consigo ayuda?

En el [Discord de DisDev](https://discord.gg/DrSNm7w7tP) (abre un ticket), o con un issue en [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues).
