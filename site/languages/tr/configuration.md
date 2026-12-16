---
title: "Yapılandırma"
icon: "tool"
nav_order: 6
permalink: "/tr/configuration.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Yapılandırma

Yapılandıracak bir şey yok: `config.lua` dosyası gönderildiği haliyle, normal dünyadaki her interior varsayılan stiliyle yüklenir. Dosya kısa ve yorumludur; yalnızca başka bir şey istersen değiştir.

## config.lua seçenekleri

| Seçenek | Tür | Varsayılan | Ne yapar |
|---|---|---|---|
| `Config.Groups.world` | boolean | `true` | Haritadaki düzeltmeler ve temel oyunun yerleri (Pillbox hastanesi, FIB lobisi, Vanilla Unicorn...). |
| `Config.Groups.online` | boolean | `true` | Oyun build'inde bulunan her GTA Online interior'ı (ofisler, kulüp binaları, sığınaklar, gece kulüpleri...). |
| `Config.Groups.northyankton` | boolean | `false` | Haritadan uzaktaki North Yankton (sahneler için). |
| `Config.Groups.cayoperico` | boolean | `false` | Cayo Perico adası (okyanusu, mini haritayı ve çevresindeki ped'leri değiştirir). |
| `Config.Interiors` | tablo `id = choices` | `{}` | Bir interior'ın stili, renk tonu, varyantları, seçenekleri veya tabelası. Başlangıçta kontrol edilir: hatalı bir değer net bir mesaj yazar ve fabrika değeri kalır. |
| `Config.Disabled` | id listesi | `{}` | Hiç dokunulmayan interior'lar. Aynı yerdeki özel bir MLO, katalog archetype'ı biliyorsa zaten kendiliğinden algılanır. |
| `Config.Persist` | boolean | `true` | Konsol komutu veya API ile yapılan seçimleri yeniden başlatmadan sonra da korur (kaynak KVP'si, SQL yok). |
| `Config.Signage` | boolean | `true` | Oyunun bunlar için sunduğu ekranlarda adları (organizasyon, kulüp) gösterir. |

Her interior bir gruba aittir; grubu [katalogdaki](interiors/index.md) sayfasında yazar.

## Örnek

```lua
Config.Groups.cayoperico = true

Config.Interiors = {
    ['executive.office.arcadius'] = { style = 'cool', options = { booze = true } },
    ['afterhours.nightclub.main'] = { style = 'glam', variants = { clubname = 'omega' } },
}

Config.Disabled = {
    'world.hospital.pillbox', -- my server has its own hospital here
}
```

{: .note }
Bir mekânı kendi MLO'nla değiştirmek: bu mekânı devre dışı bırak (kimliğini `Config.Disabled` içine ekle). DisDev IPL, oyunun normal durumunda yüklediğini yükler, Pillbox hastanesinin içi de dahil.

## Seçimler {#choices}

Aynı seçim tablosu `Config.Interiors`, konsol komutu ve API tarafından kullanılır. Her alan isteğe bağlıdır; adlar interior sayfasından gelir.

| Alan | Biçim | Örnek |
|---|---|---|
| `style` | interior'ın stillerinden bir değer | `style = 'rich'` |
| `tint` | 0'dan ana renk tonunun maksimumuna kadar tam sayı | `tint = 3` |
| `tints` | birden çok renk tonu grubu olan interior'lar için `{ group = number }` | `tints = { furnishings = 2 }` |
| `variants` | `{ group = value }`, hiçbiri için `false` | `variants = { clubname = 'omega' }` |
| `options` | `{ option = true or false }` | `options = { cash_01 = true }` |
| `sign` | tabelası olan interior'lar için en fazla 32 karakterlik metin | `sign = 'My Company'` |

Tek bir değeri yanlış olan seçim bütünüyle reddedilir: hiçbir şey uygulanmaz ve konsol olası değerleri listeler.

## Öncelik

En güçlüden en zayıfa: yerel önizleme (`Preview`) > oyuncu görünümü (`SetPlayerView`) > genel durum (API veya konsol, yeniden başlatmadan sonra korunur) > `Config.Interiors` > katalogun varsayılanı.

Yani konsolla ayarlanan bir stil, sen `ipl reset <id>` yazana kadar `config.lua` dosyasından daha güçlü kalır.

## Hata ayıklama aracı

```cfg
setr disdev_ipl_debug true
```

Test için `/ipldebug` komutunu açar (varsayılan olarak kapalı). Bkz. [Hata ayıklama aracı](debug-tool.md). Başka convar yok.
