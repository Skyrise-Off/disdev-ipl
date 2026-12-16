---
title: "Inicio"
nav_order: 1
permalink: "/es/"
cards_kinds:
  - title: "Juego base e historia"
    url: "/es/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Correcciones del mapa, tiendas, hospitales, las casas del modo historia y North Yankton."
    badge: "62 interiores"
  - title: "Viviendas"
    url: "/es/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Apartamentos, pisos High Life, áticos, casas sobre pilotes y refugios."
    badge: "31 interiores"
  - title: "Yates"
    url: "/es/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "Cada yate privado de GTA Online, con sus estilos y sus equipamientos."
    badge: "42 interiores"
  - title: "Oficinas y agencias"
    url: "/es/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "Oficinas de CEO, agencias, almacenes y los lugares de la actualización Money Fronts."
    badge: "26 interiores"
  - title: "Negocios criminales"
    url: "/es/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Sedes de moteros, garajes, búnkeres, hangares, talleres y laboratorios."
    badge: "51 interiores"
  - title: "Atracos y bases"
    url: "/es/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Salas de planificación de atracos, la instalación Doomsday, la cámara del Casino, Cayo Perico y el Kortz Center."
    badge: "48 interiores"
  - title: "Clubes, arena y casino"
    url: "/es/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Discotecas, la arena de Arena War y el Diamond Casino."
    badge: "10 interiores"
cards:
  - title: "Instalación"
    url: "/es/installation.html"
    placeholder: "basics"
    text: "Dos minutos: una carpeta, una línea en server.cfg."
  - title: "Menú en el juego"
    url: "/es/menu.html"
    placeholder: "tool"
    text: "El menú /ipl: cambia cualquier lugar en el juego, con imágenes."
  - title: "API para desarrolladores"
    url: "/es/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Exports de servidor y de cliente, con un ejemplo en Lua para cada uno."
  - title: "Herramienta de depuración"
    url: "/es/debug-tool.html"
    placeholder: "tutorial"
    text: "Comprobar lugares en el juego: volcado, punto de entrada, teletransporte."
  - title: "Interiores"
    url: "/es/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Cada interior con su id, coordenadas, estilos y entity sets."
    badge: "270"
  - title: "Migrar desde bob74_ipl"
    url: "/es/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Qué id de disdev-ipl sustituye a cada objeto de bob74_ipl."
  - title: "Configuración"
    url: "/es/configuration.html"
    placeholder: "resource"
    text: "Opcional: grupos de lugares, estilos y lugares que no se tocan."
  - title: "Comando de consola"
    url: "/es/console-command.html"
    placeholder: "library"
    text: "Cambia cualquier lugar desde la consola del servidor."
lang: "es"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Todos los interiores y estados del mapa de GTA V y GTA Online en un solo recurso gratuito de FiveM. Añádelo y se carga cada interior del mundo normal con un estilo por defecto limpio. Una API de servidor cambia el estilo de cualquier interior y todos los jugadores ven lo mismo.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/es/installation.html' | relative_url }}">Instalación</a><a class="btn btn-outline" href="{{ '/es/interiors/' | relative_url }}">Interiores</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interiores</li><li><b>31</b>familias</li><li><b>14</b>idiomas</li><li><b>MIT</b>licencia</li></ul>
</div>

{: .warning }
Aún no probado en el juego. La versión 1.0.0 no se ha publicado: el catálogo y el código pasan las pruebas offline, y la comprobación en el juego se hará antes de la primera versión.

- **270 interiores** en 31 familias, desde el juego base hasta The Kortz Center Heist (build 3889 del juego).
- **Independiente**: funciona con ESX, QBCore, Qbox, cualquier otro framework o ninguno. Sin base de datos, sin dependencias.
- **Sincronizado por el servidor**: los jugadores que entran más tarde ven los mismos estilos; vistas por jugador para scripts de viviendas.
- **Gratuito y de código abierto** bajo la licencia MIT, utilizable en scripts de pago.

## Explorar por tipo de lugar

Siete tipos de lugares, del juego base a la última actualización de GTA Online. Abre uno para ver sus familias y después cada lugar con su id, sus estilos y el código para copiar.

{% include cards.html items=page.cards_kinds %}

## Documentación

{% include cards.html items=page.cards %}

## Instalar en 2 minutos

Pon la carpeta `disdev-ipl` en tu carpeta `resources` y, en `server.cfg` (después de quitar `ensure bob74_ipl` o cualquier otro cargador de IPL):

```cfg
ensure disdev-ipl
```

Detalles: [Instalación](installation.md).

