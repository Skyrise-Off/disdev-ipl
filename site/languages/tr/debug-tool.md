---
title: "Hata ayıklama aracı"
icon: "target"
nav_order: 7
permalink: "/tr/debug-tool.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Hata ayıklama aracı

Interior'ları kontrol etmek için oyun içi küçük bir araç: hangi interior'ın içindesin, hangi entity set'ler etkin ve katalogdaki bir interior'dan diğerine ışınlanma. Varsayılan olarak kapalıdır ve kapalıyken hiçbir maliyeti yoktur: komut yalnızca kapalı olduğunu söyler ve hiçbir thread çalışmaz.

## Aç

`server.cfg` içinde veya sunucu konsolunda (`setr` değeri oyunculara gönderir):

```cfg
setr disdev_ipl_debug true
add_ace group.admin command.ipldebug allow
```

Tekrar kapatmak için `setr disdev_ipl_debug false`. Canlı bir sunucuda kapalı tut: her oyuncu ışınlanmayı kullanabilir.

## Komutlar

| Komut | Ne yapar |
|---|---|
| `/ipldebug` | Paneli gösterir veya gizler. |
| `/ipldebug next` | Build'inde kullanılabilen katalogdaki sonraki interior'a ışınlar. |
| `/ipldebug prev` | Bir öncekine ışınlar. |
| `/ipldebug tp <id>` | Bir interior'a ışınlar, örneğin `/ipldebug tp executive.office.arcadius`. |
| `/ipldebug entry` | Giriş noktasını kaydetmek için bulunduğun mekânın `entry` satırını konumun ve yönünle yazdırır. |
| `/ipldebug find <model> [radius]` | F8 konsoluna o modelin en yakın harita nesnesinin `hideModel:` ve `object:` etiketlerini yazdırır (varsayılan yarıçap 30 m, en fazla 200 m). Yalnızca nesneler (kapılar, prop'lar), sabit binalar değil. |
| `/ipldebug dump` | Çevrendeki her mekânın oyunun gördüğü durumunu sunucu konsoluna gönderir: iç mekânlar, entity set'ler, IPL'ler, timecycle'lar, nesneler. |
| `/ipldebug pictures [family]` | Menünün her görselini kontrol eder, sonra bir görüntüleyici açar. Tekrar yazılırsa kapatır. |

Işınlanma mekânın ölçülmüş giriş noktasına gider; yoksa altında zemin olduğunda oyun dosyalarından alınmış aday noktaya; o da yoksa koordinatlarında bulunan bir zemine.

## Panel

- oyun build'i ve platform (Legacy veya Enhanced);
- `outside` ve konumun, ya da interior handle'ı ve ad hash'i;
- katalog id'si ve adı, ya da `not in the catalogue`;
- beklenen archetype; burada bulunan interior oyunun kendisi değilse `DIFFERENT (custom MLO?)`;
- bu interior'ın şu anda etkin olan entity set'leri;
- geçerli stil ve renk tonu, ve interior'ın hazır olup olmadığı.

## Sorun bildir

Zeminde bir delik, boş veya karanlık bir interior ya da yanlış bir varsayılan stil mi buldun? [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) üzerinde id'yi, oyun build'ini ve panelin gösterdiğini yazarak bir issue aç.
