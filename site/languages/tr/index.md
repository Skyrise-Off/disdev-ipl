---
title: "Ana sayfa"
nav_order: 1
permalink: "/tr/"
cards_kinds:
  - title: "Temel oyun ve hikâye"
    url: "/tr/interiors/#base"
    image: "https://static.wikia.nocookie.net/gtawiki/images/0/0f/Vangelico_GTA_V.png/revision/latest/scale-to-width-down/480"
    text: "Harita düzeltmeleri, dükkânlar, hastaneler, hikâye evleri ve North Yankton."
    badge: "62 interior"
  - title: "Konutlar"
    url: "/tr/interiors/#homes"
    image: "https://static.wikia.nocookie.net/gtawiki/images/2/2c/ASafehouseInTheHills-GTAO-Artwork.png/revision/latest/scale-to-width-down/480"
    text: "Daireler, High Life evleri, çatı katları, kazıklı evler ve sığınaklar."
    badge: "31 interior"
  - title: "Yatlar"
    url: "/tr/interiors/#yachts"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1d/Dignity-GTAV-front.jpg/revision/latest/scale-to-width-down/480"
    text: "GTA Online’ın her özel yatı, stilleri ve donanımlarıyla."
    badge: "42 interior"
  - title: "Ofisler ve ajanslar"
    url: "/tr/interiors/#offices"
    image: "https://static.wikia.nocookie.net/gtawiki/images/7/7c/GTAOFAFF-Artwork-GTAO.jpg/revision/latest/scale-to-width-down/480"
    text: "CEO ofisleri, ajanslar, depolar ve Money Fronts güncellemesinin mekânları."
    badge: "26 interior"
  - title: "Suç işletmeleri"
    url: "/tr/interiors/#business"
    image: "https://static.wikia.nocookie.net/gtawiki/images/3/39/Gunrunning-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Motorcu kulüp evleri, garajlar, sığınaklar, hangarlar, atölyeler ve laboratuvarlar."
    badge: "51 interior"
  - title: "Soygunlar ve üsler"
    url: "/tr/interiors/#heists"
    image: "https://static.wikia.nocookie.net/gtawiki/images/5/55/TheCayoPericoHeist-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Soygun planlama odaları, Doomsday tesisi, Casino kasası, Cayo Perico ve Kortz Center."
    badge: "48 interior"
  - title: "Kulüpler, arena ve kumarhane"
    url: "/tr/interiors/#venues"
    image: "https://static.wikia.nocookie.net/gtawiki/images/1/1c/AfterHours-GTAO-Artwork.jpg/revision/latest/scale-to-width-down/480"
    text: "Gece kulüpleri, Arena War arenası ve Diamond Casino."
    badge: "10 interior"
cards:
  - title: "Kurulum"
    url: "/tr/installation.html"
    placeholder: "basics"
    text: "İki dakika: bir klasör, server.cfg içinde bir satır."
  - title: "Oyun içi menü"
    url: "/tr/menu.html"
    placeholder: "tool"
    text: "/ipl menüsü: oyunda her mekânı görsellerle değiştir."
  - title: "Geliştirici API'si"
    url: "/tr/api.html"
    image: "/assets/images/cards/natives.webp"
    text: "Sunucu ve istemci export'ları, her biri için bir Lua örneğiyle."
  - title: "Hata ayıklama aracı"
    url: "/tr/debug-tool.html"
    placeholder: "tutorial"
    text: "Mekânları oyunda denetle: döküm, giriş noktası, ışınlanma."
  - title: "Interior'lar"
    url: "/tr/interiors/"
    image: "/assets/images/cards/places.webp"
    text: "Her interior; id'si, koordinatları, stilleri ve entity set'leriyle."
    badge: "270"
  - title: "bob74_ipl'den geçiş"
    url: "/tr/migrate-from-bob74.html"
    placeholder: "compare"
    text: "Her bob74_ipl nesnesinin yerini hangi disdev-ipl id'si alır."
  - title: "Yapılandırma"
    url: "/tr/configuration.html"
    placeholder: "resource"
    text: "İsteğe bağlı: mekân grupları, stiller ve dokunulmayacak mekânlar."
  - title: "Konsol komutu"
    url: "/tr/console-command.html"
    placeholder: "library"
    text: "Her mekânı sunucu konsolundan değiştir."
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

