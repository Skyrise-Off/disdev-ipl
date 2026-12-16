---
title: "Arena Workshop"
parent: "Arena War"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/arena.html"
permalink: "/tr/places/arena-workshop.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Arena Workshop

<div class="dd-place-head"><p class="dd-place-sentence">&quot;Arena War&quot; güncellemesinin parçası (Arena War).</p></div>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt><dd><span class="dd-code"><code>vector3(205.0, 5180.0, -90.0)</code><button type="button" class="vcopy" data-copy="vector3(205.0, 5180.0, -90.0)" data-done="Kopyalandı" aria-label="Kopyala vector3(205.0, 5180.0, -90.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div><div><dt>Giriş noktası</dt><dd><span class="dd-code"><code>vector4(205.0, 5180.0, -90.0, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(205.0, 5180.0, -90.0, 0.0)" data-done="Kopyalandı" aria-label="Kopyala vector4(205.0, 5180.0, -90.0, 0.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">henüz kayıtlı değil: bu vector4 heading olarak 0.0 kullanır</span></dd></div><div><dt>ID</dt><dd><span class="dd-code"><code>arena.workshop.main</code><button type="button" class="vcopy" data-copy="arena.workshop.main" data-done="Kopyalandı" aria-label="Kopyala arena.workshop.main" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd></div></dl>

## Neleri değiştirebilirsiniz {#change}

### Açın veya kapatın

Varsayılan olarak yüklenir: Evet.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetEnabled('arena.workshop.main', false)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Aşağıdaki her satır bir seçimdir. Onu `config.lua` içindeki `Config.Interiors['id'] = { }` süslü parantezlerinin arasına koyun; tam örnek hepsini bir araya getirir.

### Stil

<div class="dd-values"><span class="dd-value is-default">Style 1 <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="style = 'style01'" data-done="Kopyalandı" aria-label="Kopyala style = 'style01'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="style = 'style02'" data-done="Kopyalandı" aria-label="Kopyala style = 'style02'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="style = 'style03'" data-done="Kopyalandı" aria-label="Kopyala style = 'style03'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="style = 'style04'" data-done="Kopyalandı" aria-label="Kopyala style = 'style04'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="style = 'style05'" data-done="Kopyalandı" aria-label="Kopyala style = 'style05'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="style = 'style06'" data-done="Kopyalandı" aria-label="Kopyala style = 'style06'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="style = 'style07'" data-done="Kopyalandı" aria-label="Kopyala style = 'style07'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="style = 'style08'" data-done="Kopyalandı" aria-label="Kopyala style = 'style08'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 9<button type="button" class="vcopy" data-copy="style = 'style09'" data-done="Kopyalandı" aria-label="Kopyala style = 'style09'" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Renk tonu

değer 1 ile 9 arası, varsayılan 1

<span class="dd-code"><code>tint = 1</code><button type="button" class="vcopy" data-copy="tint = 1" data-done="Kopyalandı" aria-label="Kopyala tint = 1" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Varyantlar

