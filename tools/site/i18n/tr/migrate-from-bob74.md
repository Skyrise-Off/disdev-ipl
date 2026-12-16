# bob74_ipl'den geçiş

[bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, Bob74 tarafından) her yer için bir istemci nesnesi sunar. disdev-ipl her interior için bir id ve hepsi için aynı API'yi sunar; kararı sunucu verir.

## Adımlar

1. `server.cfg` içinde `ensure bob74_ipl` satırını kaldır veya yoruma al, ve `ensure disdev-ipl` ekle. İkisini birlikte çalıştırma: aynı interior'lar için çakışırlar (bob74_ipl başlatılırsa disdev-ipl bir uyarı yazar).
2. Stilleri değiştirmek için bob74_ipl dosyalarını düzenlediysen, aynı stilleri `Config.Interiors` içinde veya [konsol komutuyla](console-command.md) ayarla.
3. Özel bir MLO'yu korumak için yerleri yoruma aldıysan, id'lerini `Config.Disabled` içine ekle (bkz. [Yapılandırma](configuration.md)).
4. Script'lerinde bob74_ipl nesnelerini disdev-ipl export'larıyla değiştir (aşağıdaki tablo).

## Önce ve sonra

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

Stil, seçenek ve varyant adları her interior sayfasında yer alır; çoğu bob74_ipl'nin kullandığı adları korur (örneğin dokuz ofis stili). Yalnızca yerel bir değişikliğe ihtiyaç duyan bir istemci script'i `Preview` kullanabilir (bkz. [Geliştirici API'si](api.md)).

## Nesneler ve id'ler

bob74_ipl 2.7.1 sürümünden. Bir bob74_ipl nesnesi birkaç disdev-ipl interior'ını kapsayabilir (örneğin bir CEO garajının üç katı ve atölyesi).

@@BOB74_TABLE@@

@@WHY@@
