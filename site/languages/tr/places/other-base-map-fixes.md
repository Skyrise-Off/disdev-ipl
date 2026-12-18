---
title: "Other base map fixes"
parent: "Base game world"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/world.html"
permalink: "/tr/places/other-base-map-fixes.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Other base map fixes

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.fix.misc/1-full.webp' | relative_url }}" alt="Other base map fixes, oyundan ekran görüntüsü" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/world.fix.misc/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.misc/2-card.webp' | relative_url }}" alt="Other base map fixes, görünüm 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/world.fix.misc/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/world.fix.misc/3-card.webp' | relative_url }}" alt="Other base map fixes, görünüm 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>DisDev tarafından alınan oyun ekran görüntüleri. Oyun içeriği © Rockstar Games / Take-Two Interactive. Bu görseller MIT lisansı kapsamında değildir.</figcaption></figure>

<p class="dd-place-sentence">&quot;Base game&quot; güncellemesinin parçası (Base game world).</p>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt> <dd><span class="dd-code"><code>vector3(18.9, -638.72, 19.69)</code><button type="button" class="vcopy" data-copy="vector3(18.9, -638.72, 19.69)" data-done="Kopyalandı" aria-label="Kopyala vector3(18.9, -638.72, 19.69)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Giriş noktası</dt> <dd><span class="dd-code"><code>vector4(18.9, -638.72, 19.69, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(18.9, -638.72, 19.69, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(18.9, -638.72, 19.69, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">henüz kayıtlı değil: bu vector4 heading olarak 0.0 kullanır</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.fix.misc</code><button type="button" class="vcopy" data-copy="world.fix.misc" data-done="Kopyalandı" aria-label="Kopyala world.fix.misc" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Neleri değiştirebilirsiniz {#change}

Burada açıp kapatmaktan başka ayarlanacak bir şey yok.

### Açın veya kapatın

Varsayılan olarak yüklenir: Evet.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.fix.misc', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.fix.misc', false)" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetEnabled('world.fix.misc', false)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['world.fix.misc'] = {
    -- burada seçilecek bir şey yok, yalnızca açık veya kapalı
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
exports['disdev-ipl']:SetEnabled('world.fix.misc', false)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>world</code></dd> </div><div><dt>DLC paketi</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Asgari build</dt> <dd><code>1</code></dd> </div><div><dt>Varsayılan olarak yüklenir</dt> <dd>Evet</dd> </div><div><dt>Kapatılabilir</dt> <dd>Evet</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">kayıtlı değil (bu interior için MLO kontrolü yok)</span></dd> </div><div><dt>Yarıçap</dt> <dd><code>60</code></dd> </div><div><dt>Oyunda kontrol edildi</dt> <dd><span class="muted">Henüz oyunda test edilmedi</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">bob74_ipl tarafından export olmadan yüklenir (gtav/base.lua)</span></dd> </div></dl>

**IPL'ler**

- Her zaman yüklü: <code>v_tunnel_hole</code> <code>Carwash_with_spinners</code> <code>id2_14_during_door</code> <code>id2_14_during1</code> <code>ch1_02_open</code> <code>methtrailer_grp1</code> <code>dt1_21_prop_lift_on</code>

- Notlar: IPLs spread over the map; coords = v_tunnel_hole position (site and debug only).
- Kaynaklar: <code>S1</code> <code>S6:bob74_ipl/gtav/base</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Other%20base%20map%20fixes" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
