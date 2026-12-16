---
title: "Konsol komutu"
icon: "list-details"
nav_order: 5
permalink: "/tr/console-command.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Konsol komutu `ipl`

Tek bir sunucu komutu, her oyuncu için herhangi bir interior'ı değiştirir. Değişiklikler yeniden başlatmadan sonra korunur (`Config.Persist`). Her komut değerlerini kontrol eder ve tek satırla yanıt verir: başarı ya da olası değerlerle birlikte hata.

Kimler kullanabilir: sunucu konsolu her zaman; oyuncular yalnızca `command.ipl` ACE'si ile (yanıtı F8 konsollarında alırlar):

```cfg
add_ace group.admin command.ipl allow
```

## Komutlar

| Komut | Ne yapar |
|---|---|
| `ipl info` | Sürüm, oyun build'i, Legacy veya Enhanced, etkin interior sayısı, nedeniyle birlikte atlanan interior'lar, çalışan diğer IPL kaynakları, katalog hataları. |
| `ipl list [family]` | Her interior id'si, durumu (`on`, `off` veya atlanma nedeni) ve mevcut stiliyle. |
| `ipl style <id> <style>` | Stili ayarlar. |
| `ipl tint <id> <n>` | Ana renk tonunu ayarlar. |
| `ipl tint <id> <group> <n>` | Bir renk tonu grubunu ayarlar. |
| `ipl variant <id> <group> <value>` | Bir varyant ayarlar; değer olmaması için `none`. |
| `ipl option <id> <option> on` | Bir seçeneği açar (kapatmak için `off`). |
| `ipl enable <id>` / `ipl disable <id>` | Bir interior'ı yükler veya kaldırır. |
| `ipl reset <id>` | Bir interior'ı varsayılanına döndürür (önce `config.lua`, sonra katalog). |
| `ipl reset all` | Konsol veya API ile yapılan tüm değişiklikleri siler. |

Id'ler, stiller, gruplar ve seçenekler [katalogdaki](interiors/index.md) her interior sayfasında yer alır.

## Örnekler

```text
ipl style executive.office.arcadius cool
ipl option executive.office.arcadius booze on
ipl variant afterhours.nightclub.main clubname omega
ipl disable world.hospital.pillbox
ipl reset executive.office.arcadius
ipl list executive
```

## Yanıtlar

```text
executive.office.arcadius: style cool
"executive.office.arcadius" has no style "gold" (styles: warm, classical, vintage, contrast, rich, cool, ice, conservative, polished)
unknown interior "office.gold" (see ipl list)
"kortz.interior.exhibition" needs game build 3889 (sv_enforceGameBuild 3889+)
```

Yalnızca `ipl` yazarsan veya bir komutta değer eksikse, kullanım satırı yazdırılır.
