---
title: "Low-end studio"
parent: "GTA Online apartments"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/gtao.html"
permalink: "/tr/places/low-end-studio.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Low-end studio

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/gtao.apartment.lowend/1-full.webp' | relative_url }}" alt="Low-end studio, oyundan ekran görüntüsü" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/gtao.apartment.lowend/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/gtao.apartment.lowend/2-card.webp' | relative_url }}" alt="Low-end studio, görünüm 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/gtao.apartment.lowend/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/gtao.apartment.lowend/3-card.webp' | relative_url }}" alt="Low-end studio, görünüm 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>DisDev tarafından alınan oyun ekran görüntüleri. Oyun içeriği © Rockstar Games / Take-Two Interactive. Bu görseller MIT lisansı kapsamında değildir.</figcaption></figure>

<p class="dd-place-sentence">&quot;Base game&quot; güncellemesinin parçası (GTA Online apartments).</p>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt> <dd><span class="dd-code"><code>vector3(261.4586, -998.8196, -99.0086)</code><button type="button" class="vcopy" data-copy="vector3(261.4586, -998.8196, -99.0086)" data-done="Kopyalandı" aria-label="Kopyala vector3(261.4586, -998.8196, -99.0086)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Giriş noktası</dt> <dd><span class="dd-code"><code>vector4(265.97, -1003.11, -99.01, 21.7)</code><button type="button" class="vcopy" data-copy="vector4(265.97, -1003.11, -99.01, 21.7)" data-done="Kopyalandı" aria-label="Kopyala vector4(265.97, -1003.11, -99.01, 21.7)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">oyun dosyalarından alınmış aday nokta, henüz oyunda ölçülmedi</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>gtao.apartment.lowend</code><button type="button" class="vcopy" data-copy="gtao.apartment.lowend" data-done="Kopyalandı" aria-label="Kopyala gtao.apartment.lowend" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Neleri değiştirebilirsiniz {#change}

### Açın veya kapatın

Bu mekân her zaman haritanın parçasıdır: kapatmak için bir anahtar yoktur.

Her düğme tek başına çalışan tam bir satırı kopyalar (sunucu betiği, config.lua ile aynı seçimler). Aşağıdaki tam örnek hepsini bir araya getirir.

### Seçenekler

| Seçenek | Varsayılan olarak yüklenir | Kopyalanacak satır |
|---|---|---|
| Stripper clothes A | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_a = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_a = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Stripper clothes B | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_b = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_b = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Stripper clothes C | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_c = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { strip_c = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drinks A | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_a = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_a = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drinks B | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_b = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_b = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drinks C | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_c = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { booze_c = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cigarettes A | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_a = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_a = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cigarettes B | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_b = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_b = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cigarettes C | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_c = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('gtao.apartment.lowend', { options = { smoke_c = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['gtao.apartment.lowend'] = {
    options = {
        strip_a = false, -- Stripper clothes A
        strip_b = false, -- Stripper clothes B
        strip_c = false, -- Stripper clothes C
        booze_a = false, -- Drinks A
        booze_b = false, -- Drinks B
        booze_c = false, -- Drinks C
        smoke_a = false, -- Cigarettes A
        smoke_b = false, -- Cigarettes B
        smoke_c = false, -- Cigarettes C
    },
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
local interior = exports['disdev-ipl']:GetInterior('gtao.apartment.lowend')

-- istemci: interior hazır olunca kendi nesnelerini yerleştir
exports['disdev-ipl']:OnReady('gtao.apartment.lowend', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>online</code></dd> </div><div><dt>DLC paketi</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Asgari build</dt> <dd><code>1</code></dd> </div><div><dt>Varsayılan olarak yüklenir</dt> <dd>Evet</dd> </div><div><dt>Kapatılabilir</dt> <dd>Hayır <span class="muted">(her zaman haritanın parçası)</span></dd> </div><div><dt>Archetype</dt> <dd><span class="muted">kayıtlı değil (bu interior için MLO kontrolü yok)</span></dd> </div><div><dt>Yarıçap</dt> <dd><code>40</code></dd> </div><div><dt>Oyunda kontrol edildi</dt> <dd><span class="muted">Henüz oyunda test edilmedi</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetGTAOHouseLow1Object</code></dd> </div></dl>

**Seçenekler**

| Seçenek | Varsayılan olarak yüklenir | Entity set'ler |
|---|---|---|
| <code>strip_a</code> | Hayır | <code>Studio_Lo_Strip_A</code> |
| <code>strip_b</code> | Hayır | <code>Studio_Lo_Strip_B</code> |
| <code>strip_c</code> | Hayır | <code>Studio_Lo_Strip_C</code> |
| <code>booze_a</code> | Hayır | <code>Studio_Lo_Booze_A</code> |
| <code>booze_b</code> | Hayır | <code>Studio_Lo_Booze_B</code> |
| <code>booze_c</code> | Hayır | <code>Studio_Lo_Booze_C</code> |
| <code>smoke_a</code> | Hayır | <code>Studio_Lo_Smoke_A</code> |
| <code>smoke_b</code> | Hayır | <code>Studio_Lo_Smoke_B</code> |
| <code>smoke_c</code> | Hayır | <code>Studio_Lo_Smoke_C</code> |

- Notlar: Archetype v_studio_lo exists in S2 but its location was not matched to these coords; to check.
- Kaynaklar: <code>S6:bob74_ipl/gta_online/house_low_1</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Low-end%20studio" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
