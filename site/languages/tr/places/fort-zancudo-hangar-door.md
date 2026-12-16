---
title: "Fort Zancudo hangar door"
parent: "Agents of Sabotage"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/sabotage.html"
permalink: "/tr/places/fort-zancudo-hangar-door.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Fort Zancudo hangar door

<div class="dd-place-head"><p class="dd-place-sentence">&quot;Agents of Sabotage&quot; güncellemesinin parçası (Agents of Sabotage).</p></div>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt><dd><span class="dd-code"><code>vector3(-2632.43, 2963.23, 8.5)</code><button type="button" class="vcopy" data-copy="vector3(-2632.43, 2963.23, 8.5)" data-done="Kopyalandı" aria-label="Kopyala vector3(-2632.43, 2963.23, 8.5)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Giriş noktası</dt><dd><span class="dd-code"><code>vector4(-2632.43, 2963.23, 8.5, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-2632.43, 2963.23, 8.5, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(-2632.43, 2963.23, 8.5, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">henüz kayıtlı değil: bu vector4 heading olarak 0.0 kullanır</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>sabotage.world.hangardoor</code><button type="button" class="vcopy" data-copy="sabotage.world.hangardoor" data-done="Kopyalandı" aria-label="Kopyala sabotage.world.hangardoor" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Neleri değiştirebilirsiniz {#change}

Burada açıp kapatmaktan başka ayarlanacak bir şey yok.

### Açın veya kapatın

Varsayılan olarak yüklenir: Evet.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['sabotage.world.hangardoor'] = {
    -- burada seçilecek bir şey yok, yalnızca açık veya kapalı
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
exports['disdev-ipl']:SetEnabled('sabotage.world.hangardoor', false)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt><dd><code>world</code></dd></div><div><dt>DLC paketi</dt><dd><code>mp2024_02</code> <span class="muted">Agents of Sabotage</span></dd></div><div><dt>Asgari build</dt><dd><code>3407</code></dd></div><div><dt>Varsayılan olarak yüklenir</dt><dd>Evet</dd></div><div><dt>Kapatılabilir</dt><dd>Evet</dd></div><div><dt>Archetype</dt><dd><span class="muted">kayıtlı değil (bu interior için MLO kontrolü yok)</span></dd></div><div><dt>Yarıçap</dt><dd><code>60</code></dd></div><div><dt>Oyunda kontrol edildi</dt><dd><span class="muted">Henüz oyunda test edilmedi</span></dd></div><div><dt>bob74_ipl</dt><dd><code>GetAgentsHangarDoor</code></dd></div></dl>

**IPL'ler**

- Her zaman yüklü: <code>m24_2_prop_m42_hangerdoor_02a</code>

- Kaynaklar: <code>S1</code> <code>S6:bob74_ipl/dlc_agents/hangar_door</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Fort%20Zancudo%20hangar%20door" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