**Workshop**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="variants = { booth = 'standard' }" data-done="Kopyalandı" aria-label="Kopyala variants = { booth = 'standard' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Benny’s<button type="button" class="vcopy" data-copy="variants = { booth = 'benny' }" data-done="Kopyalandı" aria-label="Kopyala variants = { booth = 'benny' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Weapons<button type="button" class="vcopy" data-copy="variants = { booth = 'weapons' }" data-done="Kopyalandı" aria-label="Kopyala variants = { booth = 'weapons' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Benny’s and weapons<button type="button" class="vcopy" data-copy="variants = { booth = 'combo' }" data-done="Kopyalandı" aria-label="Kopyala variants = { booth = 'combo' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Crowd**

<div class="dd-values"><span class="dd-value">Yes<button type="button" class="vcopy" data-copy="variants = { crowd = 'on' }" data-done="Kopyalandı" aria-label="Kopyala variants = { crowd = 'on' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">No <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="variants = { crowd = 'off' }" data-done="Kopyalandı" aria-label="Kopyala variants = { crowd = 'off' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Office**

<div class="dd-values"><span class="dd-value is-default">Standard <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="variants = { office = 'standard' }" data-done="Kopyalandı" aria-label="Kopyala variants = { office = 'standard' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Industrial<button type="button" class="vcopy" data-copy="variants = { office = 'industrial' }" data-done="Kopyalandı" aria-label="Kopyala variants = { office = 'industrial' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">High-tech<button type="button" class="vcopy" data-copy="variants = { office = 'hitech' }" data-done="Kopyalandı" aria-label="Kopyala variants = { office = 'hitech' }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Seçenekler

<details markdown="1">
<summary>Seçenekler (32)</summary>

| Seçenek | Varsayılan olarak yüklenir | Kopyalanacak satır |
|---|---|---|
| Bedroom closed | Evet | <span class="dd-code"><code>options = { bedroomblocker = false }</code><button type="button" class="vcopy" data-copy="options = { bedroomblocker = false }" data-done="Kopyalandı" aria-label="Kopyala options = { bedroomblocker = false }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 1 | Hayır | <span class="dd-code"><code>options = { construction_01 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_01 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { construction_01 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 2 | Hayır | <span class="dd-code"><code>options = { construction_02 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_02 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { construction_02 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Construction stage 3 | Hayır | <span class="dd-code"><code>options = { construction_03 = true }</code><button type="button" class="vcopy" data-copy="options = { construction_03 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { construction_03 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| RC Bandito station | Hayır | <span class="dd-code"><code>options = { bandito_rc = true }</code><button type="button" class="vcopy" data-copy="options = { bandito_rc = true }" data-done="Kopyalandı" aria-label="Kopyala options = { bandito_rc = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Christmas | Hayır | <span class="dd-code"><code>options = { xmas = true }</code><button type="button" class="vcopy" data-copy="options = { xmas = true }" data-done="Kopyalandı" aria-label="Kopyala options = { xmas = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket01 | Hayır | <span class="dd-code"><code>options = { trinket01 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket01 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trinket01 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket02 | Hayır | <span class="dd-code"><code>options = { trinket02 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket02 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trinket02 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket03 | Hayır | <span class="dd-code"><code>options = { trinket03 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket03 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trinket03 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket04 | Hayır | <span class="dd-code"><code>options = { trinket04 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket04 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trinket04 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket06 | Hayır | <span class="dd-code"><code>options = { trinket06 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket06 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trinket06 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trinket07 | Hayır | <span class="dd-code"><code>options = { trinket07 = true }</code><button type="button" class="vcopy" data-copy="options = { trinket07 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trinket07 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy01 | Hayır | <span class="dd-code"><code>options = { trophy01 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy01 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy01 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy02 | Hayır | <span class="dd-code"><code>options = { trophy02 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy02 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy02 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy03 | Hayır | <span class="dd-code"><code>options = { trophy03 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy03 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy03 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy04 | Hayır | <span class="dd-code"><code>options = { trophy04 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy04 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy04 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy05 | Hayır | <span class="dd-code"><code>options = { trophy05 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy05 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy05 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy06 | Hayır | <span class="dd-code"><code>options = { trophy06 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy06 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy06 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy07 | Hayır | <span class="dd-code"><code>options = { trophy07 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy07 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy07 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy08 | Hayır | <span class="dd-code"><code>options = { trophy08 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy08 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy08 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy09 | Hayır | <span class="dd-code"><code>options = { trophy09 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy09 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy09 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy10 | Hayır | <span class="dd-code"><code>options = { trophy10 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy10 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy10 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy11 | Hayır | <span class="dd-code"><code>options = { trophy11 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy11 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy11 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy12 | Hayır | <span class="dd-code"><code>options = { trophy12 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy12 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy12 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy13 | Hayır | <span class="dd-code"><code>options = { trophy13 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy13 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy13 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy14 | Hayır | <span class="dd-code"><code>options = { trophy14 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy14 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy14 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy15 | Hayır | <span class="dd-code"><code>options = { trophy15 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy15 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy15 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy16 | Hayır | <span class="dd-code"><code>options = { trophy16 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy16 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy16 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy17 | Hayır | <span class="dd-code"><code>options = { trophy17 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy17 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy17 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy18 | Hayır | <span class="dd-code"><code>options = { trophy18 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy18 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy18 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy19 | Hayır | <span class="dd-code"><code>options = { trophy19 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy19 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy19 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| trophy20 | Hayır | <span class="dd-code"><code>options = { trophy20 = true }</code><button type="button" class="vcopy" data-copy="options = { trophy20 = true }" data-done="Kopyalandı" aria-label="Kopyala options = { trophy20 = true }" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['arena.workshop.main'] = {
    style = 'style01', -- Stil: Style 1 / Style 2 / Style 3 / Style 4 / Style 5 / Style 6 / Style 7 / Style 8 / Style 9
    tint = 1, -- Renk tonu: 1-9
    variants = {
        booth = 'standard', -- Workshop: Standard / Benny’s / Weapons / Benny’s and weapons
        crowd = 'off', -- Crowd: Yes / No
        office = 'standard', -- Office: Standard / Industrial / High-tech
    },
    options = {
        bedroomblocker = true, -- Bedroom closed
        construction_01 = false, -- Construction stage 1
        construction_02 = false, -- Construction stage 2
        construction_03 = false, -- Construction stage 3
        bandito_rc = false, -- RC Bandito station
        xmas = false, -- Christmas
        trinket01 = false, -- trinket01
        trinket02 = false, -- trinket02
        trinket03 = false, -- trinket03
        trinket04 = false, -- trinket04
        trinket06 = false, -- trinket06
        trinket07 = false, -- trinket07
        trophy01 = false, -- trophy01
        trophy02 = false, -- trophy02
        trophy03 = false, -- trophy03
        trophy04 = false, -- trophy04
        trophy05 = false, -- trophy05
        trophy06 = false, -- trophy06
        trophy07 = false, -- trophy07
        trophy08 = false, -- trophy08
        trophy09 = false, -- trophy09
        trophy10 = false, -- trophy10
        trophy11 = false, -- trophy11
        trophy12 = false, -- trophy12
        trophy13 = false, -- trophy13
        trophy14 = false, -- trophy14
        trophy15 = false, -- trophy15
        trophy16 = false, -- trophy16
        trophy17 = false, -- trophy17
        trophy18 = false, -- trophy18
        trophy19 = false, -- trophy19
        trophy20 = false, -- trophy20
    },
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
exports['disdev-ipl']:SetStyle('arena.workshop.main', { style = 'style01' })

-- istemci: interior hazır olunca kendi nesnelerini yerleştir
exports['disdev-ipl']:OnReady('arena.workshop.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt><dd><code>online</code></dd></div><div><dt>DLC paketi</dt><dd><code>mpchristmas2018</code> <span class="muted">Arena War</span></dd></div><div><dt>Asgari build</dt><dd><code>1604</code></dd></div><div><dt>Varsayılan olarak yüklenir</dt><dd>Evet</dd></div><div><dt>Kapatılabilir</dt><dd>Evet</dd></div><div><dt>Archetype</dt><dd><code>xs_x18_int_mod</code></dd></div><div><dt>Yarıçap</dt><dd><code>120</code></dd></div><div><dt>Oyunda kontrol edildi</dt><dd><span class="muted">Henüz oyunda test edilmedi</span></dd></div><div><dt>bob74_ipl</dt><dd><span class="muted">bob74_ipl içinde yok</span></dd></div></dl>

**IPL'ler**

- Her zaman yüklü: <code>xs_arena_interior_mod</code>

**Stiller**

| Stil | Entity set'ler |
|---|---|
| <code>style01</code> <span class="dd-tag">varsayılan</span> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_01</code> |
| <code>style02</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_02</code> |
| <code>style03</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_03</code> |
| <code>style04</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_04</code> |
| <code>style05</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_05</code> |
| <code>style06</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_06</code> |
| <code>style07</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_07</code> |
| <code>style08</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_08</code> |
| <code>style09</code> | <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Mod1_Style_09</code> |

**Renk tonu**: <code>Set_Int_MOD_SHELL_DEF</code> <code>Set_Int_MOD_BOOTH_DEF</code> <code>Set_Int_MOD_BOOTH_BEN</code> <code>Set_Int_MOD_BOOTH_WP</code> <code>Set_Int_MOD_BOOTH_COMBO</code> <code>SET_OFFICE_STANDARD</code> <code>SET_OFFICE_INDUSTRIAL</code> <code>SET_OFFICE_HITECH</code> <code>Set_Mod1_Style_01</code> <code>Set_Mod1_Style_02</code> <code>Set_Mod1_Style_03</code> <code>Set_Mod1_Style_04</code> <code>Set_Mod1_Style_05</code> <code>Set_Mod1_Style_06</code> <code>Set_Mod1_Style_07</code> <code>Set_Mod1_Style_08</code> <code>Set_Mod1_Style_09</code> (değer 1 ile 9 arası, varsayılan 1)

**Varyantlar**

| Grup | Değerler | Entity set'ler |
|---|---|---|
| <code>booth</code> | <code>standard</code> <span class="dd-tag">varsayılan</span> | <code>Set_Int_MOD_BOOTH_DEF</code> |
|  | <code>benny</code> | <code>Set_Int_MOD_BOOTH_BEN</code> |
|  | <code>weapons</code> | <code>Set_Int_MOD_BOOTH_WP</code> |
|  | <code>combo</code> | <code>Set_Int_MOD_BOOTH_COMBO</code> |
| <code>crowd</code> | <code>on</code> | <code>set_arena_peds</code> |
|  | <code>off</code> <span class="dd-tag">varsayılan</span> | <code>set_arena_no peds</code> |
| <code>office</code> | <code>standard</code> <span class="dd-tag">varsayılan</span> | <code>SET_OFFICE_STANDARD</code> |
|  | <code>industrial</code> | <code>SET_OFFICE_INDUSTRIAL</code> |
|  | <code>hitech</code> | <code>SET_OFFICE_HITECH</code> |

<details markdown="1">
<summary>Seçenekler (32)</summary>

| Seçenek | Varsayılan olarak yüklenir | Entity set'ler |
|---|---|---|
| <code>bedroomblocker</code> | Evet | <code>Set_Int_MOD_BEDROOM_BLOCKER</code> |
| <code>construction_01</code> | Hayır | <code>Set_Int_MOD_CONSTRUCTION_01</code> |
| <code>construction_02</code> | Hayır | <code>Set_Int_MOD_CONSTRUCTION_02</code> |
| <code>construction_03</code> | Hayır | <code>Set_Int_MOD_CONSTRUCTION_03</code> |
| <code>bandito_rc</code> | Hayır | <code>SET_BANDITO_RC</code> |
| <code>xmas</code> | Hayır | <code>SET_XMAS_DECORATIONS</code> |
| <code>trinket01</code> | Hayır | <code>SET_OFFICE_TRINKET_01</code> |
| <code>trinket02</code> | Hayır | <code>SET_OFFICE_TRINKET_02</code> |
| <code>trinket03</code> | Hayır | <code>SET_OFFICE_TRINKET_03</code> |
| <code>trinket04</code> | Hayır | <code>SET_OFFICE_TRINKET_04</code> |
| <code>trinket06</code> | Hayır | <code>SET_OFFICE_TRINKET_06</code> |
| <code>trinket07</code> | Hayır | <code>SET_OFFICE_TRINKET_07</code> |
| <code>trophy01</code> | Hayır | <code>Set_Int_MOD_TROPHY_CAREER</code> |
| <code>trophy02</code> | Hayır | <code>Set_Int_MOD_TROPHY_SCORE</code> |
| <code>trophy03</code> | Hayır | <code>Set_Int_MOD_TROPHY_WAGEWORKER</code> |
| <code>trophy04</code> | Hayır | <code>Set_Int_MOD_TROPHY_TIME_SERVED</code> |
| <code>trophy05</code> | Hayır | <code>Set_Int_MOD_TROPHY_GOT_ONE</code> |
| <code>trophy06</code> | Hayır | <code>Set_Int_MOD_TROPHY_OUTTA_HERE</code> |
| <code>trophy07</code> | Hayır | <code>Set_Int_MOD_TROPHY_SHUNT</code> |
| <code>trophy08</code> | Hayır | <code>Set_Int_MOD_TROPHY_BOBBY</code> |
| <code>trophy09</code> | Hayır | <code>Set_Int_MOD_TROPHY_KILLED</code> |
| <code>trophy10</code> | Hayır | <code>Set_Int_MOD_TROPHY_CROWD</code> |
| <code>trophy11</code> | Hayır | <code>Set_Int_MOD_TROPHY_DUCK</code> |
| <code>trophy12</code> | Hayır | <code>Set_Int_MOD_TROPHY_BANDITO</code> |
| <code>trophy13</code> | Hayır | <code>Set_Int_MOD_TROPHY_SPINNER</code> |
| <code>trophy14</code> | Hayır | <code>Set_Int_MOD_TROPHY_LENS</code> |
| <code>trophy15</code> | Hayır | <code>Set_Int_MOD_TROPHY_WAR</code> |
| <code>trophy16</code> | Hayır | <code>Set_Int_MOD_TROPHY_UNSTOPPABLE</code> |
| <code>trophy17</code> | Hayır | <code>Set_Int_MOD_TROPHY_CONTACT</code> |
| <code>trophy18</code> | Hayır | <code>Set_Int_MOD_TROPHY_TOWER</code> |
| <code>trophy19</code> | Hayır | <code>Set_Int_MOD_TROPHY_STEP</code> |
| <code>trophy20</code> | Hayır | <code>Set_Int_MOD_TROPHY_PEGASUS</code> |

</details>

- Notlar: Not in bob74. S5 (am_mp_arena_garage, level 0 = xs_x18_int_mod): the shell set is always on, then one booth (default, Benny, weapons or both upgrades), the bedroom blocker without the bedroom upgrade, an office when bought (on by default here: without it the office level is bare), one of nine styles (Set_Mod1_Style_01..09), and set_arena_peds or &quot;set_arena_no peds&quot; (the game always activates one of them). The game always tints the shell, booth, office and style with the colour chosen on arenawar.tv (1 to 9, 1 when none) and never leaves them at 0, so the tint is 1 to 9 here (tint 0 is the likely cause of the untextured office seen in game on 14/12). Choices mirror the arenawar.tv upgrades (S8): booth (mechanic, Benny's, weapons), office, personal quarters (bedroom blocker off), style and colour. Extras (S5 am_mp_arena_garage): the RC Bandito station, the Christmas decorations, six office trinkets (05 does not exist) and the 20 career trophies (Set_Int_MOD_TROPHY_*, in the order of the game table), each shown when won. Unknown: set_bench_clutter, one hash-only set.
- Kaynaklar: <code>S1</code> <code>S2</code> <code>S5:am_mp_arena_garage</code> <code>S8:arenawar.tv</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Arena%20workshop" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
