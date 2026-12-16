---
title: "Kurulum"
nav_order: 2
permalink: "/tr/installation.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kurulum

{: .warning }
Henüz oyunda test edilmedi. Bu adımlar, henüz yayınlanmamış 1.0.0 sürümünü anlatır.

## Gereksinimler

- Bir FiveM sunucusu (FXServer). Framework, veritabanı veya başka bir kaynak gerekmez.
- Elde ettiğin interior'lar sunucunun oyun build'ine bağlıdır; bu build `server.cfg` içindeki `sv_enforceGameBuild` ile ayarlanır. Her interior sayfası minimum build'ini verir; build 3889 kataloğun tamamını sağlar. Bkz. [FiveM sunucu komutları](https://docs.fivem.net/docs/server-manual/server-commands/).

## Adımlar

1. En son sürümü [GitHub](https://github.com/Skyrise-Off/disdev-ipl/releases) üzerinden indir.
2. `disdev-ipl` klasörünü (`fxmanifest.lua` dosyasını içeren klasör) `resources` klasörüne kopyala.
3. Diğer IPL yükleyicileri durdur: `ensure bob74_ipl` satırını sil veya yoruma al (iki IPL yükleyici aynı interior'lar için çakışır).
4. `server.cfg` dosyasına şu satırı ekle:

   ```cfg
   ensure disdev-ipl
   ```

5. Sunucuyu başlat. Konsol tek bir özet satırı yazar, örneğin:

   ```text
   [disdev-ipl] 1.0.0 ready: 214 interiors on build 3889 (Legacy), 0 skipped, 0 conflicts.
   ```

   Daha düşük bir build'de satır, kaç interior'ın daha yeni bir build'e ihtiyaç duyduğunu söyler, örneğin `46 need a newer build (sv_enforceGameBuild 2944+). Details: ipl info`.

Başka bir şey yapmana gerek yok: normal dünyadaki her interior varsayılan stiliyle yüklenir. Yukarıdaki sayılar örnektir; seninkiler build'ine bağlıdır.

## Kontrol

Sunucu konsoluna `ipl info` yaz: sürüm, oyun build'i, etkin interior sayısı, nedeniyle birlikte atlanan interior'lar ve çalışan diğer IPL kaynakları. Bkz. [Konsol komutu](console-command.md).

## Komutu yetkililere ver

Sunucu konsolu `ipl` komutunu her zaman kullanabilir. Bir grup oyuncunun komutu F8 konsolundan kullanmasını istiyorsan, `server.cfg` dosyasına bir ACE kuralı ekle:

```cfg
add_ace group.admin command.ipl allow
```

## Güncelleme

`disdev-ipl` klasörünü yenisiyle değiştir ve yeniden başlat. Konsol komutu veya API ile yapılan seçimler kaynağın KVP'sinde saklanır ve korunur (bkz. [Yapılandırma](configuration.md) içindeki `Config.Persist`).

## Kaldırma

Saklanan seçimleri silmek için sunucu konsoluna `ipl reset all` yaz, sonra `ensure disdev-ipl` satırını kaldır.
