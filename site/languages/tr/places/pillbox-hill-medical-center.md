---
title: "Pillbox Hill Medical Center"
parent: "Base game world"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/world.html"
permalink: "/tr/places/pillbox-hill-medical-center.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Pillbox Hill Medical Center

<figure class="dd-place-photos"><a href="https://gta.fandom.com/wiki/Pillbox_Hill_Medical_Center" target="_blank" rel="noopener" title="Pillbox Hill Medical Center (GTA Wiki)"><img class="dd-hero-photo" src="https://static.wikia.nocookie.net/gtawiki/images/a/a7/PillboxHillMedicalCenter-GTAV.png/revision/latest/scale-to-width-down/960" alt="" width="960" height="540" decoding="async"></a><figcaption>Görsel: GTA Wiki, Pillbox Hill Medical Center maddesi (CC BY-SA 3.0)</figcaption></figure>

<p class="dd-place-sentence">&quot;Base game&quot; güncellemesinin parçası (Base game world).</p>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt> <dd><span class="dd-code"><code>vector3(330.58, -594.55, 44.31)</code><button type="button" class="vcopy" data-copy="vector3(330.58, -594.55, 44.31)" data-done="Kopyalandı" aria-label="Kopyala vector3(330.58, -594.55, 44.31)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Giriş noktası</dt> <dd><span class="dd-code"><code>vector4(330.46, -584.82, 43.32, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(330.46, -584.82, 43.32, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(330.46, -584.82, 43.32, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">oyun dosyalarından alınmış aday nokta, henüz oyunda ölçülmedi</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.hospital.pillbox</code><button type="button" class="vcopy" data-copy="world.hospital.pillbox" data-done="Kopyalandı" aria-label="Kopyala world.hospital.pillbox" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Neleri değiştirebilirsiniz {#change}

### Açın veya kapatın

Varsayılan olarak yüklenir: Evet.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.hospital.pillbox', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.hospital.pillbox', false)" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetEnabled('world.hospital.pillbox', false)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Her düğme tek başına çalışan tam bir satırı kopyalar (sunucu betiği, config.lua ile aynı seçimler). Aşağıdaki tam örnek hepsini bir araya getirir.

### Stil

<div class="dd-values"><span class="dd-value is-default">Normal <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'normal' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'normal' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Repaired<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'fixed' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'fixed' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Destroyed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'destroyed' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'destroyed' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['world.hospital.pillbox'] = {
    style = 'normal', -- Stil: Normal / Repaired / Destroyed
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'normal' })
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>world</code></dd> </div><div><dt>DLC paketi</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Asgari build</dt> <dd><code>1</code></dd> </div><div><dt>Varsayılan olarak yüklenir</dt> <dd>Evet</dd> </div><div><dt>Kapatılabilir</dt> <dd>Evet</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">kayıtlı değil (bu interior için MLO kontrolü yok)</span></dd> </div><div><dt>Yarıçap</dt> <dd><code>100</code></dd> </div><div><dt>Oyunda kontrol edildi</dt> <dd><span class="muted">Henüz oyunda test edilmedi</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetPillboxHospitalObject</code></dd> </div></dl>

**Stiller**

| Stil | IPL'ler |
|---|---|
| <code>normal</code> <span class="dd-tag">varsayılan</span> | <code>rc12b_default</code> |
| <code>fixed</code> | <code>rc12b_fixed</code> |
| <code>destroyed</code> | <code>rc12b_destroyed</code> <code>rc12b_hospitalinterior</code> |

- Notlar: Normal = rc12b_default alone, as the game (GTA Online) and bob74 load it: the closed hospital, its interior only seen through the glass. S5 building_controller (building 75): RC12B_Default, RC12B_Destroyed, RC12B_Fixed are the three exclusive states of the front; RC12B_HospitalInterior (building 76, MLO v_hospital, &quot;Destroyed Pillbox Hospital&quot; in the IPL dump) is the heavily damaged ward Al Di Napoli drives through in Vinewood Souvenirs (S7: open during and just after the mission, boarded up afterwards = Fixed). It belongs to the destroyed style only: loading it with the normal front showed the damaged hospital. A server with its own Pillbox MLO disables this place (no archetype check possible). The hospital doors (entity sets Hospitaldoorsanim / Hospitaldoorsfixed of v_hospital) are not handled.
- Kaynaklar: <code>S1</code> <code>S6:bob74_ipl/gtav/pillbox_hospital</code> <code>S5:building_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Pillbox%20Hill%20Medical%20Center" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
