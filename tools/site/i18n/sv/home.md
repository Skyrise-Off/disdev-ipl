@@HERO@@

{: .warning }
Inte testad i spelet ännu. Version 1.0.0 är inte släppt: katalogen och koden klarar testerna offline, kontrollen i spelet görs före första releasen.

- **@@COUNT@@ interiörer** i @@FAMILIES@@ familjer, från basspelet till The Kortz Center Heist (spelbuild 3889).
- **Fristående**: fungerar med ESX, QBCore, Qbox, vilket annat ramverk som helst eller inget. Ingen databas, inget beroende.
- **Synkad av servern**: spelare som ansluter senare ser samma stilar; vyer per spelare för bostadsscript.
- **Gratis och öppen källkod** under MIT-licensen, kan användas i betalscript.

@@KINDS@@

@@DOCS@@

## @@INSTALL_TITLE@@

Lägg mappen `disdev-ipl` i din `resources`-mapp, och sedan i `server.cfg` (efter att du tagit bort `ensure bob74_ipl` eller någon annan IPL-laddare):

```cfg
ensure disdev-ipl
```

Detaljer: [Installation](installation.md).

@@WHY@@

## Länkar

- Källkod och releaser: [GitHub](https://github.com/Skyrise-Off/disdev-ipl)
- Hjälp och nyheter: [Discord](https://discord.gg/DrSNm7w7tP) (öppna en ticket)
- Stöd de gratis resurserna: [Patreon](https://www.patreon.com/disdevoff)
- Mer GTA V-data för utvecklare: [DisDev GTA Docs](https://skyrise-off.github.io/disdev-gta-docs/)

## Meddelande

DisDev IPL är inte knuten till, godkänd av, sponsrad av eller stödd av Rockstar Games eller Take-Two Interactive. Den innehåller inga filer från spelet: varje IPL, interiör och entity set laddas via namn från spelarens eget spel. Bilder lagras aldrig på den här webbplatsen; länkarna pekar till GTA Wiki.

@@NOTES@@
