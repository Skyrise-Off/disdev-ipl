---
title: "Bottom Dollar Bounties workshop (Enhanced)"
parent: "Bottom Dollar Bounties"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/bounties.html"
permalink: "/tr/places/bottom-dollar-bounties-workshop-enhanced.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Bottom Dollar Bounties workshop (Enhanced)

<div class="dd-place-head"><p class="dd-place-sentence">&quot;Bottom Dollar Bounties (Enhanced)&quot; güncellemesinin parçası (Bottom Dollar Bounties).</p></div>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt><dd><span class="dd-code"><code>vector3(649.74, -2688.76, -50.0)</code><button type="button" class="vcopy" data-copy="vector3(649.74, -2688.76, -50.0)" data-done="Kopyalandı" aria-label="Kopyala vector3(649.74, -2688.76, -50.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Giriş noktası</dt><dd><span class="dd-code"><code>vector4(649.74, -2688.76, -50.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(649.74, -2688.76, -50.0, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(649.74, -2688.76, -50.0, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">henüz kayıtlı değil: bu vector4 heading olarak 0.0 kullanır</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>bounties.workshop.enhanced</code><button type="button" class="vcopy" data-copy="bounties.workshop.enhanced" data-done="Kopyalandı" aria-label="Kopyala bounties.workshop.enhanced" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Neleri değiştirebilirsiniz {#change}

Burada açıp kapatmaktan başka ayarlanacak bir şey yok.

### Açın veya kapatın

Varsayılan olarak yüklenir: Evet.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['bounties.workshop.enhanced'] = {
    -- burada seçilecek bir şey yok, yalnızca açık veya kapalı
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
exports['disdev-ipl']:SetEnabled('bounties.workshop.enhanced', false)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt><dd><code>online</code></dd></div><div><dt>DLC paketi</dt><dd><code>mp2024_01_g9ec</code> <span class="muted">Bottom Dollar Bounties (Enhanced)</span></dd></div><div><dt>Asgari build</dt><dd><code>3889</code></dd></div><div><dt>Varsayılan olarak yüklenir</dt><dd>Evet</dd></div><div><dt>Kapatılabilir</dt><dd>Evet</dd></div><div><dt>Yalnızca Enhanced</dt><dd>Evet</dd></div><div><dt>Archetype</dt><dd><code>m24_1_dlc_int_mod</code></dd></div><div><dt>Yarıçap</dt><dd><code>80</code></dd></div><div><dt>Oyunda kontrol edildi</dt><dd><span class="muted">Henüz oyunda test edilmedi</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">bob74_ipl içinde yok</span></dd></div></dl>

**IPL'ler**

- Her zaman yüklü: <code>m24_1_int_placement_m24_1_g9ec_interior_0_dlc_int_mod_milo_</code>

- Notlar: Not in bob74. Interior of the Enhanced edition only (pack mp2024_01_g9ec). Listing only: no entity set.
- Kaynaklar: <code>S2</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Bottom%20Dollar%20Bounties%20workshop" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
