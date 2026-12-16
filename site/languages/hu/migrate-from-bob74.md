---
title: "Áttérés a bob74_ipl-ről"
icon: "truck-delivery"
nav_order: 9
permalink: "/hu/migrate-from-bob74.html"
lang: "hu"
generated: true
---

<div class="inline-tools">{% include theme-toggle.html %}{% include lang-menu.html inline=true %}</div>

# Áttérés a bob74_ipl-ről

A [bob74_ipl](https://github.com/Bob74/bob74_ipl) (MIT, Bob74-től) helyenként egy kliensobjektumot ad. A disdev-ipl belső terenként egy azonosítót ad, és mindegyikhez ugyanazt az API-t, a szerver döntése szerint.

## Lépések

1. A `server.cfg`-ben töröld vagy kommentezd ki az `ensure bob74_ipl` sort, és add hozzá az `ensure disdev-ipl` sort. Ne futtasd mindkettőt: ugyanazokért a belső terekért küzdenek (a disdev-ipl figyelmeztetést ír, ha a bob74_ipl el van indítva).
2. Ha szerkesztetted a bob74_ipl fájlokat a stílusok módosításához, állítsd be ugyanezeket a stílusokat a `Config.Interiors`-ben vagy a [konzolparanccsal](console-command.md).
3. Ha kikommenteztél helyeket egy egyedi MLO megtartásához, add az azonosítóikat a `Config.Disabled`-hez (lásd a [Beállítás](configuration.md) oldalt).
4. A scriptjeidben cseréld a bob74_ipl objektumokat a disdev-ipl exportokra (lásd az alábbi táblázatot).

## Előtte és utána

```lua
-- bob74_ipl: client side, for this player only
local office = exports['bob74_ipl']:GetFinanceOffice1Object()
office.Style.Set(office.Style.Theme.warm, true)

-- disdev-ipl: server side, for every player, kept after a restart
exports['disdev-ipl']:SetStyle('executive.office.arcadius', { style = 'warm' })
```

A stílusok, opciók és változatok nevei minden belsőtér-oldalon megtalálhatók; sok megtartja a bob74_ipl által használt neveket (például a kilenc irodastílust). Az a kliensscript, amelynek csak helyi módosításra van szüksége, használhatja a `Preview`-t (lásd a [Fejlesztői API](api.md) oldalt).

## Objektumok és azonosítók

A bob74_ipl 2.7.1 verziójából. Egy bob74_ipl objektum több disdev-ipl belső teret is lefedhet (például egy CEO-garázs három szintjét és a műhelyét).

| bob74_ipl export | disdev-ipl id | Név |
|---|---|---|
| <code>GetAfterHoursNightclubsObject</code> | [<code>afterhours.nightclub.main</code>](interiors/afterhours.md#afterhours-nightclub-main) | Nightclub |
| <code>GetAgentsAirstrip</code> | [<code>sabotage.world.airstrip</code>](interiors/sabotage.md#sabotage-world-airstrip) | Mountain airstrip |
| <code>GetAgentsFactory</code> | [<code>sabotage.factory.main</code>](interiors/sabotage.md#sabotage-factory-main) | Garment factory (hacker basement) |
| <code>GetAgentsHangarDoor</code> | [<code>sabotage.world.hangardoor</code>](interiors/sabotage.md#sabotage-world-hangardoor) | Fort Zancudo hangar door |
| <code>GetAgentsOffice</code> | [<code>sabotage.office.main</code>](interiors/sabotage.md#sabotage-office-main) | Agents of Sabotage office |
| <code>GetBikerClubhouse1Object</code> | [<code>biker.clubhouse.1</code>](interiors/biker.md#biker-clubhouse-1) | Biker clubhouse 1 (warehouse style) |
| <code>GetBikerClubhouse2Object</code> | [<code>biker.clubhouse.2</code>](interiors/biker.md#biker-clubhouse-2) | Biker clubhouse 2 (barn style) |
| <code>GetBikerCocaineObject</code> | [<code>biker.lab.cocaine</code>](interiors/biker.md#biker-lab-cocaine) | Cocaine lockup |
| <code>GetBikerCounterfeitObject</code> | [<code>biker.lab.counterfeit</code>](interiors/biker.md#biker-lab-counterfeit) | Counterfeit cash factory |
| <code>GetBikerDocumentForgeryObject</code> | [<code>biker.lab.documents</code>](interiors/biker.md#biker-lab-documents) | Document forgery office |
| <code>GetBikerMethLabObject</code> | [<code>biker.lab.meth</code>](interiors/biker.md#biker-lab-meth) | Meth lab |
| <code>GetBikerWeedFarmObject</code> | [<code>biker.lab.weed</code>](interiors/biker.md#biker-lab-weed) | Weed farm |
| <code>GetSummerCarrierObject</code> | [<code>bounties.carrier.main</code>](interiors/bounties.md#bounties-carrier-main) | Aircraft carrier (Bottom Dollar Bounties) |
| <code>GetSummerOfficeObject</code> | [<code>bounties.office.bail</code>](interiors/bounties.md#bounties-office-bail) | Bail office |
| <code>GetDiamondArcadeObject</code> | [<code>casinoheist.arcade.main</code>](interiors/casinoheist.md#casinoheist-arcade-main) | Arcade |
| <code>GetDiamondArcadeBasementObject</code> | [<code>casinoheist.arcade.basement</code>](interiors/casinoheist.md#casinoheist-arcade-basement) | Arcade basement (planning room) |
| <code>GetDiamondCasinoObject</code> | [<code>casinoheist.vault.main</code>](interiors/casinoheist.md#casinoheist-vault-main) | Diamond Casino vault |
|  | [<code>casinoheist.casino.main</code>](interiors/casinoheist.md#casinoheist-casino-main) | Diamond Casino (heist copy) |
|  | [<code>casinoheist.loading.main</code>](interiors/casinoheist.md#casinoheist-loading-main) | Diamond Casino loading bay |
|  | [<code>casino.building.main</code>](interiors/casino.md#casino-building-main) | Diamond Casino &amp; Resort |
|  | [<code>casino.garage.main</code>](interiors/casino.md#casino-garage-main) | Diamond Casino garage and car park |
| <code>GetDiamondPenthouseObject</code> | [<code>casino.penthouse.main</code>](interiors/casino.md#casino-penthouse-main) | Diamond Casino penthouse |
| <code>GetCayoPericoIsland</code> (PR #190) | [<code>cayoperico.island.main</code>](interiors/cayoperico.md#cayoperico-island-main) | Cayo Perico island |
| <code>GetCayoPericoNightclub</code> | [<code>cayoperico.musiclocker.main</code>](interiors/cayoperico.md#cayoperico-musiclocker-main) | Music Locker (under the Diamond Casino) |
| <code>GetCayoPericoSubmarine</code> | [<code>cayoperico.submarine.kosatka</code>](interiors/cayoperico.md#cayoperico-submarine-kosatka) | Kosatka submarine |
| <code>GetChopShopCargoShipObject</code> | [<code>chopshop.ship.cargo</code>](interiors/chopshop.md#chopshop-ship-cargo) | Chop Shop cargo ship |
| <code>GetChopShopCartelGarageObject</code> | [<code>chopshop.garage.cartel</code>](interiors/chopshop.md#chopshop-garage-cartel) | Cartel garage |
| <code>GetChopShopLifeguardObject</code> | [<code>chopshop.world.lifeguard</code>](interiors/chopshop.md#chopshop-world-lifeguard) | Lifeguard station access (Vespucci Beach) |
| <code>GetChopShopSalvageObject</code> | [<code>chopshop.salvage.main</code>](interiors/chopshop.md#chopshop-salvage-main) | Salvage yard |
| <code>GetDoomsdayFacilityObject</code> | [<code>doomsday.facility.main</code>](interiors/doomsday.md#doomsday-facility-main) | Doomsday facility |
| <code>GetDrugWarsFreakshopObject</code> | [<code>drugwars.freakshop.main</code>](interiors/drugwars.md#drugwars-freakshop-main) | Freakshop |
| <code>GetDrugWarsGarageObject</code> | [<code>drugwars.garage.main</code>](interiors/drugwars.md#drugwars-garage-main) | Eclipse Blvd garage |
| <code>GetDrugWarsLabObject</code> | [<code>drugwars.acidlab.main</code>](interiors/drugwars.md#drugwars-acidlab-main) | Acid lab |
| <code>GetDrugWarsTrainCrashObject</code> | [<code>drugwars.event.traincrash</code>](interiors/drugwars.md#drugwars-event-traincrash) | Train crash (Drug Wars) |
| <code>GetExecApartment1Object</code> | [<code>apartment.penthouse.eclipse1</code>](interiors/apartment.md#apartment-penthouse-eclipse1) | Eclipse Towers penthouse suite 1 |
| <code>GetExecApartment2Object</code> | [<code>apartment.penthouse.eclipse2</code>](interiors/apartment.md#apartment-penthouse-eclipse2) | Eclipse Towers penthouse suite 2 |
| <code>GetExecApartment3Object</code> | [<code>apartment.penthouse.eclipse3</code>](interiors/apartment.md#apartment-penthouse-eclipse3) | Eclipse Towers penthouse suite 3 |
| <code>GetFinanceOffice1Object</code> | [<code>executive.office.arcadius</code>](interiors/executive.md#executive-office-arcadius) | CEO office (Arcadius Business Center) |
| <code>GetFinanceOffice2Object</code> | [<code>executive.office.mazebanktower</code>](interiors/executive.md#executive-office-mazebanktower) | CEO office (Maze Bank Tower) |
| <code>GetFinanceOffice3Object</code> | [<code>executive.office.lombank</code>](interiors/executive.md#executive-office-lombank) | CEO office (Lombank West) |
| <code>GetFinanceOffice4Object</code> | [<code>executive.office.mazebankwest</code>](interiors/executive.md#executive-office-mazebankwest) | CEO office (Maze Bank West) |
| <code>GetGunrunningBunkerObject</code> | [<code>gunrunning.bunker.main</code>](interiors/gunrunning.md#gunrunning-bunker-main) | Bunker |
| <code>GetGunrunningYachtObject</code> | [<code>gunrunning.yacht.main</code>](interiors/gunrunning.md#gunrunning-yacht-main) | Gunrunning yacht (Paleto coast) |
| <code>GetHeistCarrierObject</code> | [<code>heist.carrier.main</code>](interiors/heist.md#heist-carrier-main) | Aircraft carrier (Heists) |
| <code>GetHeistYachtObject</code> | [<code>heist.yacht.main</code>](interiors/heist.md#heist-yacht-main) | Heist yacht |
| <code>GetHLApartment1Object</code> | [<code>highlife.apartment.1</code>](interiors/highlife.md#highlife-apartment-1) | High Life apartment 1 (Del Perro Heights) |
| <code>GetHLApartment2Object</code> | [<code>highlife.apartment.2</code>](interiors/highlife.md#highlife-apartment-2) | High Life apartment 2 (Richards Majestic) |
| <code>GetHLApartment3Object</code> | [<code>highlife.apartment.3</code>](interiors/highlife.md#highlife-apartment-3) | High Life apartment 3 (Tinsel Towers) |
| <code>GetHLApartment4Object</code> | [<code>highlife.apartment.4</code>](interiors/highlife.md#highlife-apartment-4) | High Life apartment 4 (Eclipse Towers) |
| <code>GetHLApartment5Object</code> | [<code>highlife.apartment.5</code>](interiors/highlife.md#highlife-apartment-5) | High Life apartment 5 (4 Integrity Way) |
| <code>GetHLApartment6Object</code> | [<code>highlife.apartment.6</code>](interiors/highlife.md#highlife-apartment-6) | High Life apartment 6 (underground copy) |
| <code>GetImportCEOGarage1Object</code> | [<code>importexport.garage.arcadius.a</code>](interiors/importexport.md#importexport-garage-arcadius-a) | CEO garage level 1 (Arcadius) |
|  | [<code>importexport.garage.arcadius.b</code>](interiors/importexport.md#importexport-garage-arcadius-b) | CEO garage level 2 (Arcadius) |
|  | [<code>importexport.garage.arcadius.c</code>](interiors/importexport.md#importexport-garage-arcadius-c) | CEO garage level 3 (Arcadius) |
|  | [<code>importexport.garage.arcadius.modshop</code>](interiors/importexport.md#importexport-garage-arcadius-modshop) | CEO vehicle workshop (Arcadius) |
| <code>GetImportCEOGarage2Object</code> | [<code>importexport.garage.mazebanktower.a</code>](interiors/importexport.md#importexport-garage-mazebanktower-a) | CEO garage level 1 (Maze Bank Tower) |
|  | [<code>importexport.garage.mazebanktower.b</code>](interiors/importexport.md#importexport-garage-mazebanktower-b) | CEO garage level 2 (Maze Bank Tower) |
|  | [<code>importexport.garage.mazebanktower.c</code>](interiors/importexport.md#importexport-garage-mazebanktower-c) | CEO garage level 3 (Maze Bank Tower) |
|  | [<code>importexport.garage.mazebanktower.modshop</code>](interiors/importexport.md#importexport-garage-mazebanktower-modshop) | CEO vehicle workshop (Maze Bank Tower) |
| <code>GetImportCEOGarage3Object</code> | [<code>importexport.garage.lombank.a</code>](interiors/importexport.md#importexport-garage-lombank-a) | CEO garage level 1 (Lombank West) |
|  | [<code>importexport.garage.lombank.b</code>](interiors/importexport.md#importexport-garage-lombank-b) | CEO garage level 2 (Lombank West) |
|  | [<code>importexport.garage.lombank.c</code>](interiors/importexport.md#importexport-garage-lombank-c) | CEO garage level 3 (Lombank West) |
|  | [<code>importexport.garage.lombank.modshop</code>](interiors/importexport.md#importexport-garage-lombank-modshop) | CEO vehicle workshop (Lombank West) |
| <code>GetImportCEOGarage4Object</code> | [<code>importexport.garage.mazebankwest.a</code>](interiors/importexport.md#importexport-garage-mazebankwest-a) | CEO garage level 1 (Maze Bank West) |
|  | [<code>importexport.garage.mazebankwest.b</code>](interiors/importexport.md#importexport-garage-mazebankwest-b) | CEO garage level 2 (Maze Bank West) |
|  | [<code>importexport.garage.mazebankwest.c</code>](interiors/importexport.md#importexport-garage-mazebankwest-c) | CEO garage level 3 (Maze Bank West) |
|  | [<code>importexport.garage.mazebankwest.modshop</code>](interiors/importexport.md#importexport-garage-mazebankwest-modshop) | CEO vehicle workshop (Maze Bank West) |
| <code>GetImportVehicleWarehouseObject</code> | [<code>importexport.warehouse.upper</code>](interiors/importexport.md#importexport-warehouse-upper) | Vehicle warehouse (upper floor) |
|  | [<code>importexport.warehouse.lower</code>](interiors/importexport.md#importexport-warehouse-lower) | Vehicle warehouse (lower floor) |
| <code>GetKortzBasement</code> | [<code>kortz.interior.basement</code>](interiors/kortz.md#kortz-interior-basement) | Kortz Center basement (vault) |
| <code>GetKortzExhibition</code> | [<code>kortz.interior.exhibition</code>](interiors/kortz.md#kortz-interior-exhibition) | Kortz Center exhibition hall |
| <code>GetKortzLoadingBay</code> | [<code>kortz.interior.loadingbay</code>](interiors/kortz.md#kortz-interior-loadingbay) | Kortz Center loading bay |
| <code>GetKortzWorkshop</code> | [<code>kortz.interior.workshop</code>](interiors/kortz.md#kortz-interior-workshop) | Art studio workshop (Kortz Center Heist planning) |
| <code>GetKortzMuseum</code> | [<code>kortz.museum.exterior</code>](interiors/kortz.md#kortz-museum-exterior) | Kortz Center (exterior) |
| <code>GetKortzSewers</code> | [<code>kortz.interior.sewers</code>](interiors/kortz.md#kortz-interior-sewers) | Kortz Center sewers |
| <code>GetMansion1</code> | [<code>mansions.villa.vinewood</code>](interiors/mansions.md#mansions-villa-vinewood) | Vinewood Residence |
| <code>GetMansion2</code> | [<code>mansions.villa.richman</code>](interiors/mansions.md#mansions-villa-richman) | Richman Villa |
| <code>GetMansion3</code> | [<code>mansions.villa.tongva</code>](interiors/mansions.md#mansions-villa-tongva) | Tongva Estate |
| <code>GetMansionBasement1</code> | [<code>mansions.basement.vinewood</code>](interiors/mansions.md#mansions-basement-vinewood) | Vinewood Residence basement |
| <code>GetMansionBasement2</code> | [<code>mansions.basement.richman</code>](interiors/mansions.md#mansions-basement-richman) | Richman Villa basement |
| <code>GetMansionBasement3</code> | [<code>mansions.basement.tongva</code>](interiors/mansions.md#mansions-basement-tongva) | Tongva Estate basement |
| <code>GetMercenariesClubObject</code> | [<code>mercenaries.club.main</code>](interiors/mercenaries.md#mercenaries-club-main) | Avenger operations club (Mercenaries) |
| <code>GetMercenariesFixesObject</code> | [<code>mercenaries.fix.legacy</code>](interiors/mercenaries.md#mercenaries-fix-legacy) | San Andreas Mercenaries map fixes |
| <code>GetMercenariesLabObject</code> | [<code>mercenaries.lab.main</code>](interiors/mercenaries.md#mercenaries-lab-main) | Mercenaries lab |
| <code>GetMoneyCarwash</code> | [<code>moneyfronts.carwash.main</code>](interiors/moneyfronts.md#moneyfronts-carwash-main) | Hands On Car Wash (back office) |
| <code>GetMoneyConstruction</code> | [<code>moneyfronts.event.construction.vinewood</code>](interiors/moneyfronts.md#moneyfronts-event-construction-vinewood) | Construction site (Vinewood Hills, before the mansion) |
|  | [<code>moneyfronts.event.construction.richman</code>](interiors/moneyfronts.md#moneyfronts-event-construction-richman) | Construction site (Richman, before the mansion) |
| <code>GetMoneyOffice</code> | [<code>moneyfronts.office.main</code>](interiors/moneyfronts.md#moneyfronts-office-main) | Money Fronts office (Higgins Helitours / Smoke on the Water) |
| <code>GetMpSecurityBillboardsObject</code> | [<code>contract.world.billboards</code>](interiors/contract.md#contract-world-billboards) | The Contract billboards |
| <code>GetMpSecurityGarageObject</code> | [<code>contract.garage.main</code>](interiors/contract.md#contract-garage-main) | Agency vehicle workshop (garage) |
| <code>GetMpSecurityMusicRoofTopObject</code> | [<code>contract.world.musicrooftop</code>](interiors/contract.md#contract-world-musicrooftop) | Music rooftop (Rockford Hills) |
| <code>GetMpSecurityOffice1Object</code> | [<code>contract.agency.rockford</code>](interiors/contract.md#contract-agency-rockford) | Agency (Rockford Hills) |
| <code>GetMpSecurityOffice2Object</code> | [<code>contract.agency.hawick</code>](interiors/contract.md#contract-agency-hawick) | Agency (Hawick) |
| <code>GetMpSecurityOffice3Object</code> | [<code>contract.agency.vespucci</code>](interiors/contract.md#contract-agency-vespucci) | Agency (Vespucci Canals) |
| <code>GetMpSecurityOffice4Object</code> | [<code>contract.agency.littleseoul</code>](interiors/contract.md#contract-agency-littleseoul) | Agency (Little Seoul) |
| <code>GetMpSecurityStudioObject</code> | [<code>contract.studio.main</code>](interiors/contract.md#contract-studio-main) | Record A Studios |
| <code>GetSmugglerHangarObject</code> | [<code>smuggler.hangar.main</code>](interiors/smuggler.md#smuggler-hangar-main) | Aircraft hangar |
| <code>GetTunerGarageObject</code> | [<code>tuner.autoshop.main</code>](interiors/tuner.md#tuner-autoshop-main) | Auto shop |
| <code>GetTunerMeetupObject</code> | [<code>tuner.carmeet.main</code>](interiors/tuner.md#tuner-carmeet-main) | LS Car Meet |
| <code>GetTunerMethLabObject</code> | [<code>tuner.methlab.main</code>](interiors/tuner.md#tuner-methlab-main) | Tuners meth lab |
| <code>GetCriminalEnterpriseSmeonFixObject</code> | [<code>enterprises.fix.simeon</code>](interiors/enterprises.md#enterprises-fix-simeon) | Simeon showroom update (Criminal Enterprises) |
| <code>GetCriminalEnterpriseVehicleWarehouseObject</code> | [<code>enterprises.warehouse.vehicles</code>](interiors/enterprises.md#enterprises-warehouse-vehicles) | Vehicle warehouse (Criminal Enterprises) |
| <code>GetCriminalEnterpriseWarehouseObject</code> | [<code>enterprises.warehouse.main</code>](interiors/enterprises.md#enterprises-warehouse-main) | Warehouse (Criminal Enterprises) |
| <code>GetGTAOApartmentHi1Object</code> | [<code>gtao.apartment.integrityway</code>](interiors/gtao.md#gtao-apartment-integrityway) | High-end apartment (4 Integrity Way, Apt 30) |
| <code>GetGTAOApartmentHi2Object</code> | [<code>gtao.apartment.delperro</code>](interiors/gtao.md#gtao-apartment-delperro) | High-end apartment (Del Perro Heights, Apt 7) |
| <code>GetGTAOHouseHi1Object</code> | [<code>apartment.stilts.wildoats</code>](interiors/apartment.md#apartment-stilts-wildoats) | Stilt house (3655 Wild Oats Drive) |
| <code>GetGTAOHouseHi2Object</code> | [<code>apartment.stilts.northconker2044</code>](interiors/apartment.md#apartment-stilts-northconker2044) | Stilt house (2044 North Conker Avenue) |
| <code>GetGTAOHouseHi3Object</code> | [<code>apartment.stilts.northconker2045</code>](interiors/apartment.md#apartment-stilts-northconker2045) | Stilt house (2045 North Conker Avenue) |
| <code>GetGTAOHouseHi4Object</code> | [<code>apartment.stilts.hillcrest2862</code>](interiors/apartment.md#apartment-stilts-hillcrest2862) | Stilt house (2862 Hillcrest Avenue) |
| <code>GetGTAOHouseHi5Object</code> | [<code>apartment.stilts.hillcrest2868</code>](interiors/apartment.md#apartment-stilts-hillcrest2868) | Stilt house (2868 Hillcrest Avenue) |
| <code>GetGTAOHouseHi6Object</code> | [<code>apartment.stilts.hillcrest2874</code>](interiors/apartment.md#apartment-stilts-hillcrest2874) | Stilt house (2874 Hillcrest Avenue) |
| <code>GetGTAOHouseHi7Object</code> | [<code>apartment.stilts.milton</code>](interiors/apartment.md#apartment-stilts-milton) | Stilt house (2117 Milton Road) |
| <code>GetGTAOHouseHi8Object</code> | [<code>apartment.stilts.madwayne</code>](interiors/apartment.md#apartment-stilts-madwayne) | Stilt house (2113 Mad Wayne Thunder Drive) |
| <code>GetGTAOHouseLow1Object</code> | [<code>gtao.apartment.lowend</code>](interiors/gtao.md#gtao-apartment-lowend) | Low-end studio (GTA Online) |
| <code>GetGTAOHouseMid1Object</code> | [<code>gtao.apartment.midrange</code>](interiors/gtao.md#gtao-apartment-midrange) | Mid-range apartment (GTA Online) |
| <code>GetAmmunationsObject</code> | [<code>world.ammunation.hawick</code>](interiors/world.md#world-ammunation-hawick) | Ammu-Nation (Hawick) |
|  | [<code>world.ammunation.lamesa</code>](interiors/world.md#world-ammunation-lamesa) | Ammu-Nation (La Mesa) |
|  | [<code>world.ammunation.littleseoul</code>](interiors/world.md#world-ammunation-littleseoul) | Ammu-Nation (Little Seoul) |
|  | [<code>world.ammunation.morningwood</code>](interiors/world.md#world-ammunation-morningwood) | Ammu-Nation (Morningwood) |
|  | [<code>world.ammunation.chumash</code>](interiors/world.md#world-ammunation-chumash) | Ammu-Nation (Chumash) |
|  | [<code>world.ammunation.route68</code>](interiors/world.md#world-ammunation-route68) | Ammu-Nation (Route 68) |
|  | [<code>world.ammunation.sandyshores</code>](interiors/world.md#world-ammunation-sandyshores) | Ammu-Nation (Sandy Shores) |
|  | [<code>world.ammunation.paleto</code>](interiors/world.md#world-ammunation-paleto) | Ammu-Nation (Paleto Bay) |
|  | [<code>world.ammunation.tataviam</code>](interiors/world.md#world-ammunation-tataviam) | Ammu-Nation (Tataviam Mountains) |
|  | [<code>world.ammunation.pillboxrange</code>](interiors/world.md#world-ammunation-pillboxrange) | Ammu-Nation with shooting range (Pillbox Hill) |
|  | [<code>world.ammunation.cypressrange</code>](interiors/world.md#world-ammunation-cypressrange) | Ammu-Nation with shooting range (Cypress Flats) |
| <code>GetBahamaMamasObject</code> | [<code>world.fix.bahamamamas</code>](interiors/world.md#world-fix-bahamamamas) | Bahama Mamas West |
| <code>GetCargoShipObject</code> | [<code>world.ship.cargo</code>](interiors/world.md#world-ship-cargo) | Cargo ship (Port of Los Santos) |
| <code>GetFloydObject</code> | [<code>story.apartment.floyd</code>](interiors/story.md#story-apartment-floyd) | Floyd's apartment (Vespucci Beach) |
| <code>GetFranklinObject</code> | [<code>story.house.franklin</code>](interiors/story.md#story-house-franklin) | Franklin's house (Vinewood Hills) |
| <code>GetFranklinAuntObject</code> | [<code>story.house.franklinaunt</code>](interiors/story.md#story-house-franklinaunt) | Franklin's aunt's house (Strawberry) |
| <code>GetGraffitisObject</code> | [<code>world.event.graffiti.bishops</code>](interiors/world.md#world-event-graffiti-bishops) | Graffiti on Bishop's Chicken billboard |
|  | [<code>world.event.graffiti.maze</code>](interiors/world.md#world-event-graffiti-maze) | Graffiti on Maze billboard |
|  | [<code>world.event.graffiti.ronoil</code>](interiors/world.md#world-event-graffiti-ronoil) | Graffiti on RON oil billboard |
| <code>GetLesterFactoryObject</code> | [<code>story.factory.lester</code>](interiors/story.md#story-factory-lester) | Lester's factory (La Mesa) |
| <code>GetMichaelObject</code> | [<code>story.house.michael</code>](interiors/story.md#story-house-michael) | Michael's house |
|  | [<code>story.garage.michael</code>](interiors/story.md#story-garage-michael) | Michael's garage |
| <code>GetNorthYanktonObject</code> | [<code>northyankton.map.prologue</code>](interiors/northyankton.md#northyankton-map-prologue) | North Yankton (Ludendorff) |
| <code>GetPillboxHospitalObject</code> | [<code>world.hospital.pillbox</code>](interiors/world.md#world-hospital-pillbox) | Pillbox Hill Medical Center |
| <code>GetRedCarpetObject</code> | [<code>world.event.redcarpet</code>](interiors/world.md#world-event-redcarpet) | Red carpet (Oriental Theater) |
| <code>GetSimeonObject</code> | [<code>story.showroom.simeon</code>](interiors/story.md#story-showroom-simeon) | Premium Deluxe Motorsport (Simeon) |
| <code>GetStripClubObject</code> | [<code>story.club.stripclub</code>](interiors/story.md#story-club-stripclub) | Vanilla Unicorn |
| <code>GetTrevorsTrailerObject</code> | [<code>story.trailer.trevor</code>](interiors/story.md#story-trailer-trevor) | Trevor's trailer (Sandy Shores) |
| <code>GetUFOObject</code> | [<code>world.event.ufo</code>](interiors/world.md#world-event-ufo) | UFOs (hippie camp, Mount Chiliad, Fort Zancudo) |
| <code>GetZancudoGatesObject</code> | [<code>world.gate.zancudo</code>](interiors/world.md#world-gate-zancudo) | Fort Zancudo gates (open) |
| <code>GetFinanceOrganizationObject</code> | <code>sign</code>: [<code>executive.office.arcadius</code>](interiors/executive.md#executive-office-arcadius), [<code>executive.office.mazebanktower</code>](interiors/executive.md#executive-office-mazebanktower), [<code>executive.office.lombank</code>](interiors/executive.md#executive-office-lombank), [<code>executive.office.mazebankwest</code>](interiors/executive.md#executive-office-mazebankwest) | — |
| <code>GetBikerGangObject</code> | <code>sign</code>: [<code>biker.clubhouse.1</code>](interiors/biker.md#biker-clubhouse-1), [<code>biker.clubhouse.2</code>](interiors/biker.md#biker-clubhouse-2) | — |

### A bob74_ipl indításkor tölti be, exportobjektum nélkül

| disdev-ipl id | Név |
|---|---|
| [<code>world.fix.jewelry</code>](interiors/world.md#world-fix-jewelry) | Vangelico jewelry store (open, before the heist) |
| [<code>world.fix.maxrenda</code>](interiors/world.md#world-fix-maxrenda) | Max Renda shop (refit unloaded) |
| [<code>world.fix.unionvault</code>](interiors/world.md#world-fix-unionvault) | Union Depository vault |
| [<code>world.fix.morgue</code>](interiors/world.md#world-fix-morgue) | Morgue (coroner) |
| [<code>world.fix.cluckinbell</code>](interiors/world.md#world-fix-cluckinbell) | Cluckin' Bell factory (Paleto Bay) |
| [<code>world.farm.oneil</code>](interiors/world.md#world-farm-oneil) | O'Neil ranch |
| [<code>world.fix.fiblobby</code>](interiors/world.md#world-fix-fiblobby) | FIB building lobby (real lobby) |
| [<code>world.fix.fibatrium</code>](interiors/world.md#world-fix-fibatrium) | FIB building roof (atrium glass) |
| [<code>world.fix.fibfountain</code>](interiors/world.md#world-fix-fibfountain) | FIB fountain (after the construction site) |
| [<code>world.fix.billboards</code>](interiors/world.md#world-fix-billboards) | Updated billboards |
| [<code>world.fix.lifeinvader</code>](interiors/world.md#world-fix-lifeinvader) | Lifeinvader lobby |
| [<code>world.fix.stadium</code>](interiors/world.md#world-fix-stadium) | Maze Bank Arena interior |
| [<code>world.fix.joshhouse</code>](interiors/world.md#world-fix-joshhouse) | Josh’s house |
| [<code>world.fix.rivers</code>](interiors/world.md#world-fix-rivers) | Zancudo river and Cassidy Creek water |
| [<code>world.fix.rails</code>](interiors/world.md#world-fix-rails) | Railway tracks and train cars |
| [<code>world.fix.docks</code>](interiors/world.md#world-fix-docks) | Port cranes and containers |
| [<code>world.fix.misc</code>](interiors/world.md#world-fix-misc) | Other base map fixes |
| [<code>world.event.ferriswheel</code>](interiors/world.md#world-event-ferriswheel) | Del Perro pier Ferris wheel (finale animation) |
| [<code>chopshop.fix.base</code>](interiors/chopshop.md#chopshop-fix-base) | The Chop Shop map fixes |
| [<code>bounties.fix.base</code>](interiors/bounties.md#bounties-fix-base) | Bottom Dollar Bounties map fixes |
| [<code>sabotage.fix.base</code>](interiors/sabotage.md#sabotage-fix-base) | Agents of Sabotage map fixes |
| [<code>moneyfronts.fix.base</code>](interiors/moneyfronts.md#moneyfronts-fix-base) | Money Fronts map fixes and additions |
| [<code>mansions.world.knowaysign</code>](interiors/mansions.md#mansions-world-knowaysign) | Knoway sign (A Safehouse in the Hills) |
| [<code>kortz.fix.base</code>](interiors/kortz.md#kortz-fix-base) | Kortz Center Heist critical additions |
| [<code>world.fix.bikerdoor</code>](interiors/world.md#world-fix-bikerdoor) | Biker door fix (Rancho) |
| [<code>drugwars.fix.base</code>](interiors/drugwars.md#drugwars-fix-base) | Drug Wars map fixes |
| [<code>cayoperico.mansion.mainland</code>](interiors/cayoperico.md#cayoperico-mansion-mainland) | Cayo Perico Heist mansion (Richman, mainland) |
| [<code>world.fix.grave</code>](interiors/world.md#world-fix-grave) | Closed grave (Harmony) |

### Nincs a bob74_ipl-ben

| disdev-ipl id | Név |
|---|---|
| [<code>world.state.trailerpark</code>](interiors/world.md#world-state-trailerpark) | Sandy Shores trailer park |
| [<code>world.state.stilthouse</code>](interiors/world.md#world-state-stilthouse) | Stilt house above Vinewood (Marriage Counseling) |
| [<code>world.state.tanker</code>](interiors/world.md#world-state-tanker) | Oil field tanker (El Burro Heights) |
| [<code>world.state.smash2</code>](interiors/world.md#world-state-smash2) | Cypress Flats warehouse wall |
| [<code>world.state.scaffolding</code>](interiors/world.md#world-state-scaffolding) | Vespucci Beach scaffolding |
| [<code>world.state.cargoplane</code>](interiors/world.md#world-state-cargoplane) | Crashed cargo plane (Alamo Sea) |
| [<code>world.state.planetrench</code>](interiors/world.md#world-state-planetrench) | Plane crash trench (Grapeseed) |
| [<code>world.state.paletohouse</code>](interiors/world.md#world-state-paletohouse) | Paleto Bay house (Paleto Score) |
| [<code>world.state.crimescene</code>](interiors/world.md#world-state-crimescene) | Vespucci Beach flat (crime scene) |
| [<code>world.state.paletogas</code>](interiors/world.md#world-state-paletogas) | Paleto Bay gas station |
| [<code>world.state.chemgrill</code>](interiors/world.md#world-state-chemgrill) | Humane Labs drain grill |
| [<code>world.state.golfflags</code>](interiors/world.md#world-state-golfflags) | Golf course flags |
| [<code>mercenaries.avenger.main</code>](interiors/mercenaries.md#mercenaries-avenger-main) | Avenger (San Andreas Mercenaries interior) |
| [<code>chopshop.interior.casinobase</code>](interiors/chopshop.md#chopshop-interior-casinobase) | Chop Shop interior (casino base, unmanaged by bob74) |
| [<code>chopshop.interior.counterfeit</code>](interiors/chopshop.md#chopshop-interior-counterfeit) | Chop Shop interior (counterfeit, unmanaged by bob74) |
| [<code>chopshop.interior.warehouse2</code>](interiors/chopshop.md#chopshop-interior-warehouse2) | Chop Shop interior (warehouse 2, unmanaged by bob74) |
| [<code>chopshop.garage.enhanced</code>](interiors/chopshop.md#chopshop-garage-enhanced) | The Chop Shop garage (Enhanced) |
| [<code>bounties.workshop.enhanced</code>](interiors/bounties.md#bounties-workshop-enhanced) | Bottom Dollar Bounties workshop (Enhanced) |
| [<code>sabotage.garage.hacker</code>](interiors/sabotage.md#sabotage-garage-hacker) | Hacker garage (unmanaged by bob74) |
| [<code>moneyfronts.studio.low</code>](interiors/moneyfronts.md#moneyfronts-studio-low) | Money Fronts studio (low, unmanaged by bob74) |
| [<code>moneyfronts.studio.mid</code>](interiors/moneyfronts.md#moneyfronts-studio-mid) | Money Fronts studio (mid, unmanaged by bob74) |
| [<code>mansions.garage.vinewood</code>](interiors/mansions.md#mansions-garage-vinewood) | Vinewood Residence garage |
| [<code>mansions.garage.richman</code>](interiors/mansions.md#mansions-garage-richman) | Richman Villa garage |
| [<code>mansions.garage.tongva</code>](interiors/mansions.md#mansions-garage-tongva) | Tongva Estate garage |
| [<code>yacht.private.01</code>](interiors/yacht.md#yacht-private-01) | Private yacht (Lago Zancudo 1) |
| [<code>yacht.private.02</code>](interiors/yacht.md#yacht-private-02) | Private yacht (Lago Zancudo 2) |
| [<code>yacht.private.03</code>](interiors/yacht.md#yacht-private-03) | Private yacht (Lago Zancudo 3) |
| [<code>yacht.private.04</code>](interiors/yacht.md#yacht-private-04) | Private yacht (North Chumash 1) |
| [<code>yacht.private.05</code>](interiors/yacht.md#yacht-private-05) | Private yacht (North Chumash 2) |
| [<code>yacht.private.06</code>](interiors/yacht.md#yacht-private-06) | Private yacht (North Chumash 3) |
| [<code>yacht.private.07</code>](interiors/yacht.md#yacht-private-07) | Private yacht (Pacific Bluffs 1) |
| [<code>yacht.private.08</code>](interiors/yacht.md#yacht-private-08) | Private yacht (Pacific Bluffs 2) |
| [<code>yacht.private.09</code>](interiors/yacht.md#yacht-private-09) | Private yacht (Pacific Bluffs 3) |
| [<code>yacht.private.10</code>](interiors/yacht.md#yacht-private-10) | Private yacht (Vespucci Beach 1) |
| [<code>yacht.private.11</code>](interiors/yacht.md#yacht-private-11) | Private yacht (Vespucci Beach 2) |
| [<code>yacht.private.12</code>](interiors/yacht.md#yacht-private-12) | Private yacht (Vespucci Beach 3) |
| [<code>yacht.private.13</code>](interiors/yacht.md#yacht-private-13) | Private yacht (LSIA 1) |
| [<code>yacht.private.14</code>](interiors/yacht.md#yacht-private-14) | Private yacht (LSIA 2) |
| [<code>yacht.private.15</code>](interiors/yacht.md#yacht-private-15) | Private yacht (LSIA 3) |
| [<code>yacht.private.16</code>](interiors/yacht.md#yacht-private-16) | Private yacht (Terminal 1) |
| [<code>yacht.private.17</code>](interiors/yacht.md#yacht-private-17) | Private yacht (Terminal 2) |
| [<code>yacht.private.18</code>](interiors/yacht.md#yacht-private-18) | Private yacht (Terminal 3) |
| [<code>yacht.private.19</code>](interiors/yacht.md#yacht-private-19) | Private yacht (Palomino Highlands 1) |
| [<code>yacht.private.20</code>](interiors/yacht.md#yacht-private-20) | Private yacht (Palomino Highlands 2) |
| [<code>yacht.private.21</code>](interiors/yacht.md#yacht-private-21) | Private yacht (Palomino Highlands 3) |
| [<code>yacht.private.22</code>](interiors/yacht.md#yacht-private-22) | Private yacht (Tataviam Mountains 1) |
| [<code>yacht.private.23</code>](interiors/yacht.md#yacht-private-23) | Private yacht (Tataviam Mountains 2) |
| [<code>yacht.private.24</code>](interiors/yacht.md#yacht-private-24) | Private yacht (Tataviam Mountains 3) |
| [<code>yacht.private.25</code>](interiors/yacht.md#yacht-private-25) | Private yacht (San Chianski Mountain Range 1) |
| [<code>yacht.private.26</code>](interiors/yacht.md#yacht-private-26) | Private yacht (San Chianski Mountain Range 2) |
| [<code>yacht.private.27</code>](interiors/yacht.md#yacht-private-27) | Private yacht (San Chianski Mountain Range 3) |
| [<code>yacht.private.28</code>](interiors/yacht.md#yacht-private-28) | Private yacht (Mount Gordo 1) |
| [<code>yacht.private.29</code>](interiors/yacht.md#yacht-private-29) | Private yacht (Mount Gordo 2) |
| [<code>yacht.private.30</code>](interiors/yacht.md#yacht-private-30) | Private yacht (Mount Gordo 3) |
| [<code>yacht.private.31</code>](interiors/yacht.md#yacht-private-31) | Private yacht (Procopio Beach 1) |
| [<code>yacht.private.32</code>](interiors/yacht.md#yacht-private-32) | Private yacht (Procopio Beach 2) |
| [<code>yacht.private.33</code>](interiors/yacht.md#yacht-private-33) | Private yacht (Procopio Beach 3) |
| [<code>yacht.private.34</code>](interiors/yacht.md#yacht-private-34) | Private yacht (Paleto Bay 1) |
| [<code>yacht.private.35</code>](interiors/yacht.md#yacht-private-35) | Private yacht (Paleto Bay 2) |
| [<code>yacht.private.36</code>](interiors/yacht.md#yacht-private-36) | Private yacht (Paleto Bay 3) |
| [<code>afterhours.warehouse.main</code>](interiors/afterhours.md#afterhours-warehouse-main) | Nightclub warehouse |
| [<code>afterhours.terrorbyte.main</code>](interiors/afterhours.md#afterhours-terrorbyte-main) | Terrorbyte |
| [<code>biker.clubhouse.lost</code>](interiors/biker.md#biker-clubhouse-lost) | The Lost MC clubhouse (East Vinewood) |
| [<code>doomsday.avenger.main</code>](interiors/doomsday.md#doomsday-avenger-main) | Avenger (2017 interior) |
| [<code>doomsday.iaa.main</code>](interiors/doomsday.md#doomsday-iaa-main) | IAA facility (Doomsday Heist) |
| [<code>doomsday.iaa.lower</code>](interiors/doomsday.md#doomsday-iaa-lower) | IAA facility (lower level) |
| [<code>doomsday.submarine.main</code>](interiors/doomsday.md#doomsday-submarine-main) | Submarine (Doomsday Heist) |
| [<code>doomsday.silo.main</code>](interiors/doomsday.md#doomsday-silo-main) | Underground base and silo (Doomsday Heist) |
| [<code>arena.arena.main</code>](interiors/arena.md#arena-arena-main) | Arena War arena |
| [<code>arena.arena.vip</code>](interiors/arena.md#arena-arena-vip) | Arena War VIP lounge |
| [<code>arena.workshop.main</code>](interiors/arena.md#arena-workshop-main) | Arena workshop |
| [<code>arena.workshop.upper</code>](interiors/arena.md#arena-workshop-upper) | Arena workshop (upper level) |
| [<code>executive.warehouse.small</code>](interiors/executive.md#executive-warehouse-small) | Special cargo warehouse (small) |
| [<code>executive.warehouse.medium</code>](interiors/executive.md#executive-warehouse-medium) | Special cargo warehouse (medium) |
| [<code>executive.warehouse.large</code>](interiors/executive.md#executive-warehouse-large) | Special cargo warehouse (large) |
| [<code>gunrunning.moc.main</code>](interiors/gunrunning.md#gunrunning-moc-main) | Mobile Operations Center |
| [<code>heist.bank.pacific</code>](interiors/heist.md#heist-bank-pacific) | Pacific Standard Bank |
| [<code>heist.bank.greatocean</code>](interiors/heist.md#heist-bank-greatocean) | Fleeca bank (Great Ocean Highway) |
| [<code>heist.police.missionrow</code>](interiors/heist.md#heist-police-missionrow) | Mission Row police station |
| [<code>casinoheist.back.main</code>](interiors/casinoheist.md#casinoheist-back-main) | Diamond Casino staff area |
| [<code>casinoheist.tunnel.main</code>](interiors/casinoheist.md#casinoheist-tunnel-main) | Diamond Casino tunnel |
| [<code>casinoheist.hotel.main</code>](interiors/casinoheist.md#casinoheist-hotel-main) | Diamond Casino hotel floor (heist) |
| [<code>casinoheist.utility.main</code>](interiors/casinoheist.md#casinoheist-utility-main) | Diamond Casino utility rooms (heist) |
| [<code>casinoheist.shaft.main</code>](interiors/casinoheist.md#casinoheist-shaft-main) | Diamond Casino lift shaft (heist) |
| [<code>yacht.cayo.01</code>](interiors/yacht.md#yacht-cayo-01) | Cayo Perico Heist yacht (1) |
| [<code>yacht.cayo.02</code>](interiors/yacht.md#yacht-cayo-02) | Cayo Perico Heist yacht (2) |
| [<code>yacht.cayo.03</code>](interiors/yacht.md#yacht-cayo-03) | Cayo Perico Heist yacht (3) |
| [<code>cayoperico.vault.main</code>](interiors/cayoperico.md#cayoperico-vault-main) | Compound vault (Cayo Perico) |
| [<code>cayoperico.office.main</code>](interiors/cayoperico.md#cayoperico-office-main) | Compound office (Cayo Perico) |
| [<code>cayoperico.storage.north</code>](interiors/cayoperico.md#cayoperico-storage-north) | Compound storage 1 (Cayo Perico) |
| [<code>cayoperico.storage.west</code>](interiors/cayoperico.md#cayoperico-storage-west) | Compound storage 2 (Cayo Perico) |
| [<code>cayoperico.storage.east</code>](interiors/cayoperico.md#cayoperico-storage-east) | Compound storage 3 (Cayo Perico) |
| [<code>cayoperico.hangar.airstrip</code>](interiors/cayoperico.md#cayoperico-hangar-airstrip) | Airstrip hangar (Cayo Perico) |
| [<code>yacht.agency.01</code>](interiors/yacht.md#yacht-agency-01) | The Contract yacht (1) |
| [<code>yacht.agency.02</code>](interiors/yacht.md#yacht-agency-02) | The Contract yacht (2) |
| [<code>contract.warehouse.main</code>](interiors/contract.md#contract-warehouse-main) | Agency warehouse |
| [<code>summer.yacht.lost</code>](interiors/summer.md#summer-yacht-lost) | The Lost MC yacht |
