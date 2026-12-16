---
title: "İlk değişikliğiniz"
icon: "target"
nav_order: 4
permalink: "/tr/first-change.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# İlk değişikliğiniz

Örnek: gece kulübünün stilini oyunda veya bir dosyada değiştirmek.

## 1. Oyunda

Oyunda `/ipl` yazın, "Gece kulübü" arayın ve bir stil seçin. Değişiklik tüm oyuncular için hemen geçerli olur ve yeniden başlatmadan sonra korunur. "Kod" bölümü seçiminizin satırını verir.

## 2. config.lua içinde

`disdev-ipl/config.lua` dosyasını açın ve şu satırı ekleyin:

```lua
Config.Interiors['afterhours.nightclub.main'] = { style = 'glam' }
```

## 3. Uygulayın

Sunucu konsolunda `restart disdev-ipl` ile kaynağı yeniden başlatın. Menüden veya komutla yapılan değişiklik, "Sıfırla"ya basana kadar `config.lua` dosyasından güçlü kalır.

{: .note }
Sonraki adım: her mekânın sayfası, kopyalanacak bir satırla birlikte değiştirebileceğiniz her şeyi listeler.
