---
title: "Compound vault (Cayo Perico)"
parent: "Cayo Perico"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/cayoperico.html"
permalink: "/tr/places/compound-vault-cayo-perico.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Compound vault (Cayo Perico)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/cayoperico.vault.main/1-full.webp' | relative_url }}" alt="Compound vault (Cayo Perico), oyundan ekran görüntüsü" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/cayoperico.vault.main/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/2-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), görünüm 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/cayoperico.vault.main/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/cayoperico.vault.main/3-card.webp' | relative_url }}" alt="Compound vault (Cayo Perico), görünüm 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>DisDev tarafından alınan oyun ekran görüntüleri. Oyun içeriği © Rockstar Games / Take-Two Interactive. Bu görseller MIT lisansı kapsamında değildir.</figcaption></figure>

<p class="dd-place-sentence">&quot;The Cayo Perico Heist&quot; güncellemesinin parçası (Cayo Perico).</p>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt> <dd><span class="dd-code"><code>vector3(5000.18, -5743.84, 13.84)</code><button type="button" class="vcopy" data-copy="vector3(5000.18, -5743.84, 13.84)" data-done="Kopyalandı" aria-label="Kopyala vector3(5000.18, -5743.84, 13.84)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Giriş noktası</dt> <dd><span class="dd-code"><code>vector4(5000.18, -5743.84, 13.84, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(5000.18, -5743.84, 13.84, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(5000.18, -5743.84, 13.84, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">henüz kayıtlı değil: bu vector4 heading olarak 0.0 kullanır</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>cayoperico.vault.main</code><button type="button" class="vcopy" data-copy="cayoperico.vault.main" data-done="Kopyalandı" aria-label="Kopyala cayoperico.vault.main" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Neleri değiştirebilirsiniz {#change}

### Açın veya kapatın

Bu mekân her zaman haritanın parçasıdır: kapatmak için bir anahtar yoktur.

Her düğme tek başına çalışan tam bir satırı kopyalar (sunucu betiği, config.lua ile aynı seçimler). Aşağıdaki tam örnek hepsini bir araya getirir.

### Varyantlar

**Primary target**

<div class="dd-values"><span class="dd-value">Tequila bottle<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'tequila' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pearl necklace<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'necklace' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Bearer bonds<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'bonds' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Pink diamond<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'diamond' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Files<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'files' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Panther statue<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = 'panther' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Yok <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('cayoperico.vault.main', { variants = { loot = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['cayoperico.vault.main'] = {
    variants = {
        loot = false, -- Primary target: Tequila bottle / Pearl necklace / Bearer bonds / Pink diamond / Files / Panther statue
    },
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
local interior = exports['disdev-ipl']:GetInterior('cayoperico.vault.main')

-- istemci: interior hazır olunca kendi nesnelerini yerleştir
exports['disdev-ipl']:OnReady('cayoperico.vault.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>cayoperico</code></dd> </div><div><dt>DLC paketi</dt> <dd><code>mpheist4</code> <span class="muted">The Cayo Perico Heist</span></dd> </div><div><dt>Asgari build</dt> <dd><code>2189</code></dd> </div><div><dt>Varsayılan olarak yüklenir</dt> <dd>Evet</dd> </div><div><dt>Kapatılabilir</dt> <dd>Hayır <span class="muted">({ID} ile birlikte gelir)</span></dd> </div><div><dt>Archetype</dt> <dd><code>h4_dlc_island_vault</code></dd> </div><div><dt>Yarıçap</dt> <dd><code>60</code></dd> </div><div><dt>Oyunda kontrol edildi</dt> <dd><span class="muted">Henüz oyunda test edilmedi</span></dd> </div><div><dt>bob74_ipl</dt> <dd><span class="muted">bob74_ipl içinde yok</span></dd> </div></dl>

**Varyantlar**

| Grup | Değerler | Entity set'ler |
|---|---|---|
| <code>loot</code><br><span class="muted">Varsayılan: yok</span> | <code>tequila</code> | <code>tequila_set</code> |
|  | <code>necklace</code> | <code>pearl_necklace_set</code> |
|  | <code>bonds</code> | <code>bonds_set</code> |
|  | <code>diamond</code> | <code>pink_diamond_set</code> |
|  | <code>files</code> | <code>files_set</code> |
|  | <code>panther</code> | <code>panther_set</code> |

- Notlar: Not in bob74. Loaded with the island (cayoperico.island.main, SetIslandEnabled): no IPL of its own. The primary target of the heist in the vault, one at a time (mission content scripts, shared table, interior 22); none by default.
- Kaynaklar: <code>S2</code> <code>S9</code> <code>S5:fm_content_cargo</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Compound%20vault" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