## Por qué DisDev IPL en lugar de bob74_ipl

[bob74_ipl](https://github.com/Bob74/bob74_ipl), de Bob74, es el cargador de IPL histórico de FiveM y la referencia que estudiamos lugar por lugar. DisDev IPL conserva lo que hace y añade lo siguiente. Cifras contadas en nuestro catálogo y en bob74_ipl 2.7.1 (2026-12-15).

|  | bob74_ipl | DisDev IPL | Cómo lo contamos |
|---|---:|---:|---|
| **Lugares** | 172 | **270** (+98) | Entradas de nuestro catálogo; para bob74_ipl, las que citan un archivo de bob74_ipl en sus fuentes (pull requests abiertas no contadas). |
| **Entity sets** | 870 | **1292** (+422) | Nombres distintos de entity sets de nuestro catálogo; para bob74_ipl, los que también aparecen en sus archivos Lua. |
| **Nombres de IPL** | 369 | **629** (+260) | Nombres distintos de IPL de nuestro catálogo; para bob74_ipl, los que también aparecen en sus archivos Lua. |
| **Yates** | 2 | **44** (+42) | Lugares con «yacht» en su id; para bob74_ipl, los que carga. |
| **Estados del mundo de la historia** | 0 | **12** (+12) | Lugares <code>world.state.*</code> (estados del mapa fijados por las misiones de la historia); para bob74_ipl, los que carga. |

### Lo que añade DisDev IPL

- **Menú en el juego `/ipl`**: cada lugar con imágenes del juego (galería), un panel en el sitio para cambiarlo y el código para copiar en tu propio script.
- **Ajustes guardados por el servidor**: lo que eliges en el menú, la consola o la API se conserva tras un reinicio, sin editar ningún archivo.
- **Más lugares**: yates privados, Terrorbyte, Avenger, submarino, silo e IAA de Doomsday, el recinto de Cayo Perico, arena y taller de Arena War, las zonas traseras del golpe al Diamond Casino, máquinas del arcade, estados del mundo de la historia.
- **Fuentes del juego para cada lugar**: cada entrada indica de dónde vienen sus datos (archivos y scripts del juego), y controles automáticos (formato del catálogo, lugares, pruebas sin conexión) se ejecutan en cada cambio.
- **Opciones solo en el estilo correcto**: una opción que el juego solo tiene en algunos estilos solo se ofrece en esos estilos.
- **Teletransporte sobre un suelo**: el punto de entrada medido, si no un suelo encontrado bajo el lugar.
- **Exports documentados**: 9 exports de servidor y 10 de cliente, una sola forma para todos los lugares, cada uno con su firma y un ejemplo en la página [API para desarrolladores](api.md).
- **Herramientas de depuración**: `/ipldebug` con `dump` (estado de cada lugar a tu alrededor), `entry` (medir un punto de entrada), `find` (objeto del mapa más cercano de un modelo) y `pictures`.
- **Sitio de documentación en 14 idiomas**; menú del juego en inglés y francés.

### Migrar desde bob74_ipl en 2 minutos

En `server.cfg`, quita `ensure bob74_ipl` y añade `ensure disdev-ipl`: cada lugar del mundo normal se carga con su estilo por defecto, no hay nada más que hacer. Los objetos de bob74_ipl (`exports.bob74_ipl:GetXxxObject()`) no tienen copia con el mismo nombre: cada uno corresponde a un id del catálogo, y `SetStyle(id, choices)` sustituye sus llamadas de estilo. La [página de migración](migrate-from-bob74.md) da el id de cada objeto.

## Enlaces

- Código fuente y versiones: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Ayuda y novedades: [Discord](https://discord.gg/DrSNm7w7tP) (abre un ticket)
- Apoya los recursos gratuitos: [Patreon](https://www.patreon.com/disdevoff)
- Más datos de GTA V para desarrolladores: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Aviso

DisDev IPL no está afiliado, aprobado, patrocinado ni respaldado por Rockstar Games ni por Take-Two Interactive. No incluye ningún archivo del juego: cada IPL, interior y entity set se carga por su nombre desde el propio juego del jugador. Las imágenes nunca se almacenan en este sitio; los enlaces apuntan a la GTA Wiki.

<p class="dd-note-small">Las ilustraciones del banner y de las tarjetas se generaron con IA (ChatGPT): no son material gráfico de Rockstar. Las imágenes se enlazan desde el GTA Wiki (sus textos están bajo CC BY-SA 3.0) y nunca se guardan en este sitio. Pertenecen a Rockstar Games.</p>
