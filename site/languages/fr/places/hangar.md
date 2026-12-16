---
title: "Hangar"
parent: "Hangars"
grand_parent: "Lieux"
nav_exclude: true
nav_url: "/fr/interiors/smuggler.html"
permalink: "/fr/places/hangar.html"
lang: "fr"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Hangar



<p class="dd-place-sentence">Fait partie de « Smuggler’s Run » (Hangars).</p>

<p class="dd-warn-small">Pas encore testé en jeu. Les données viennent des fichiers du jeu et de bob74_ipl : essayez-le d'abord sur un serveur de test.</p>

## Où il se trouve {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonnées</dt> <dd><span class="dd-code"><code>vector3(-1267.0, -3013.135, -49.5)</code><button type="button" class="vcopy" data-copy="vector3(-1267.0, -3013.135, -49.5)" data-done="Copié" aria-label="Copier vector3(-1267.0, -3013.135, -49.5)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Point d'entrée</dt> <dd><span class="dd-code"><code>vector4(-1253.66, -2998.8, -48.49, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(-1253.66, -2998.8, -48.49, 0.0)" data-done="Copié" aria-label="Copier vector4(-1253.66, -2998.8, -48.49, 0.0)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">point candidat tiré des fichiers du jeu, pas encore mesuré en jeu</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>smuggler.hangar.main</code><button type="button" class="vcopy" data-copy="smuggler.hangar.main" data-done="Copié" aria-label="Copier smuggler.hangar.main" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce que vous pouvez changer {#change}

### L'allumer ou l'éteindre

Chargé par défaut : Oui.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Chaque bouton copie une ligne complète qui fonctionne seule (script serveur, mêmes choix que config.lua). L'exemple complet ci-dessous regroupe le tout.

### Teinte

valeur de 0 à 9, par défaut 1

<span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tint = 1 })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

### Groupes de teintes

