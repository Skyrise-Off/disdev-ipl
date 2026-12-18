---
title: "Kortz Center loading bay"
parent: "The Kortz Center Heist"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/kortz.html"
permalink: "/tr/places/kortz-center-loading-bay.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center loading bay

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.loadingbay/1-full.webp' | relative_url }}" alt="Kortz Center loading bay, oyundan ekran görüntüsü" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.loadingbay/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/2-card.webp' | relative_url }}" alt="Kortz Center loading bay, görünüm 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.loadingbay/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.loadingbay/3-card.webp' | relative_url }}" alt="Kortz Center loading bay, görünüm 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>DisDev tarafından alınan oyun ekran görüntüleri. Oyun içeriği © Rockstar Games / Take-Two Interactive. Bu görseller MIT lisansı kapsamında değildir.</figcaption></figure>

<p class="dd-place-sentence">&quot;The Kortz Center Heist&quot; güncellemesinin parçası (The Kortz Center Heist).</p>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt> <dd><span class="dd-code"><code>vector3(2693.7, 5877.5, -61.0)</code><button type="button" class="vcopy" data-copy="vector3(2693.7, 5877.5, -61.0)" data-done="Kopyalandı" aria-label="Kopyala vector3(2693.7, 5877.5, -61.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Giriş noktası</dt> <dd><span class="dd-code"><code>vector4(2665.93, 5882.87, -57.14, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2665.93, 5882.87, -57.14, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(2665.93, 5882.87, -57.14, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">oyun dosyalarından alınmış aday nokta, henüz oyunda ölçülmedi</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.loadingbay</code><button type="button" class="vcopy" data-copy="kortz.interior.loadingbay" data-done="Kopyalandı" aria-label="Kopyala kortz.interior.loadingbay" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Neleri değiştirebilirsiniz {#change}

Burada açıp kapatmaktan başka ayarlanacak bir şey yok.

### Açın veya kapatın

Bu mekân her zaman haritanın parçasıdır: kapatmak için bir anahtar yoktur.

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['kortz.interior.loadingbay'] = {
    -- burada seçilecek bir şey yok, yalnızca açık veya kapalı
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.loadingbay')
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>online</code></dd> </div><div><dt>DLC paketi</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Asgari build</dt> <dd><code>3889</code></dd> </div><div><dt>Varsayılan olarak yüklenir</dt> <dd>Evet</dd> </div><div><dt>Kapatılabilir</dt> <dd>Hayır <span class="muted">(her zaman haritanın parçası)</span></dd> </div><div><dt>Archetype</dt> <dd><code>m26_1_int_loading_bay_tun</code></dd> </div><div><dt>Yarıçap</dt> <dd><code>80</code></dd> </div><div><dt>Oyunda kontrol edildi</dt> <dd><span class="muted">Henüz oyunda test edilmedi</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzLoadingBay</code></dd> </div></dl>

- Notlar: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). S5: the game scripts activate no entity set in the loading bay (interior m26_1_int_loading_bay_tun). set_mule_cargo, set_keypads_loading_bay and set_cameras_04 (bob74) are never used by the game and were removed; listing and debug teleport only.
- Kaynaklar: <code>S5:freemode</code> <code>S5:fm_content_kortz_entry</code> <code>S6:bob74_ipl/dlc_kortz/loadingbay</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20loading%20bay" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