<div class="dd-hero">
<img class="dd-hero-bg" src="{{ '/assets/images/cards/places.webp' | relative_url }}" alt="" width="960" height="540" fetchpriority="high" decoding="async">
<div class="dd-hero-brand"><img src="{{ '/assets/images/brand/logo-128.png' | relative_url }}" alt="" width="56" height="56"><h1>DisDev IPL</h1></div>
<p>Tüm GTA V ve GTA Online interior'ları ve harita durumları tek bir ücretsiz FiveM kaynağında. Ekle, normal dünyadaki her interior temiz bir varsayılan stille yüklensin. Tek bir sunucu API'si herhangi bir interior'ın stilini değiştirir ve her oyuncu aynı şeyi görür.</p>
<div class="dd-hero-actions"><a class="btn btn-primary" href="{{ '/tr/installation.html' | relative_url }}">Kurulum</a><a class="btn btn-outline" href="{{ '/tr/interiors/' | relative_url }}">Interior'lar</a><a class="btn btn-outline" href="https://github.com/Skyrise-Off/disdev-ipl">GitHub</a></div>
<ul class="dd-hero-stats"><li><b>270</b>interior</li><li><b>31</b>aile</li><li><b>14</b>dil</li><li><b>MIT</b>lisans</li></ul>
</div>

{: .warning }
Henüz oyunda test edilmedi. 1.0.0 sürümü yayınlanmadı: katalog ve kod çevrimdışı testlerden geçiyor, oyun içi kontrol ilk sürümden önce yapılacak.

- **270 interior**, 31 ailede; temel oyundan The Kortz Center Heist'e kadar (oyun build'i 3889).
- **Bağımsız**: ESX, QBCore, Qbox, başka herhangi bir framework ile ya da framework olmadan çalışır. Veritabanı yok, bağımlılık yok.
- **Sunucu tarafından senkronize edilir**: sonradan katılan oyuncular aynı stilleri görür; ev script'leri için oyuncuya özel görünümler.
- **Ücretsiz ve açık kaynak**, MIT Lisansı altında, ücretli script'lerde kullanılabilir.

## Mekân türüne göre gözat

Temel oyundan GTA Online’ın son güncellemesine kadar yedi tür mekân. Birini aç, ailelerini gör; ardından her mekânı kimliği, stilleri ve kopyalanacak koduyla inceleyin.

{% include cards.html items=page.cards_kinds %}

## Dokümantasyon

{% include cards.html items=page.cards %}

## 2 dakikada kurulum

`disdev-ipl` klasörünü `resources` klasörüne koy, sonra `server.cfg` içine ekle (`ensure bob74_ipl` veya başka bir IPL yükleyiciyi kaldırdıktan sonra):

```cfg
ensure disdev-ipl
```

Ayrıntılar: [Kurulum](installation.md).

## Neden bob74_ipl yerine DisDev IPL

Bob74'ün [bob74_ipl](https://github.com/Bob74/bob74_ipl) projesi FiveM'in tarihî IPL yükleyicisi ve mekân mekân incelediğimiz referanstır. DisDev IPL onun yaptıklarını korur ve aşağıdakileri ekler. Sayılar kataloğumuzda ve bob74_ipl 2.7.1 sürümünde sayıldı (2026-12-15).

