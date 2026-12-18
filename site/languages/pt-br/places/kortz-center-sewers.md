---
title: "Kortz Center sewers"
parent: "The Kortz Center Heist"
grand_parent: "Lugares"
nav_exclude: true
nav_url: "/pt-br/interiors/kortz.html"
permalink: "/pt-br/places/kortz-center-sewers.html"
lang: "pt-br"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Kortz Center sewers

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/kortz.interior.sewers/1-full.webp' | relative_url }}" alt="Kortz Center sewers, captura feita no jogo" width="1280" height="720" fetchpriority="high" decoding="async"><div class="dd-place-angles"><a href="{{ '/assets/images/places/kortz.interior.sewers/2-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.sewers/2-card.webp' | relative_url }}" alt="Kortz Center sewers, vista 2" width="640" height="360" loading="lazy" decoding="async"></a><a href="{{ '/assets/images/places/kortz.interior.sewers/3-full.webp' | relative_url }}" target="_blank" rel="noopener"><img src="{{ '/assets/images/places/kortz.interior.sewers/3-card.webp' | relative_url }}" alt="Kortz Center sewers, vista 3" width="640" height="360" loading="lazy" decoding="async"></a></div><figcaption>Capturas do jogo por DisDev. Conteúdo do jogo © Rockstar Games / Take-Two Interactive. Estas imagens não estão sob a licença MIT.</figcaption></figure>

<p class="dd-place-sentence">Faz parte de &quot;The Kortz Center Heist&quot; (The Kortz Center Heist).</p>

<p class="dd-warn-small">Ainda não testado no jogo. Os dados vêm dos arquivos do jogo e do bob74_ipl: teste primeiro em um servidor de testes.</p>

## Onde fica {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordenadas</dt> <dd><span class="dd-code"><code>vector3(2675.3, 5927.8, -65.6)</code><button type="button" class="vcopy" data-copy="vector3(2675.3, 5927.8, -65.6)" data-done="Copiado" aria-label="Copiar vector3(2675.3, 5927.8, -65.6)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ponto de entrada</dt> <dd><span class="dd-code"><code>vector4(2675.3, 5927.8, -65.6, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2675.3, 5927.8, -65.6, 0.0)" data-done="Copiado" aria-label="Copiar vector4(2675.3, 5927.8, -65.6, 0.0)" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">ainda não registrado: este vector4 usa heading 0.0</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>kortz.interior.sewers</code><button type="button" class="vcopy" data-copy="kortz.interior.sewers" data-done="Copiado" aria-label="Copiar kortz.interior.sewers" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## O que você pode mudar {#change}

### Ligar ou desligar

Este lugar sempre faz parte do mapa: não há interruptor para desligá-lo.

Cada botão copia uma linha completa que funciona sozinha (script de servidor, as mesmas escolhas do config.lua). O exemplo completo abaixo reúne tudo.

### Opções

<details markdown="1">
<summary>Opções (20)</summary>

| Opção | Carregado por padrão | Linha para copiar |
|---|---|---|
| Gate 1A | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01a = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 1B | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01b = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 1C | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_01c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2A | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02a = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2B | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02b = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 2C | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_02c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3A | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03a = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3B | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03b = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3C | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3D | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03d = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 3E | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_03e = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4B | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04b = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4C | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 4E | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_04e = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5A | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05a = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5C | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 5E | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_05e = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6C | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06c = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6D | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06d = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Gate 6E | Não | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })" data-done="Copiado" aria-label="Copiar exports['disdev-ipl']:SetStyle('kortz.interior.sewers', { options = { gate_06e = true } })" title="Copiar"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

</details>

## Exemplo completo {#example}

