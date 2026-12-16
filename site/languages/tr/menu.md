---
title: "Oyun içi menü"
nav_order: 3
permalink: "/tr/menu.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Oyun içi menü `/ipl`

{: .warning }
Menü ve birkaç aileden yerler oyunda kontrol edildi, 270 yerin hepsi değil.

Menüyü açmak için oyunda `/ipl` yaz. Katalogdaki her mekânı oyundan görsellerle listeler ve değiştirmeni sağlar. Seçtiğin her şey tüm oyunculara uygulanır ve yeniden başlatmadan sonra korunur (`Config.Persist`). Menü İngilizce ve Fransızcadır, oyunun diline uyar.

<figure class="dd-shot"><img src="{{ '/assets/images/menu-en.png' | relative_url }}" alt="" width="1280" height="720" loading="lazy" decoding="async"><figcaption>Menü, tarayıcıda bir test görüntüsünde: oyunun görselleri yalnızca oyunda bulunur, burada yer tutucudur.</figcaption></figure>

{: .note }
Kimler kullanabilir: F8 konsolunda [konsol komutunu](console-command.md) açan ACE `command.ipl` yetkisine sahip oyuncular.

## Neler yapabilirsin

- **Mekân bulmak**: solda bir aile seç ya da arama kutusuna yaz. “Modified” filtresi, `config.lua` ayarından farklı olan mekânları listeler.
- **Seçmeden önce görmek**: oyunda varsa her stil, varyant ve seçenek oyunun web sitesinden bir görsel gösterir.
- **Değiştirmek**: bir mekânı aç ya da kapat, bir stil, ton, varyant veya seçenek seç ya da tabelada görünen adı yaz. Değişiklik tüm oyunculara anında uygulanır.
- **Bazı yerlerde anahtar yok**: oyun bu odaları haritada her zaman bulundurur, bu yüzden menü yalnızca seçeneklerini gösterir. Yeri kapatıldıktan sonra bir oda kalıyorsa veya başka bir yer bir bölümünü yüklü tutuyorsa menü bunu söyler.
- **Geri almak**: değişiklikten sonra “Undo”, tek mekân için “Reset”, tüm mekânlar için “Reset all”.
- **Yerinde düzenlemek**: bir mekânın içindeyken “Edit on the spot” ekranın kenarında küçük bir panel açar. Yürümeye devam edersin; F3 tuşu (FiveM tuş ayarlarından değiştirilebilir) fare ile oyun arasında geçiş yapar.
- **Kodu kopyalamak**: “Code” bölümü seçimlerini `config.lua` satırları, sunucu betiği ya da istemci betiği için native’ler olarak, yapıştırmaya hazır yazar.
- **Oraya gitmek**: seni mekâna ışınlar, yalnızca [hata ayıklama aracını](debug-tool.md) kullanabilen yöneticiler için.
