---
title: "Aircraft carrier (Heists)"
parent: "Heists"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/heist.html"
permalink: "/tr/places/aircraft-carrier-heists.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Aircraft carrier (Heists)

<figure class="dd-place-photos"><a href="https://gta.fandom.com/wiki/USS_Luxington_ATT-16" target="_blank" rel="noopener" title="USS Luxington ATT-16 (GTA Wiki)"><img class="dd-hero-photo" src="https://static.wikia.nocookie.net/gtawiki/images/f/f9/USSLuxington-GTAO-front.jpg/revision/latest/scale-to-width-down/960" alt="" width="960" height="540" decoding="async"></a><figcaption>Görsel: GTA Wiki, USS Luxington ATT-16 maddesi (CC BY-SA 3.0)</figcaption></figure>

<p class="dd-place-sentence">&quot;Heists&quot; güncellemesinin parçası (Heists).</p>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt> <dd><span class="dd-code"><code>vector3(3082.3117, -4717.1191, 15.2622)</code><button type="button" class="vcopy" data-copy="vector3(3082.3117, -4717.1191, 15.2622)" data-done="Kopyalandı" aria-label="Kopyala vector3(3082.3117, -4717.1191, 15.2622)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Giriş noktası</dt> <dd><span class="dd-code"><code>vector4(3058.0, -4700.8, 6.08, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(3058.0, -4700.8, 6.08, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(3058.0, -4700.8, 6.08, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">oyun dosyalarından alınmış aday nokta, henüz oyunda ölçülmedi</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>heist.carrier.main</code><button type="button" class="vcopy" data-copy="heist.carrier.main" data-done="Kopyalandı" aria-label="Kopyala heist.carrier.main" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Neleri değiştirebilirsiniz {#change}

Burada açıp kapatmaktan başka ayarlanacak bir şey yok.

### Açın veya kapatın

Varsayılan olarak yüklenir: Evet.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['heist.carrier.main'] = {
    -- burada seçilecek bir şey yok, yalnızca açık veya kapalı
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
exports['disdev-ipl']:SetEnabled('heist.carrier.main', false)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>online</code></dd> </div><div><dt>DLC paketi</dt> <dd><code>mpheist</code> <span class="muted">Heists</span></dd> </div><div><dt>Asgari build</dt> <dd><code>1604</code></dd> </div><div><dt>Varsayılan olarak yüklenir</dt> <dd>Evet</dd> </div><div><dt>Kapatılabilir</dt> <dd>Evet</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">kayıtlı değil (bu interior için MLO kontrolü yok)</span></dd> </div><div><dt>Yarıçap</dt> <dd><code>300</code></dd> </div><div><dt>Oyunda kontrol edildi</dt> <dd><span class="muted">Henüz oyunda test edilmedi</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetHeistCarrierObject</code></dd> </div></dl>

**IPL'ler**

- Her zaman yüklü: <code>hei_carrier</code> <code>hei_carrier_int1</code> <code>hei_carrier_int2</code> <code>hei_carrier_int3</code> <code>hei_carrier_int4</code> <code>hei_carrier_int5</code> <code>hei_carrier_int6</code> <code>hei_carrier_lodlights</code>

- Kaynaklar: <code>S1</code> <code>S6:bob74_ipl/dlc_heists/carrier</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20carrier" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