| Groupe | Valeurs | Ligne à copier |
|---|---|---|
| Motif | valeur de 0 à 9, par défaut 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { decal = 1 } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Grue | valeur de 0 à 9, par défaut 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { crane = 1 } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Zone d’atelier | valeur de 0 à 9, par défaut 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { modarea = 1 } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Chambre | valeur de 0 à 9, par défaut 1 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { bedroom = 1 } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Luminaires | valeur de 0 à 2, par défaut 2 | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { tints = { fakelights = 2 } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

### Variantes

**Sol**

<div class="dd-values"><span class="dd-value is-default">Sobre <span class="dd-tag">par défaut</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'plain' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'plain' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Brut<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'raw' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { floor = 'raw' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Motif**

<div class="dd-values"><span class="dd-value is-default">Motif 1 <span class="dd-tag">par défaut</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal1' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal1' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Motif 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal2' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal2' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Motif 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal3' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal3' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Motif 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal4' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal4' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Motif 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal5' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal5' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Motif 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal6' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal6' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Motif 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal7' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal7' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Motif 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal8' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal8' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Motif 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal9' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { decal = 'decal9' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Bureau**

<div class="dd-values"><span class="dd-value is-default">De base <span class="dd-tag">par défaut</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'basic' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'basic' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Moderne<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'modern' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'modern' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditionnel<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'traditional' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { office = 'traditional' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Chambre**

<div class="dd-values"><span class="dd-value is-default">Moderne <span class="dd-tag">par défaut</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'modern' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'modern' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Traditionnel<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'traditional' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { bedroom = 'traditional' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Stores**

<div class="dd-values"><span class="dd-value is-default">Ouvert <span class="dd-tag">par défaut</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'open' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'open' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Fermé<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'closed' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { blinds = 'closed' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Plafonniers**

<div class="dd-values"><span class="dd-value is-default">Jaune <span class="dd-tag">par défaut</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'yellow' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'yellow' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">B<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'b' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'b' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">C<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'c' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { ceilinglights = 'c' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

**Appliques**

<div class="dd-values"><span class="dd-value is-default">Neutre <span class="dd-tag">par défaut</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'neutral' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'neutral' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 1<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint01' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint01' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 2<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint02' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint02' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 3<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint03' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint03' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 4<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint04' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint04' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 5<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint05' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint05' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 6<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint06' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint06' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 7<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint07' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint07' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 8<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint08' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint08' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Teinte 9<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint09' } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { variants = { walllights = 'tint09' } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

### Options

| Option | Chargé par défaut | Ligne à copier |
|---|---|---|
| Structure | Oui | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { shell = false } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Grue | Oui | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { crane = false } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Zone d’atelier | Oui | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { modarea = false } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Teinte de la chambre | Oui | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { bedroomtint = false } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Luminaires | Oui | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { fakelights = false } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |
| Désordre | Non | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })" data-done="Copié" aria-label="Copier exports['disdev-ipl']:SetStyle('smuggler.hangar.main', { options = { clutter = true } })" title="Copier"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Exemple complet {#example}

```lua
-- config.lua : vos choix, appliqués à chaque démarrage
Config.Interiors['smuggler.hangar.main'] = {
    tint = 1, -- Teinte: 0-9
    tints = {
        decal = 1, -- Motif: 0-9
        crane = 1, -- Grue: 0-9
        modarea = 1, -- Zone d’atelier: 0-9
        bedroom = 1, -- Chambre: 0-9
        fakelights = 2, -- Luminaires: 0-2
    },
    variants = {
        floor = 'plain', -- Sol: Sobre / Brut
        decal = 'decal1', -- Motif: 9 valeurs
        office = 'basic', -- Bureau: De base / Moderne / Traditionnel
        bedroom = 'modern', -- Chambre: Moderne / Traditionnel
        blinds = 'open', -- Stores: Ouvert / Fermé
        ceilinglights = 'yellow', -- Plafonniers: Jaune / B / C
        walllights = 'neutral', -- Appliques: 10 valeurs
    },
    options = {
        shell = true, -- Structure
        crane = true, -- Grue
        modarea = true, -- Zone d’atelier
        bedroomtint = true, -- Teinte de la chambre
        fakelights = true, -- Luminaires
        clutter = false, -- Désordre
    },
}

-- serveur : mêmes choix pour tous les joueurs, conservés après un redémarrage
exports['disdev-ipl']:SetEnabled('smuggler.hangar.main', false)

-- client : placez vos propres objets une fois l'intérieur prêt
exports['disdev-ipl']:OnReady('smuggler.hangar.main', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Détails techniques</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Groupe</dt> <dd><code>online</code></dd> </div><div><dt>Pack DLC</dt> <dd><code>mpsmuggler</code> <span class="muted">Smuggler’s Run</span></dd> </div><div><dt>Build minimum</dt> <dd><code>1604</code></dd> </div><div><dt>Chargé par défaut</dt> <dd>Oui</dd> </div><div><dt>Désactivable</dt> <dd>Oui</dd> </div><div><dt>Archétype</dt> <dd><code>sm_smugdlc_int_01</code></dd> </div><div><dt>Rayon</dt> <dd><code>120</code></dd> </div><div><dt>Vérifié en jeu</dt> <dd><span class="muted">Pas encore testé en jeu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetSmugglerHangarObject</code></dd> </div></dl>

**IPL**

- Toujours chargés: <code>sm_smugdlc_interior_placement_interior_0_smugdlc_int_01_milo_</code>

**Teinte**: <code>set_tint_shell</code> (valeur de 0 à 9, par défaut 1)

**Groupes de teintes**

| Groupe | Entity sets |
|---|---|
| <code>decal</code> | <code>set_floor_decal_1</code> <code>set_floor_decal_2</code> <code>set_floor_decal_3</code> <code>set_floor_decal_4</code> <code>set_floor_decal_5</code> <code>set_floor_decal_6</code> <code>set_floor_decal_7</code> <code>set_floor_decal_8</code> <code>set_floor_decal_9</code> (valeur de 0 à 9, par défaut 1) |
| <code>crane</code> | <code>set_crane_tint</code> (valeur de 0 à 9, par défaut 1) |
| <code>modarea</code> | <code>set_modarea</code> (valeur de 0 à 9, par défaut 1) |
| <code>bedroom</code> | <code>set_bedroom_tint</code> (valeur de 0 à 9, par défaut 1) |
| <code>fakelights</code> | <code>set_lighting_tint_props</code> (valeur de 0 à 2, par défaut 2) |

<details markdown="1">
<summary>Variantes (31)</summary>

| Groupe | Valeurs | Entity sets |
|---|---|---|
| <code>floor</code> | <code>plain</code> <span class="dd-tag">par défaut</span> | <code>set_floor_1</code> |
|  | <code>raw</code> | <code>set_floor_2</code> |
| <code>decal</code> | <code>decal1</code> <span class="dd-tag">par défaut</span> | <code>set_floor_decal_1</code> |
|  | <code>decal2</code> | <code>set_floor_decal_2</code> |
|  | <code>decal3</code> | <code>set_floor_decal_3</code> |
|  | <code>decal4</code> | <code>set_floor_decal_4</code> |
|  | <code>decal5</code> | <code>set_floor_decal_5</code> |
|  | <code>decal6</code> | <code>set_floor_decal_6</code> |
|  | <code>decal7</code> | <code>set_floor_decal_7</code> |
|  | <code>decal8</code> | <code>set_floor_decal_8</code> |
|  | <code>decal9</code> | <code>set_floor_decal_9</code> |
| <code>office</code> | <code>basic</code> <span class="dd-tag">par défaut</span> | <code>set_office_basic</code> |
|  | <code>modern</code> | <code>set_office_modern</code> |
|  | <code>traditional</code> | <code>set_office_traditional</code> |
| <code>bedroom</code> | <code>modern</code> <span class="dd-tag">par défaut</span> | <code>set_bedroom_modern</code> |
|  | <code>traditional</code> | <code>set_bedroom_traditional</code> |
| <code>blinds</code> | <code>open</code> <span class="dd-tag">par défaut</span> | <code>set_bedroom_blinds_open</code> |
|  | <code>closed</code> | <code>set_bedroom_blinds_closed</code> |
| <code>ceilinglights</code> | <code>yellow</code> <span class="dd-tag">par défaut</span> | <code>set_lighting_hangar_a</code> |
|  | <code>b</code> | <code>set_lighting_hangar_b</code> |
|  | <code>c</code> | <code>set_lighting_hangar_c</code> |
| <code>walllights</code> | <code>neutral</code> <span class="dd-tag">par défaut</span> | <code>set_lighting_wall_neutral</code> |
|  | <code>tint01</code> | <code>set_lighting_wall_tint01</code> |
|  | <code>tint02</code> | <code>set_lighting_wall_tint02</code> |
|  | <code>tint03</code> | <code>set_lighting_wall_tint03</code> |
|  | <code>tint04</code> | <code>set_lighting_wall_tint04</code> |
|  | <code>tint05</code> | <code>set_lighting_wall_tint05</code> |
|  | <code>tint06</code> | <code>set_lighting_wall_tint06</code> |
|  | <code>tint07</code> | <code>set_lighting_wall_tint07</code> |
|  | <code>tint08</code> | <code>set_lighting_wall_tint08</code> |
|  | <code>tint09</code> | <code>set_lighting_wall_tint09</code> |

</details>

**Options**

| Option | Chargé par défaut | Entity sets |
|---|---|---|
| <code>shell</code> | Oui | <code>set_tint_shell</code> |
| <code>crane</code> | Oui | <code>set_crane_tint</code> |
| <code>modarea</code> | Oui | <code>set_modarea</code> |
| <code>bedroomtint</code> | Oui | <code>set_bedroom_tint</code> |
| <code>fakelights</code> | Oui | <code>set_lighting_tint_props</code> |
| <code>clutter</code> | Non | <code>set_bedroom_clutter</code> |

- Notes: Shell tint default not recorded from bob74 (1 used). Which floor set is 'plain' to check in game.
- Sources: <code>S2</code> <code>S6:bob74_ipl/dlc_smuggler/hangar</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Aircraft%20hangar" target="_blank" rel="noopener">Images sur le GTA Wiki</a>

</details>
