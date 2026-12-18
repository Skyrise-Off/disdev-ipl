---
title: "Pillbox Hill Medical Center"
parent: "Base game world"
grand_parent: "Platser"
nav_exclude: true
nav_url: "/sv/interiors/world.html"
permalink: "/sv/places/pillbox-hill-medical-center.html"
lang: "sv"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Pillbox Hill Medical Center

<figure class="dd-place-photos"><a href="https://gta.fandom.com/wiki/Pillbox_Hill_Medical_Center" target="_blank" rel="noopener" title="Pillbox Hill Medical Center (GTA Wiki)"><img class="dd-hero-photo" src="https://static.wikia.nocookie.net/gtawiki/images/a/a7/PillboxHillMedicalCenter-GTAV.png/revision/latest/scale-to-width-down/960" alt="" width="960" height="540" decoding="async"></a><figcaption>Bild: GTA Wiki, artikeln Pillbox Hill Medical Center (CC BY-SA 3.0)</figcaption></figure>

<p class="dd-place-sentence">Del av ”Base game” (Base game world).</p>

<p class="dd-warn-small">Inte testad i spelet ännu. Uppgifterna kommer från spelfilerna och från bob74_ipl: prova först på en testserver.</p>

## Var den finns {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Koordinater</dt> <dd><span class="dd-code"><code>vector3(330.58, -594.55, 44.31)</code><button type="button" class="vcopy" data-copy="vector3(330.58, -594.55, 44.31)" data-done="Kopierat" aria-label="Kopiera vector3(330.58, -594.55, 44.31)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Ingångspunkt</dt> <dd><span class="dd-code"><code>vector4(330.46, -584.82, 43.32, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(330.46, -584.82, 43.32, 0.0)" data-done="Kopierat" aria-label="Kopiera vector4(330.46, -584.82, 43.32, 0.0)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">kandidatpunkt från spelfilerna, ännu inte uppmätt i spelet</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.hospital.pillbox</code><button type="button" class="vcopy" data-copy="world.hospital.pillbox" data-done="Kopierat" aria-label="Kopiera world.hospital.pillbox" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Vad du kan ändra {#change}

### Slå på eller av

Laddas som standard: Ja.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.hospital.pillbox', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.hospital.pillbox', false)" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetEnabled('world.hospital.pillbox', false)" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Varje knapp kopierar en komplett rad som fungerar för sig (serverskript, samma val som i config.lua). Det fullständiga exemplet nedan samlar allt.

### Stil

<div class="dd-values"><span class="dd-value is-default">Normal <span class="dd-tag">standard</span><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'normal' })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'normal' })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Repaired<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'fixed' })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'fixed' })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><span class="dd-value">Destroyed<button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'destroyed' })" data-done="Kopierat" aria-label="Kopiera exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'destroyed' })" title="Kopiera"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></div>

## Fullständigt exempel {#example}

```lua
-- config.lua: dina val, tillämpade vid varje start
Config.Interiors['world.hospital.pillbox'] = {
    style = 'normal', -- Stil: Normal / Repaired / Destroyed
}

-- server: samma val för alla spelare, behålls efter en omstart
exports['disdev-ipl']:SetStyle('world.hospital.pillbox', { style = 'normal' })
```

<details class="dd-tech" markdown="1">
<summary>Tekniska detaljer</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grupp</dt> <dd><code>world</code></dd> </div><div><dt>DLC-paket</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Lägsta build</dt> <dd><code>1</code></dd> </div><div><dt>Laddas som standard</dt> <dd>Ja</dd> </div><div><dt>Kan stängas av</dt> <dd>Ja</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">inte registrerad (ingen MLO-kontroll för den här interiören)</span></dd> </div><div><dt>Radie</dt> <dd><code>100</code></dd> </div><div><dt>Kontrollerad i spelet</dt> <dd><span class="muted">Inte testad i spelet ännu</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetPillboxHospitalObject</code></dd> </div></dl>

**Stilar**

| Stil | IPL:er |
|---|---|
| <code>normal</code> <span class="dd-tag">standard</span> | <code>rc12b_default</code> |
| <code>fixed</code> | <code>rc12b_fixed</code> |
| <code>destroyed</code> | <code>rc12b_destroyed</code> <code>rc12b_hospitalinterior</code> |

- Anteckningar: Normal = rc12b_default alone, as the game (GTA Online) and bob74 load it: the closed hospital, its interior only seen through the glass. S5 building_controller (building 75): RC12B_Default, RC12B_Destroyed, RC12B_Fixed are the three exclusive states of the front; RC12B_HospitalInterior (building 76, MLO v_hospital, &quot;Destroyed Pillbox Hospital&quot; in the IPL dump) is the heavily damaged ward Al Di Napoli drives through in Vinewood Souvenirs (S7: open during and just after the mission, boarded up afterwards = Fixed). It belongs to the destroyed style only: loading it with the normal front showed the damaged hospital. A server with its own Pillbox MLO disables this place (no archetype check possible). The hospital doors (entity sets Hospitaldoorsanim / Hospitaldoorsfixed of v_hospital) are not handled.
- Källor: <code>S1</code> <code>S6:bob74_ipl/gtav/pillbox_hospital</code> <code>S5:building_controller</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Pillbox%20Hill%20Medical%20Center" target="_blank" rel="noopener">Bilder på GTA Wiki</a>

</details>
