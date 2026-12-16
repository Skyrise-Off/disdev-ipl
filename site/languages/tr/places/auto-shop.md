---
title: "Auto Shop"
parent: "Los Santos Tuners"
grand_parent: "Mekânlar"
nav_exclude: true
nav_url: "/tr/interiors/tuner.html"
permalink: "/tr/places/auto-shop.html"
lang: "tr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Auto Shop



<p class="dd-place-sentence">&quot;Los Santos Tuners&quot; güncellemesinin parçası (Los Santos Tuners).</p>

<p class="dd-warn-small">Oyunda henüz test edilmedi. Veriler oyun dosyalarından ve bob74_ipl'den gelir: önce bir test sunucusunda deneyin.</p>

## Nerede {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinatlar</dt> <dd><span class="dd-code"><code>vector3(-1350.0, 160.0, -100.0)</code><button type="button" class="vcopy" data-copy="vector3(-1350.0, 160.0, -100.0)" data-done="Kopyalandı" aria-label="Kopyala vector3(-1350.0, 160.0, -100.0)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Giriş noktası</dt> <dd><span class="dd-code"><code>vector4(-1357.85, 165.96, -99.03, 184.9)</code><button type="button" class="vcopy" data-copy="vector4(-1357.85, 165.96, -99.03, 184.9)" data-done="Kopyalandı" aria-label="Kopyala vector4(-1357.85, 165.96, -99.03, 184.9)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">oyun dosyalarından alınmış aday nokta, henüz oyunda ölçülmedi</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>tuner.autoshop.main</code><button type="button" class="vcopy" data-copy="tuner.autoshop.main" data-done="Kopyalandı" aria-label="Kopyala tuner.autoshop.main" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Neleri değiştirebilirsiniz {#change}

### Açın veya kapatın

Varsayılan olarak yüklenir: Evet.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetEnabled('tuner.autoshop.main', false)" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Her düğme tek başına çalışan tam bir satırı kopyalar (sunucu betiği, config.lua ile aynı seçimler). Aşağıdaki tam örnek hepsini bir araya getirir.

### Stil

<div class="dd-values"><span class="dd-value">Style 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style1' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style1' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style2' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style2' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style3' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style3' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style4' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style4' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style5' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style5' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style6' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style6' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style7' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style7' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Style 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style8' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style8' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value is-default">Style 9 <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Varyantlar

**Car lift**

