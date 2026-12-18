---
title: "Lester’s factory (La Mesa)"
parent: "Story mode"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/story.html"
permalink: "/tr/places/lesters-factory-la-mesa.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Lester’s factory (La Mesa)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/story.factory.lester/1-full.webp' | relative_url }}" alt="Lester’s factory (La Mesa), oyundan ekran görüntüsü" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/story.factory.lester/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.factory.lester/2-card.webp' | relative_url }}" alt="Lester’s factory (La Mesa), görünüm 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/story.factory.lester/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/story.factory.lester/3-card.webp' | relative_url }}" alt="Lester’s factory (La Mesa), görünüm 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>DisDev tarafından alınan oyun ekran görüntüleri. Oyun içeriği © Rockstar Games / Take-Two Interactive. Bu görseller MIT lisansı kapsamında değildir.</figcaption></figure>

<p class="dd-place-sentence">&quot;Base game&quot; güncellemesinin parçası (Story mode).</p>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt> <dd><span class="dd-code"><code>vector3(716.84, -962.05, 31.59)</code><button type="button" class="vcopy" data-copy="vector3(716.84, -962.05, 31.59)" data-done="Kopyalandı" aria-label="Kopyala vector3(716.84, -962.05, 31.59)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Giriş noktası</dt> <dd><span class="dd-code"><code>vector4(712.72, -962.91, 30.4, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(712.72, -962.91, 30.4, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(712.72, -962.91, 30.4, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">oyun dosyalarından alınmış aday nokta, henüz oyunda ölçülmedi</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>story.factory.lester</code><button type="button" class="vcopy" data-copy="story.factory.lester" data-done="Kopyalandı" aria-label="Kopyala story.factory.lester" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Neleri değiştirebilirsiniz {#change}

### Açın veya kapatın

Bu mekân her zaman haritanın parçasıdır: kapatmak için bir anahtar yoktur.

Her düğme tek başına çalışan tam bir satırı kopyalar (sunucu betiği, config.lua ile aynı seçimler). Aşağıdaki tam örnek hepsini bir araya getirir.

### Seçenekler

| Seçenek | Varsayılan olarak yüklenir | Kopyalanacak satır |
|---|---|---|
| Blueprint | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { blueprint = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Kit bag | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { kitbag = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Firefighter gear | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { fireman = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Body armor | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { armor = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gas masks | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { gasmasks = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Overalls | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('story.factory.lester', { options = { overalls = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['story.factory.lester'] = {
    options = {
        blueprint = false, -- Blueprint
        kitbag = false, -- Kit bag
        fireman = false, -- Firefighter gear
        armor = false, -- Body armor
        gasmasks = false, -- Gas masks
        overalls = false, -- Overalls
    },
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
local interior = exports['disdev-ipl']:GetInterior('story.factory.lester')

-- istemci: interior hazır olunca kendi nesnelerini yerleştir
exports['disdev-ipl']:OnReady('story.factory.lester', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>world</code></dd> </div><div><dt>DLC paketi</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Asgari build</dt> <dd><code>1</code></dd> </div><div><dt>Varsayılan olarak yüklenir</dt> <dd>Evet</dd> </div><div><dt>Kapatılabilir</dt> <dd>Hayır <span class="muted">(her zaman haritanın parçası)</span></dd> </div><div><dt>Archetype</dt> <dd><span class="muted">kayıtlı değil (bu interior için MLO kontrolü yok)</span></dd> </div><div><dt>Yarıçap</dt> <dd><code>60</code></dd> </div><div><dt>Oyunda kontrol edildi</dt> <dd><span class="muted">Henüz oyunda test edilmedi</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetLesterFactoryObject</code></dd> </div></dl>

**Seçenekler**

| Seçenek | Varsayılan olarak yüklenir | Entity set'ler |
|---|---|---|
| <code>blueprint</code> | Hayır | <code>V_53_Agency_Blueprint</code> |
| <code>kitbag</code> | Hayır | <code>V_35_KitBag</code> |
| <code>fireman</code> | Hayır | <code>V_35_Fireman</code> |
| <code>armor</code> | Hayır | <code>V_35_Body_Armour</code> |
| <code>gasmasks</code> | Hayır | <code>Jewel_Gasmasks</code> |
| <code>overalls</code> | Hayır | <code>v_53_agency _overalls</code> |

- Notlar: S5: the space in 'V_53_Agency _Overalls' is the real name used by the game scripts (kept as is).
- Kaynaklar: <code>S6:bob74_ipl/gtav/lester_factory</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Lester's%20factory" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