|  | bob74_ipl | DisDev IPL | Nasıl saydık |
|---|---:|---:|---|
| **Mekânlar** | 172 | **270** (+98) | Kataloğumuzdaki girişler; bob74_ipl için kaynakları bir bob74_ipl dosyasını gösterenler (açık pull request'ler sayılmadı). |
| **Entity set'ler** | 870 | **1292** (+422) | Kataloğumuzdaki farklı entity set adları; bob74_ipl için Lua dosyalarında da yazılı olanlar. |
| **IPL adları** | 369 | **629** (+260) | Kataloğumuzdaki farklı IPL adları; bob74_ipl için Lua dosyalarında da yazılı olanlar. |
| **Yatlar** | 2 | **44** (+42) | Kimliğinde "yacht" geçen mekânlar; bob74_ipl için onun yükledikleri. |
| **Hikâye dünya durumları** | 0 | **12** (+12) | <code>world.state.*</code> mekânları (hikâye görevlerinin belirlediği harita durumları); bob74_ipl için onun yükledikleri. |

### DisDev IPL neler ekler

- **Oyun içi menü `/ipl`**: oyundan görsellerle (galeri) her mekân, yerinde değiştirmek için bir panel ve kendi script'ine kopyalayacağın kod.
- **Sunucunun kaydettiği ayarlar**: menüde, konsolda veya API'de seçtiklerin yeniden başlatmadan sonra da kalır, hiçbir dosyayı düzenlemeden.
- **Daha fazla mekân**: özel yatlar, Terrorbyte, Avenger, Doomsday denizaltısı, silosu ve IAA'sı, Cayo Perico malikânesi, Arena War arenası ve atölyesi, Diamond Casino soygununun arka alanları, atari makineleri, hikâye dünya durumları.
- **Her mekân için oyun kaynakları**: her giriş verilerinin nereden geldiğini (oyun dosyaları ve script'leri) belirtir, otomatik kontroller (katalog biçimi, mekânlar, çevrimdışı testler) her değişiklikte çalışır.
- **Seçenekler yalnızca doğru stilde**: oyunun yalnızca bazı stillerde sunduğu bir seçenek yalnızca o stillerde sunulur.
- **Zemine ışınlanma**: ölçülmüş giriş noktası, yoksa mekânın altında bulunan bir zemin.
- **Belgelenmiş export'lar**: 9 sunucu ve 10 istemci export'u, tüm mekânlar için tek biçim, her biri [Geliştirici API](api.md) sayfasında imzası ve bir örneğiyle.
- **Hata ayıklama araçları**: `dump` (çevrendeki her mekânın durumu), `entry` (bir giriş noktası ölçme), `find` (bir modelin en yakın harita nesnesi) ve `pictures` ile `/ipldebug`.
- **14 dilde belge sitesi**; oyun içi menü İngilizce ve Fransızca.

### bob74_ipl'den 2 dakikada geçiş

`server.cfg` içinde `ensure bob74_ipl` satırını kaldır ve `ensure disdev-ipl` ekle: normal dünyanın her mekânı varsayılan stiliyle yüklenir, başka bir şey yapmana gerek yok. bob74_ipl nesnelerinin (`exports.bob74_ipl:GetXxxObject()`) aynı adla bir kopyası yoktur: her biri bir katalog kimliğine karşılık gelir ve `SetStyle(id, choices)` stil çağrılarının yerini alır. [Geçiş sayfası](migrate-from-bob74.md) her nesnenin kimliğini verir.

## Bağlantılar

- Kaynak kod ve sürümler: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Yardım ve haberler: [Discord](https://discord.gg/DrSNm7w7tP) (ticket aç)
- Ücretsiz kaynaklara destek ol: [Patreon](https://www.patreon.com/disdevoff)
- Geliştiriciler için daha fazla GTA V verisi: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Not

DisDev IPL, Rockstar Games veya Take-Two Interactive ile bağlantılı değildir, onlar tarafından onaylanmamış, desteklenmemiş veya tavsiye edilmemiştir. Oyuna ait hiçbir dosya içermez: her IPL, interior ve entity set, oyuncunun kendi oyunundan adıyla yüklenir. Görseller bu sitede asla saklanmaz; bağlantılar GTA Wiki'ye gider.

<p class="dd-note-small">Banner ve kartların illüstrasyonları yapay zekâ (ChatGPT) ile üretildi: Rockstar çalışması değildir. Görseller GTA Wiki’den bağlanır (metinleri CC BY-SA 3.0 altındadır) ve bu sitede asla saklanmaz. Rockstar Games’e aittir.</p>