<div class="dd-values"><span class="dd-value is-default">Default <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'default' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'default' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Cutscene<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'cutscene' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'cutscene' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Purchase<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'purchase' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { carlift = 'purchase' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bedroom**

<div class="dd-values"><span class="dd-value is-default">Furnished <span class="dd-tag">varsayılan</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'furnished' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'furnished' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Empty<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'empty' } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { variants = { bedroom = 'empty' } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Seçenekler

<details markdown="1">
<summary>Seçenekler (22)</summary>

| Seçenek | Varsayılan olarak yüklenir | Kopyalanacak satır |
|---|---|---|
| Bombs | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { bombs = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Boxes | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { boxclutter = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cabinets | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cabinets = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chalkboard | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { chalkboard = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Container | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { container = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Cut seats | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { cutseats = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Default table | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { deftable = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Drive | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { drive = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| ECU | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { ecu = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| IAA files | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { iaa = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Jammers | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { jammers = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Laptop | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { laptop = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Light box | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { lightbox = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Meth lab equipment | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { methlab = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| License plate | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { plate = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Scope | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { scope = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Table | Hayır | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { table = true } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Thermal charges | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { thermal = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Tints | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { tints = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Train | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { train = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Virus | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { virus = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Exterior | Evet | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })" data-done="Kopyalandı" aria-label="Kopyala exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { options = { exteriors = false } })" title="Kopyala"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Tam örnek {#example}

```lua
-- config.lua: seçimleriniz, her başlangıçta uygulanır
Config.Interiors['tuner.autoshop.main'] = {
    style = 'style9', -- Stil: 9 değerler
    variants = {
        carlift = 'default', -- Car lift: Default / Cutscene / Purchase
        bedroom = 'furnished', -- Bedroom: Furnished / Empty
    },
    options = {
        bombs = true, -- Bombs
        boxclutter = false, -- Boxes
        cabinets = false, -- Cabinets
        chalkboard = false, -- Chalkboard
        container = false, -- Container
        cutseats = false, -- Cut seats
        deftable = false, -- Default table
        drive = true, -- Drive
        ecu = true, -- ECU
        iaa = true, -- IAA files
        jammers = true, -- Jammers
        laptop = true, -- Laptop
        lightbox = true, -- Light box
        methlab = false, -- Meth lab equipment
        plate = true, -- License plate
        scope = true, -- Scope
        table = false, -- Table
        thermal = true, -- Thermal charges
        tints = true, -- Tints
        train = true, -- Train
        virus = true, -- Virus
        exteriors = true, -- Exterior
    },
}

-- sunucu: her oyuncu için aynı seçimler, yeniden başlatmadan sonra korunur
exports['disdev-ipl']:SetStyle('tuner.autoshop.main', { style = 'style9' })

-- istemci: interior hazır olunca kendi nesnelerini yerleştir
exports['disdev-ipl']:OnReady('tuner.autoshop.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Teknik ayrıntılar</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>online</code></dd> </div><div><dt>DLC paketi</dt> <dd><code>mptuner</code> <span class="muted">Los Santos Tuners</span></dd> </div><div><dt>Asgari build</dt> <dd><code>2372</code></dd> </div><div><dt>Varsayılan olarak yüklenir</dt> <dd>Evet</dd> </div><div><dt>Kapatılabilir</dt> <dd>Evet</dd> </div><div><dt>Archetype</dt> <dd><code>tr_tuner_mod_garage</code></dd> </div><div><dt>Yarıçap</dt> <dd><code>80</code></dd> </div><div><dt>Oyunda kontrol edildi</dt> <dd><span class="muted">Henüz oyunda test edilmedi</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetTunerGarageObject</code></dd> </div></dl>

**IPL'ler**

- Oyunun yüklediği oda (kapatılınca kaldırılır): <code>tr_int_placement_tr_interior_0_tuner_mod_garage_milo_</code>

**Stiller**

| Stil | Entity set'ler |
|---|---|
| <code>style1</code> | <code>entity_set_style_1</code> |
| <code>style2</code> | <code>entity_set_style_2</code> |
| <code>style3</code> | <code>entity_set_style_3</code> |
| <code>style4</code> | <code>entity_set_style_4</code> |
| <code>style5</code> | <code>entity_set_style_5</code> |
| <code>style6</code> | <code>entity_set_style_6</code> |
| <code>style7</code> | <code>entity_set_style_7</code> |
| <code>style8</code> | <code>entity_set_style_8</code> |
| <code>style9</code> <span class="dd-tag">varsayılan</span> | <code>entity_set_style_9</code> |

**Varyantlar**

| Grup | Değerler | Entity set'ler |
|---|---|---|
| <code>carlift</code> | <code>default</code> <span class="dd-tag">varsayılan</span> | <code>entity_set_car_lift_default</code> |
|  | <code>cutscene</code> | <code>entity_set_car_lift_cutscene</code> |
|  | <code>purchase</code> | <code>entity_set_car_lift_purchase</code> |
| <code>bedroom</code> | <code>furnished</code> <span class="dd-tag">varsayılan</span> | <code>entity_set_bedroom</code> |
|  | <code>empty</code> | <code>entity_set_bedroom_empty</code> |

<details markdown="1">
<summary>Seçenekler (22)</summary>

| Seçenek | Varsayılan olarak yüklenir | Entity set'ler |
|---|---|---|
| <code>bombs</code> | Evet | <code>entity_set_bombs</code> |
| <code>boxclutter</code> | Hayır | <code>entity_set_box_clutter</code> |
| <code>cabinets</code> | Hayır | <code>entity_set_cabinets</code> |
| <code>chalkboard</code> | Hayır | <code>entity_set_chalkboard</code> |
| <code>container</code> | Hayır | <code>entity_set_container</code> |
| <code>cutseats</code> | Hayır | <code>entity_set_cut_seats</code> |
| <code>deftable</code> | Hayır | <code>entity_set_def_table</code> |
| <code>drive</code> | Evet | <code>entity_set_drive</code> |
| <code>ecu</code> | Evet | <code>entity_set_ecu</code> |
| <code>iaa</code> | Evet | <code>entity_set_IAA</code> |
| <code>jammers</code> | Evet | <code>entity_set_jammers</code> |
| <code>laptop</code> | Evet | <code>entity_set_laptop</code> |
| <code>lightbox</code> | Evet | <code>entity_set_lightbox</code> |
| <code>methlab</code> | Hayır | <code>entity_set_methLab</code> |
| <code>plate</code> | Evet | <code>entity_set_plate</code> |
| <code>scope</code> | Evet | <code>entity_set_scope</code> |
| <code>table</code> | Hayır | <code>entity_set_table</code> |
| <code>thermal</code> | Evet | <code>entity_set_thermal</code> |
| <code>tints</code> | Evet | <code>entity_set_tints</code> |
| <code>train</code> | Evet | <code>entity_set_train</code> |
| <code>virus</code> | Evet | <code>entity_set_virus</code> |
| <code>exteriors</code> | Evet | IPL'ler: <code>tr_tuner_shop_burton</code> <code>tr_tuner_shop_mesa</code> <code>tr_tuner_shop_mission</code> <code>tr_tuner_shop_rancho</code> <code>tr_tuner_shop_strawberry</code> |

</details>

- Notlar: bob74 enables the three car lift sets together (bug); here one at a time.
- Kaynaklar: <code>S2</code> <code>S1</code> <code>S6:bob74_ipl/dlc_tuner/garage</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Auto%20shop" target="_blank" rel="noopener">GTA Wiki'deki görseller</a>

</details>
