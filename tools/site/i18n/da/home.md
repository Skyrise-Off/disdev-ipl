@@HERO@@

{: .warning }
Ikke testet i spillet endnu. Version 1.0.0 er ikke udgivet: kataloget og koden består testene offline, kontrollen i spillet sker før den første release.

- **@@COUNT@@ interiører** i @@FAMILIES@@ familier, fra basisspillet til The Kortz Center Heist (spilbuild 3889).
- **Selvstændig**: virker med ESX, QBCore, Qbox, ethvert andet framework eller ingen. Ingen database, ingen afhængighed.
- **Synkroniseret af serveren**: spillere der joiner senere, ser de samme stilarter; visninger pr. spiller til boligscripts.
- **Gratis og open source** under MIT-licensen, kan bruges i betalte scripts.

@@KINDS@@

@@DOCS@@

## @@INSTALL_TITLE@@

Læg mappen `disdev-ipl` i din `resources`-mappe, og derefter i `server.cfg` (efter at have fjernet `ensure bob74_ipl` eller en anden IPL-loader):

```cfg
ensure disdev-ipl
```

Detaljer: [Installation](installation.md).

@@WHY@@

## Links

- Kildekode og releases: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Hjælp og nyheder: [Discord](https://discord.gg/DrSNm7w7tP) (åbn en ticket)
- Støt de gratis ressourcer: [Patreon](https://www.patreon.com/disdevoff)
- Flere GTA V-data til udviklere: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Bemærkning

DisDev IPL er ikke tilknyttet, godkendt, sponsoreret eller støttet af Rockstar Games eller Take-Two Interactive. Den indeholder ingen filer fra spillet: hver IPL, interiør og entity set indlæses via navn fra spillerens eget spil. Billeder gemmes aldrig på dette site; links peger til GTA Wiki.

@@NOTES@@
