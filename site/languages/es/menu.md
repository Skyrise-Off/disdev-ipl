---
title: "Menú en el juego"
nav_order: 3
permalink: "/es/menu.html"
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Menú en el juego `/ipl`

{: .warning }
El menú y lugares de varias familias se han comprobado en el juego, no los 270.

Escribe `/ipl` en el juego para abrir el menú. Lista cada lugar del catálogo con imágenes del juego y permite cambiarlo. Lo que elijas se aplica a todos los jugadores y se conserva tras un reinicio (`Config.Persist`). El menú está en inglés y francés y sigue el idioma del juego.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>El menú en una prueba de renderizado en el navegador: las imágenes del juego solo existen en el juego, aquí son marcadores de posición.</figcaption></figure>

{: .note }
Quién puede usarlo: los jugadores con el ACE `command.ipl`, el mismo que da acceso al [comando de consola](console-command.md) en la consola F8.

## Qué puedes hacer

- **Encontrar un lugar**: elige una familia a la izquierda o escribe en el cuadro de búsqueda. El filtro «Modified» lista los lugares que difieren de su ajuste de `config.lua`.
- **Ver antes de elegir**: cada estilo, variante y opción muestra una imagen del sitio web del juego cuando el juego la tiene.
- **Cambiarlo**: activa o desactiva un lugar, elige un estilo, un tinte, una variante o una opción, o escribe el nombre que muestra un letrero. El cambio se aplica al instante a todos los jugadores.
- **Sin interruptor en algunos lugares**: el juego siempre tiene estas salas en el mapa, así que el menú solo muestra sus opciones. Cuando una sala permanece después de desactivar su lugar, o cuando otro lugar mantiene cargada una parte, el menú lo dice.
- **Deshacer**: «Undo» tras un cambio, «Reset» para un lugar, «Reset all» para todos los lugares.
- **Editar en el sitio**: si estás dentro de un lugar, «Edit on the spot» abre un pequeño panel al lado de la pantalla. Sigues caminando; la tecla F3 (se cambia en los ajustes de teclas de FiveM) alterna entre el ratón y el juego.
- **Copiar el código**: la parte «Code» escribe tus elecciones como líneas para `config.lua`, como script de servidor o como natives para un script de cliente, listas para pegar.
- **Ir allí**: te teletransporta al lugar, solo para administradores que pueden usar la [herramienta de depuración](debug-tool.md).
