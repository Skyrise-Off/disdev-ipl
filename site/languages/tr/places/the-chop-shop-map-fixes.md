---
title: "The Chop Shop map fixes"
parent: "The Chop Shop"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/chopshop.html"
permalink: "/tr/places/the-chop-shop-map-fixes.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# The Chop Shop map fixes

<div class="dd-place-head"><p class="dd-place-sentence">&quot;The Chop Shop&quot; güncellemesinin parçası (The Chop Shop).</p></div>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt><dd><span class="dd-code"><code>vector3(-195.5238, -1514.6427, 25.2062)</code><button type="button" class="vcopy" data-copy="vector3(-195.5238, -1514.6427, 25.2062)" data-done="Kopyalandı" aria-label="Kopyala vector3(-195.5238, -1514.6427, 25.2062)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Giriş noktası</dt><dd><span class="dd-code"><code>vector4(-195.5238, -1514.6427, 25.2062, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-195.5238, -1514.6427, 25.2062, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(-195.5238, -1514.6427, 25.2062, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">henüz kayıtlı değil: bu vector4 heading olarak 0.0 kullanır</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>chopshop.fix.base</code><button type="button" class="vcopy" data-copy="chopshop.fix.base" data-done="Kopyalandı" aria-label="Kopyala chopshop.fix.base" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Neleri değiştirebilirsiniz {#change}

Burada açıp kapatmaktan başka ayarlanacak bir şey yok.

### Açın veya kapatın

Varsayılan olarak yüklenir: Evet.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['chopshop.fix.base'] = {
    -- burada seçilecek bir şey yok, yalnızca açık veya kapalı
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
exports['disdev-ipl']:SetEnabled('chopshop.fix.base', false)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt><dd><code>world</code></dd></div><div><dt>DLC paketi</dt><dd><code>mp2023_02</code> <span class="muted">The Chop Shop</span></dd></div><div><dt>Asgari build</dt><dd><code>3095</code></dd></div><div><dt>Varsayılan olarak yüklenir</dt><dd>Evet</dd></div><div><dt>Kapatılabilir</dt><dd>Evet</dd></div><div><dt>Archetype</dt><dd><span class="muted">kayıtlı değil (bu interior için MLO kontrolü yok)</span></dd></div><div><dt>Yarıçap</dt><dd><code>60</code></dd></div><div><dt>Oyunda kontrol edildi</dt><dd><span class="muted">Henüz oyunda test edilmedi</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">bob74_ipl tarafından export olmadan yüklenir (dlc_chopshop/base.lua)</span></dd></div></dl>

**IPL'ler**

- Her zaman yüklü: <code>m23_2_acp_collision_fixes_01</code> <code>m23_2_acp_collision_fixes_02</code> <code>m23_2_tug_collision</code> <code>m23_2_hei_yacht_collision_fixes</code> <code>m23_2_vinewood_garage</code>

- Notlar: IPLs spread over the map (m23_2_acp_collision_fixes_01 is on Cayo Perico); coords = m23_2_legacy_fixes position (site only). m23_2_legacy_fixes and m23_2_submarine_sand exist in S1 but are not loaded by bob74.
- Kaynaklar: <code>S1</code> <code>S6:bob74_ipl/dlc_chopshop/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=The%20Chop%20Shop%20map%20fixes" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
