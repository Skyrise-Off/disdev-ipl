---
title: "Ammu-Nation (Tataviam Mountains)"
parent: "Base game world"
grand_parent: "Locuri"
nav_exclude: true
nav_url: "/ro/interiors/world.html"
permalink: "/ro/places/ammu-nation-tataviam-mountains.html"
lang: "ro"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Ammu-Nation (Tataviam Mountains)

<figure class="dd-place-photos"><img class="dd-hero-photo" src="{{ '/assets/images/places/world.ammunation.tataviam/1-full.webp' | relative_url }}" alt="Ammu-Nation (Tataviam Mountains), captură de ecran din joc" width="1280" height="720" fetchpriority="high" decoding="async"><figcaption>Capturi din joc realizate de DisDev. Conținutul jocului © Rockstar Games / Take-Two Interactive. Aceste imagini nu sunt sub licența MIT.</figcaption></figure>

<p class="dd-place-sentence">Face parte din „Base game” (Base game world).</p>

<p class="dd-warn-small">Încă netestat în joc. Datele provin din fișierele jocului și din bob74_ipl: încearcă-l mai întâi pe un server de test.</p>

## Unde se află {#where}

<dl class="dd-facts dd-facts--interior"><div><dt>Coordonate</dt> <dd><span class="dd-code"><code>vector3(2569.8, 297.8, 108.7)</code><button type="button" class="vcopy" data-copy="vector3(2569.8, 297.8, 108.7)" data-done="Copiat" aria-label="Copiază vector3(2569.8, 297.8, 108.7)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div><div><dt>Punct de intrare</dt> <dd><span class="dd-code"><code>vector4(2569.61, 302.58, 108.73, 0.0)</code><button type="button" class="vcopy" data-copy="vector4(2569.61, 302.58, 108.73, 0.0)" data-done="Copiat" aria-label="Copiază vector4(2569.61, 302.58, 108.73, 0.0)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span><br><span class="muted">punct candidat luat din fișierele jocului, încă nemăsurat în joc</span></dd> </div><div><dt>ID</dt> <dd><span class="dd-code"><code>world.ammunation.tataviam</code><button type="button" class="vcopy" data-copy="world.ammunation.tataviam" data-done="Copiat" aria-label="Copiază world.ammunation.tataviam" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span></dd> </div></dl>

## Ce poți schimba {#change}

### Pornește-l sau oprește-l

Încărcat implicit: Da.

<span class="dd-code"><code>exports['disdev-ipl']:SetEnabled('world.ammunation.tataviam', false)</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetEnabled('world.ammunation.tataviam', false)" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetEnabled('world.ammunation.tataviam', false)" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span>

Fiecare buton copiază o linie completă care funcționează singură (script de server, aceleași alegeri ca în config.lua). Exemplul complet de mai jos le grupează pe toate.

### Opțiuni

| Opțiune | Încărcat implicit | Linie de copiat |
|---|---|---|
| Gun hooks | Da | <span class="dd-code"><code>exports['disdev-ipl']:SetStyle('world.ammunation.tataviam', { options = { hooks = false } })</code><button type="button" class="vcopy" data-copy="exports['disdev-ipl']:SetStyle('world.ammunation.tataviam', { options = { hooks = false } })" data-done="Copiat" aria-label="Copiază exports['disdev-ipl']:SetStyle('world.ammunation.tataviam', { options = { hooks = false } })" title="Copiază"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="1.5" d="M5.5 5.5V3.25c0-.69.56-1.25 1.25-1.25h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25H10.5M3.25 5.5h6c.69 0 1.25.56 1.25 1.25v6c0 .69-.56 1.25-1.25 1.25h-6C2.56 14 2 13.44 2 12.75v-6c0-.69.56-1.25 1.25-1.25Z"/></svg></button></span> |

## Exemplu complet {#example}

```lua
-- config.lua: alegerile tale, aplicate la fiecare pornire
Config.Interiors['world.ammunation.tataviam'] = {
    options = {
        hooks = true, -- Gun hooks
    },
}

-- server: aceleași alegeri pentru toți jucătorii, păstrate după repornire
exports['disdev-ipl']:SetEnabled('world.ammunation.tataviam', false)

-- client: pune-ți propriile obiecte când interiorul este gata
exports['disdev-ipl']:OnReady('world.ammunation.tataviam', function(interior)
end)
```

<details class="dd-tech" markdown="1">
<summary>Detalii tehnice</summary>

<dl class="dd-facts dd-facts--interior"><div><dt>Grup</dt> <dd><code>world</code></dd> </div><div><dt>Pachet DLC</dt> <dd><code>basegame</code> <span class="muted">Base game</span></dd> </div><div><dt>Build minim</dt> <dd><code>1</code></dd> </div><div><dt>Încărcat implicit</dt> <dd>Da</dd> </div><div><dt>Poate fi dezactivat</dt> <dd>Da</dd> </div><div><dt>Archetype</dt> <dd><span class="muted">neînregistrat (fără verificare MLO pentru acest interior)</span></dd> </div><div><dt>Rază</dt> <dd><code>40</code></dd> </div><div><dt>Verificat în joc</dt> <dd><span class="muted">Netestat încă în joc</span></dd> </div><div><dt>bob74_ipl</dt> <dd><code>GetAmmunationsObject</code></dd> </div></dl>

**Opțiuni**

| Opțiune | Încărcat implicit | Entity set-uri |
|---|---|---|
| <code>hooks</code> | Da | <code>GunStoreHooks</code> |

- Surse: <code>S6:bob74_ipl/gtav/ammunations</code>
- <a href="https://gta.fandom.com/wiki/Special:Search?query=Ammu-Nation" target="_blank" rel="noopener">Imagini pe GTA Wiki</a>

</details>
