---
title: "SSS"
icon: "book"
nav_order: 10
permalink: "/tr/faq.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# SSS

## ESX, QBCore veya Qbox ile çalışır mı?

Evet. disdev-ipl hiçbir framework'ü ve envanteri çağırmaz. Herhangi bir framework ile ya da framework olmadan aynı şekilde çalışır.

## Oyunda test edildi mi?

Kısmen. Menü ve birkaç aileden yerler oyunda kontrol edildi, ancak her yer değil. Katalog ve kod çevrimdışı testlerden de geçiyor. Bir interior tek tek kontrol edildiyse sayfası build'i gösterir.

## bob74_ipl'yi tutabilir miyim?

Hayır, yalnızca bir IPL yükleyici çalıştır: iki yükleyici aynı interior'lar için çakışır. bob74_ipl (veya bilinen başka bir IPL kaynağı) başlatılırsa disdev-ipl bir uyarı yazar. Bkz. [bob74_ipl'den geçiş](migrate-from-bob74.md).

## Sunucumda bir interior ile aynı yerde özel bir MLO var

Katalog interior'ın archetype'ını biliyorsa, her istemci onu o yerde bulunan interior ile karşılaştırır ve farklı olana dokunmaz. Birçok kaydın archetype'ı henüz kaydedilmemiştir (sayfaları bunu söyler): bunlar için id'yi `Config.Disabled` içine ekle. Bkz. [Yapılandırma](configuration.md).

## Sunucumda bir interior eksik

Sunucu konsoluna `ipl info` yaz: atlanan interior'lar nedenleriyle listelenir. En yaygın neden oyun build'idir: `sv_enforceGameBuild` değerini interior sayfasında gösterilen minimum build'e yükselt.

## Oyuna ait dosya içeriyor mu?

Hayır. Her IPL, interior ve entity set, oyuncunun kendi oyunundan adıyla yüklenir. IPL ve entity set adları oyunun gerçekleridir.

## İstemcide maliyeti nedir?

Kaynak, boştayken 0.00 ms için tasarlandı: entity set'ler, renk tonları ve tabelalar yalnızca bir oyuncu interior'ın yakınına geldiğinde uygulanır. Henüz oyunda ölçülmedi.

## Bir oyuncu başkalarının gördüğünü değiştirebilir mi?

Hayır. Paylaşılan durumu yalnızca sunucu yazar (`sv_stateBagStrictMode true` ile çalışır) ve istemcilerden gelen bir network event'i yoktur. Bir oyuncu her zaman kendi oyununun gösterdiğini değiştirebilir; bu kimseyi etkilemez.

## Cayo Perico veya North Yankton'ı nasıl yüklerim?

`config.lua` içinde `Config.Groups.cayoperico = true` veya `Config.Groups.northyankton = true` ayarla. İkisi de varsayılan olarak kapalıdır, çünkü haritayı tek bir interior'dan çok daha fazla değiştirirler.

## Konsolla yapılan tüm değişiklikleri nasıl geri alırım?

Sunucu konsoluna `ipl reset all` yaz.

## GTA V Enhanced'da çalışır mı?

Kaynak Enhanced'ı algılar ve yalnızca Enhanced'a özel içeriği Legacy'de atlar. Enhanced yalnızca en son build'de çalışır, bu yüzden kataloğun tamamı orada kullanılabilir. Enhanced'da henüz test edilmedi.

## Ücretli bir script'te kullanabilir miyim?

Evet. MIT Lisansı buna izin verir; lisans bildirimini koru. Script'in, export'ları çağırmadan önce `GetResourceState('disdev-ipl') == 'started'` kontrolünü yapabilir.

## Yardımı nereden alırım?

[DisDev Discord](https://discord.gg/DrSNm7w7tP) üzerinden (ticket aç) veya [GitHub](https://github.com/Skyrise-Off/disdev-ipl/issues) üzerinde bir issue ile.