```lua
-- config.lua: suas escolhas, aplicadas a cada inicialização
Config.Interiors['kortz.interior.sewers'] = {
    options = {
        gate_01a = false, -- Gate 1A
        gate_01b = false, -- Gate 1B
        gate_01c = false, -- Gate 1C
        gate_02a = false, -- Gate 2A
        gate_02b = false, -- Gate 2B
        gate_02c = false, -- Gate 2C
        gate_03a = false, -- Gate 3A
        gate_03b = false, -- Gate 3B
        gate_03c = false, -- Gate 3C
        gate_03d = false, -- Gate 3D
        gate_03e = false, -- Gate 3E
        gate_04b = false, -- Gate 4B
        gate_04c = false, -- Gate 4C
        gate_04e = false, -- Gate 4E
        gate_05a = false, -- Gate 5A
        gate_05c = false, -- Gate 5C
        gate_05e = false, -- Gate 5E
        gate_06c = false, -- Gate 6C
        gate_06d = false, -- Gate 6D
        gate_06e = false, -- Gate 6E
    },
}

-- servidor: as mesmas escolhas para todos os jogadores, mantidas após uma reinicialização
local interior = exports['disdev-ipl']:GetInterior('kortz.interior.sewers')

-- cliente: coloque seus próprios objetos quando o interior estiver pronto
exports['disdev-ipl']:OnReady('kortz.interior.sewers', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Detalhes técnicos</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupo</dt> <dd><code>online</code></dd> </div><div><dt>Pacote DLC</dt> <dd><code>mp2026_01</code> <span class="muted">The Kortz Center Heist</span></dd> </div><div><dt>Build mínima</dt> <dd><code>3889</code></dd> </div><div><dt>Carregado por padrão</dt> <dd>Sim</dd> </div><div><dt>Pode ser desativado</dt> <dd>Não <span class="muted">(sempre faz parte do mapa)</span></dd> </div><div><dt>Archetype</dt> <dd><code>m26_1_int_sewers_access</code></dd> </div><div><dt>Raio</dt> <dd><code>120</code></dd> </div><div><dt>Verificado no jogo</dt> <dd><span class="muted">Ainda não testado no jogo</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetKortzSewers</code></dd> </div></dl>

<details markdown="1">
<summary>Opções (20)</summary>

| Opção | Carregado por padrão | Entity sets |
|---|---|---|
| <code>gate_01a</code> | Não | <code>set_gate_01a</code> |
| <code>gate_01b</code> | Não | <code>set_gate_01b</code> |
| <code>gate_01c</code> | Não | <code>set_gate_01c</code> |
| <code>gate_02a</code> | Não | <code>set_gate_02a</code> |
| <code>gate_02b</code> | Não | <code>set_gate_02b</code> |
| <code>gate_02c</code> | Não | <code>set_gate_02c</code> |
| <code>gate_03a</code> | Não | <code>set_gate_03a</code> |
| <code>gate_03b</code> | Não | <code>set_gate_03b</code> |
| <code>gate_03c</code> | Não | <code>set_gate_03c</code> |
| <code>gate_03d</code> | Não | <code>set_gate_03d</code> |
| <code>gate_03e</code> | Não | <code>set_gate_03e</code> |
| <code>gate_04b</code> | Não | <code>set_gate_04b</code> |
| <code>gate_04c</code> | Não | <code>set_gate_04c</code> |
| <code>gate_04e</code> | Não | <code>set_gate_04e</code> |
| <code>gate_05a</code> | Não | <code>set_gate_05a</code> |
| <code>gate_05c</code> | Não | <code>set_gate_05c</code> |
| <code>gate_05e</code> | Não | <code>set_gate_05e</code> |
| <code>gate_06c</code> | Não | <code>set_gate_06c</code> |
| <code>gate_06d</code> | Não | <code>set_gate_06d</code> |
| <code>gate_06e</code> | Não | <code>set_gate_06e</code> |

</details>

- Notas: coords and archetype from freemode (S5: GET_INTERIOR_AT_COORDS_WITH_TYPE). bob74 has no LoadDefault here (no gate applied). Which gates make a sensible default route: to check in game or in S5 (fm_content_kortz_*).
- Fontes: <code>S5:freemode</code> <code>S6:bob74_ipl/dlc_kortz/sewers</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Kortz%20Center%20sewers" target="_blank" rel="noopener">Imagens na GTA Wiki</a>

</details>
