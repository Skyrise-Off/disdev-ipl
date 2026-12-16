---
title: "Geliştirici API'si"
icon: "code"
nav_order: 6
permalink: "/tr/api.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Geliştirici API'si

Tüm export'lar `exports['disdev-ipl']:Name(...)` ile çağrılır. Interior id'leri, stiller, varyantlar ve seçenekler [katalogdaki](interiors/index.md) her interior sayfasında yer alır; seçim tablosu [Yapılandırma](configuration.md#choices) sayfasında anlatılır.

- **Sunucu export'ları** her oyuncu için karar verir: state bag'lerle senkronize edilir, yeniden başlatmadan sonra korunur (`persist = false` değilse).
- **İstemci export'ları** tek bir oyuncuya yereldir: önizleme, hazır olma durumu, herhangi bir IPL.
- **Başlatma sırası önemli değildir**: disdev-ipl hazır olmadan yapılan bir çağrı saklanır ve hazır olur olmaz çalışır (`true, 'queued'` döndürür).
- **Her çağrı kontrol edilir**: geçersiz bir çağrı hiçbir şeyi değiştirmez ve nedeniyle birlikte `false` döndürür. Hiçbir istemci paylaşılan durumu değiştiremez: istemcilerden gelen bir network event'i yoktur.

## Sunucu export'ları

### SetStyle

```lua
ok, reason, detail = exports['disdev-ipl']:SetStyle(id, choices, opts)
```

Her oyuncu için seçimleri ayarlar. `choices`, önceden ayarlı olanların üzerine birleştirilir. `opts.persist = false`, değişikliği yalnızca bir sonraki yeniden başlatmaya kadar tutar.

```lua
local ok, reason, detail = exports['disdev-ipl']:SetStyle('executive.office.arcadius', {
    style = 'rich',
    options = { booze = true, cash_01 = true },
})
if not ok then print(reason, detail) end
```

### GetStyle

```lua
choices, reason = exports['disdev-ipl']:GetStyle(id)
```

Geçerli seçimleri döndürür (her alan doldurulmuş, varsayılanlar birleştirilmiş) ya da `nil, reason`.

```lua
local choices = exports['disdev-ipl']:GetStyle('afterhours.nightclub.main')
print(choices.style, choices.variants.clubname)
```

### ResetStyle

```lua
ok, reason = exports['disdev-ipl']:ResetStyle(id)
```

API veya konsolla bu interior için ayarlanan seçimleri siler: önce `config.lua`'ya, sonra katalog varsayılanına döner.

```lua
exports['disdev-ipl']:ResetStyle('executive.office.arcadius')
```

### SetEnabled ve IsEnabled

```lua
ok, reason, detail = exports['disdev-ipl']:SetEnabled(id, state, opts)
enabled, reason = exports['disdev-ipl']:IsEnabled(id)
```

Bir interior'ı her oyuncu için yükler (`true`) veya kaldırır (`false`). Aynı yeri paylaşan interior'lar (`exclusiveWith`) birbirini kaldırır. `IsEnabled` yalnızca interior etkinse ve bu build'de kullanılabilirse `true` olur. Oyunun haritada her zaman bulundurduğu odaların anahtarı yoktur (`GetInterior` içinde `switchable` değeri `false`): `SetEnabled(id, false)`, `not_switchable` yanıtını verir.

```lua
exports['disdev-ipl']:SetEnabled('world.event.ufo', true)
print(exports['disdev-ipl']:IsEnabled('world.event.ufo'))
```

### SetPlayerView

```lua
ok, reason, detail = exports['disdev-ipl']:SetPlayerView(src, id, choices)
```

Yalnızca tek bir oyuncunun gördüğü seçimler (örneğin bir dairenin sahibi ve görünümü de verdiğin misafirler). `nil` seçimler görünümü siler. Görünümler oyuncu ayrılınca kaldırılır.

```lua
-- the owner and a guest see the same decoration
for _, playerId in ipairs({ owner, guest }) do
    exports['disdev-ipl']:SetPlayerView(playerId, 'apartment.penthouse.eclipse1', { style = 'regal' })
end
-- back to the shared style
exports['disdev-ipl']:SetPlayerView(guest, 'apartment.penthouse.eclipse1', nil)
```

### ListInteriors

```lua
list = exports['disdev-ipl']:ListInteriors(filter)
```

`filter` isteğe bağlıdır: `{ family = 'executive', dlc = 'mpexecutive', available = true }`. Her öğe: `id, name, family, dlc, group, minBuild, enhancedOnly, available, reason, needBuild, enabled, switchable`.

```lua
for _, interior in ipairs(exports['disdev-ipl']:ListInteriors({ available = true })) do
    print(interior.id, interior.name)
end
```

### SetPassage

```lua
ok, reason, detail = exports['disdev-ipl']:SetPassage(open, opts?)
```

Atari salonu (`casinoheist.arcade.main`): bodrum merdivenini gizleyen falcı makinesi, kapalı (`false`) veya açık (`true`, fabrika değeri), tüm oyuncular için aynı ve bir konsol değişikliği gibi saklanır (`opts.persist = false`: bir sonraki yeniden başlatmaya kadar). `SetStyle('casinoheist.arcade.main', { variants = { passage = 'open' } })` kısayoludur. Kendi kurallarına bağla (salonun sahibi, meslek, eşya...): DisDev IPL onu kimin açabileceğine asla karar vermez.

```lua
-- senin kaynağın, sunucu tarafı: sahip gizli geçidi açar
exports['disdev-ipl']:SetPassage(true)
```

### GetInterior

```lua
interior, reason = exports['disdev-ipl']:GetInterior(id)
```

Katalogdaki tam kayıt ve durumu: `ListInteriors` alanları ile ek olarak `coords` (vector3), `entry` (vector4 veya nil), `archetype`, `radius`, `ipls`, `styles`, `styleSets`, `tint`, `tints`, `variants`, `options`, `partOf`, `keptBy`, `exclusiveWith`, `verified` ve `choices` (geçerli seçimler).

```lua
local office = exports['disdev-ipl']:GetInterior('executive.office.arcadius')
print(office.coords, table.concat(office.styles.values, ', '))
```

### Nedenler

| Neden | Anlamı |
|---|---|
| `unknown_interior` | Id katalogda yok. |
| `invalid_choice` | Bir değere izin verilmiyor; `detail`, olası değerleri içeren mesajdır. Hiçbir şey uygulanmadı. |
| `needs_build` | Interior daha yeni bir oyun build'i gerektiriyor; `detail` bu build'dir. |
| `enhanced_only` | Interior yalnızca GTA V Enhanced'da var. |
| `disabled` | Interior `Config.Disabled` içinde. |
| `not_switchable` | Yer her zaman haritanın parçasıdır, hiçbir şey değişmezdi; `detail`, varsa bağlı olduğu yerin id'sidir (Cayo Perico adasının bir odası). |
| `invalid_player` | `SetPlayerView`, bağlı olmayan bir oyuncu aldı. |
| `too_many_views` | Bu oyuncu için çok fazla görünüm. |
| `not_ready` | disdev-ipl başlarken bekleyen çağrı çok fazla. |

### Sunucu event'i

```lua
AddEventHandler('disdev-ipl:ready', function()
    -- the state is ready (after each start of disdev-ipl)
end)
```

## İstemci export'ları

### Preview ve EndPreview

```lua
ok, reason = exports['disdev-ipl']:Preview(id, choices)
ok, reason = exports['disdev-ipl']:EndPreview(id)
```

Seçimleri yalnızca bu oyuncuya, kısa bir süre için gösterir (bir dekorasyon mağazası). Önizleme, oyuncu interior'dan çıkınca veya `EndPreview` ile kaldırılır.

```lua
exports['disdev-ipl']:Preview('executive.office.arcadius', { style = 'ice' })
Wait(10000)
exports['disdev-ipl']:EndPreview('executive.office.arcadius')
```

### GetActive

```lua
choices, reason = exports['disdev-ipl']:GetActive(id)
```

Bu oyuncu için uygulanan seçimler; interior yüklü değilse `nil, 'not_active'`.

### IsReady ve OnReady

```lua
ready = exports['disdev-ipl']:IsReady(id)
ok, reason = exports['disdev-ipl']:OnReady(id, cb)
```

`OnReady`, interior yüklenip ayarlandığında `cb(interiorHandle)` fonksiyonunu bir kez çağırır (zaten hazırsa hemen). Kendi nesnelerini yerleştirmek için kullan.

```lua
exports['disdev-ipl']:OnReady('executive.office.arcadius', function(interior)
    print('office ready', interior)
end)
```

### GetInteriorAt

```lua
id = exports['disdev-ipl']:GetInteriorAt(coords)
```

Bu koordinatlardaki yönetilen interior'ın katalog id'si, yoksa `nil`.

```lua
local id = exports['disdev-ipl']:GetInteriorAt(GetEntityCoords(PlayerPedId()))
```

### LoadIpl ve UnloadIpl

```lua
ok, reason, build = exports['disdev-ipl']:LoadIpl(name)
ok, reason = exports['disdev-ipl']:UnloadIpl(name)
```

Oyunun herhangi bir IPL'si; build'i biliniyorsa build kontrolüyle. Bu oyuncuya yereldir. IPL adları [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/gta-v/places/ipls/) üzerinde listelenir.

```lua
exports['disdev-ipl']:LoadIpl('prologue01')
```

### ListInteriors ve GetInterior

Sunucudakiyle aynıdır; kullanılabilirlik bu oyuncunun oyununa göre kontrol edilir ve ek olarak `conflict` (bu yerde özel bir MLO bulundu) ile `GetInterior` içinde `ready` gelir.

### İstemci event'i

```lua
AddEventHandler('disdev-ipl:applied', function(id, choices)
    -- choices were just applied to this interior for this player
end)
```
