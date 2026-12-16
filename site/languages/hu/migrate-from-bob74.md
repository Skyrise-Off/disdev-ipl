---
title: "Áttérés a bob74_ipl-ről"
icon: "truck-delivery"
nav_order: 10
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
| <code>GetAfterHoursNightclubsObject</code> | [<code>afterhours.nightclub.main</code>](places/nightclub.md) | Nightclub |
| <code>GetAgentsAirstrip</code> | [<code>sabotage.world.airstrip</code>](places/mountain-airstrip.md) | Mountain airstrip |
| <code>GetAgentsFactory</code> | [<code>sabotage.factory.main</code>](places/garment-factory-hacker-basement.md) | Garment factory (hacker basement) |
| <code>GetAgentsHangarDoor</code> | [<code>sabotage.world.hangardoor</code>](places/fort-zancudo-hangar-door.md) | Fort Zancudo hangar door |
| <code>GetAgentsOffice</code> | [<code>sabotage.office.main</code>](places/agents-of-sabotage-office.md) | Agents of Sabotage office |
| <code>GetBikerClubhouse1Object</code> | [<code>biker.clubhouse.1</code>](places/clubhouse-1-warehouse.md) | Biker clubhouse 1 (warehouse style) |
| <code>GetBikerClubhouse2Object</code> | [<code>biker.clubhouse.2</code>](places/clubhouse-2-barn.md) | Biker clubhouse 2 (barn style) |
| <code>GetBikerCocaineObject</code> | [<code>biker.lab.cocaine</code>](places/cocaine-lockup.md) | Cocaine lockup |
| <code>GetBikerCounterfeitObject</code> | [<code>biker.lab.counterfeit</code>](places/counterfeit-cash-factory.md) | Counterfeit cash factory |
| <code>GetBikerDocumentForgeryObject</code> | [<code>biker.lab.documents</code>](places/document-forgery-office.md) | Document forgery office |
| <code>GetBikerMethLabObject</code> | [<code>biker.lab.meth</code>](places/meth-lab.md) | Meth lab |
| <code>GetBikerWeedFarmObject</code> | [<code>biker.lab.weed</code>](places/weed-farm.md) | Weed farm |
| <code>GetSummerCarrierObject</code> | [<code>bounties.carrier.main</code>](places/aircraft-carrier-bottom-dollar-bounties.md) | Aircraft carrier (Bottom Dollar Bounties) |
| <code>GetSummerOfficeObject</code> | [<code>bounties.office.bail</code>](places/bail-office.md) | Bail office |
| <code>GetDiamondArcadeObject</code> | [<code>casinoheist.arcade.main</code>](places/arcade.md) | Arcade |
| <code>GetDiamondArcadeBasementObject</code> | [<code>casinoheist.arcade.basement</code>](places/arcade-basement-planning-room.md) | Arcade basement (planning room) |
| <code>GetDiamondCasinoObject</code> | [<code>casinoheist.vault.main</code>](places/diamond-casino-vault.md) | Diamond Casino vault |
|  | [<code>casinoheist.casino.main</code>](places/casino-floor-heist-version.md) | Diamond Casino (heist copy) |
|  | [<code>casinoheist.loading.main</code>](places/casino-loading-bay.md) | Diamond Casino loading bay |
|  | [<code>casino.building.main</code>](places/the-diamond-casino-resort.md) | Diamond Casino &amp; Resort |
|  | [<code>casino.garage.main</code>](places/diamond-casino-garage-and-car-park.md) | Diamond Casino garage and car park |
| <code>GetDiamondPenthouseObject</code> | [<code>casino.penthouse.main</code>](places/diamond-casino-penthouse.md) | Diamond Casino penthouse |
| <code>GetCayoPericoIsland</code> (PR #190) | [<code>cayoperico.island.main</code>](places/cayo-perico-island.md) | Cayo Perico island |
| <code>GetCayoPericoNightclub</code> | [<code>cayoperico.musiclocker.main</code>](places/the-music-locker-diamond-casino.md) | Music Locker (under the Diamond Casino) |
| <code>GetCayoPericoSubmarine</code> | [<code>cayoperico.submarine.kosatka</code>](places/kosatka-submarine.md) | Kosatka submarine |
| <code>GetChopShopCargoShipObject</code> | [<code>chopshop.ship.cargo</code>](places/cargo-ship-the-chop-shop.md) | Chop Shop cargo ship |
| <code>GetChopShopCartelGarageObject</code> | [<code>chopshop.garage.cartel</code>](places/cartel-garage.md) | Cartel garage |
| <code>GetChopShopLifeguardObject</code> | [<code>chopshop.world.lifeguard</code>](places/lifeguard-station-access-vespucci-beach.md) | Lifeguard station access (Vespucci Beach) |
| <code>GetChopShopSalvageObject</code> | [<code>chopshop.salvage.main</code>](places/salvage-yard.md) | Salvage yard |
| <code>GetDoomsdayFacilityObject</code> | [<code>doomsday.facility.main</code>](places/facility.md) | Doomsday facility |
| <code>GetDrugWarsFreakshopObject</code> | [<code>drugwars.freakshop.main</code>](places/freakshop.md) | Freakshop |
| <code>GetDrugWarsGarageObject</code> | [<code>drugwars.garage.main</code>](places/eclipse-blvd-garage.md) | Eclipse Blvd garage |
| <code>GetDrugWarsLabObject</code> | [<code>drugwars.acidlab.main</code>](places/acid-lab.md) | Acid lab |
| <code>GetDrugWarsTrainCrashObject</code> | [<code>drugwars.event.traincrash</code>](places/train-crash.md) | Train crash (Drug Wars) |
| <code>GetExecApartment1Object</code> | [<code>apartment.penthouse.eclipse1</code>](places/eclipse-towers-penthouse-suite-1.md) | Eclipse Towers penthouse suite 1 |
| <code>GetExecApartment2Object</code> | [<code>apartment.penthouse.eclipse2</code>](places/eclipse-towers-penthouse-suite-2.md) | Eclipse Towers penthouse suite 2 |
| <code>GetExecApartment3Object</code> | [<code>apartment.penthouse.eclipse3</code>](places/eclipse-towers-penthouse-suite-3.md) | Eclipse Towers penthouse suite 3 |
| <code>GetFinanceOffice1Object</code> | [<code>executive.office.arcadius</code>](places/executive-office-arcadius-business-center.md) | CEO office (Arcadius Business Center) |
| <code>GetFinanceOffice2Object</code> | [<code>executive.office.mazebanktower</code>](places/executive-office-maze-bank-tower.md) | CEO office (Maze Bank Tower) |
| <code>GetFinanceOffice3Object</code> | [<code>executive.office.lombank</code>](places/executive-office-lombank-west.md) | CEO office (Lombank West) |
| <code>GetFinanceOffice4Object</code> | [<code>executive.office.mazebankwest</code>](places/executive-office-maze-bank-west.md) | CEO office (Maze Bank West) |
| <code>GetGunrunningBunkerObject</code> | [<code>gunrunning.bunker.main</code>](places/bunker.md) | Bunker |
| <code>GetGunrunningYachtObject</code> | [<code>gunrunning.yacht.main</code>](places/yacht-paleto-coast.md) | Gunrunning yacht (Paleto coast) |
| <code>GetHeistCarrierObject</code> | [<code>heist.carrier.main</code>](places/aircraft-carrier-heists.md) | Aircraft carrier (Heists) |
| <code>GetHeistYachtObject</code> | [<code>heist.yacht.main</code>](places/yacht-heists.md) | Heist yacht |
| <code>GetHLApartment1Object</code> | [<code>highlife.apartment.1</code>](places/high-life-apartment-1-del-perro-heights.md) | High Life apartment 1 (Del Perro Heights) |
| <code>GetHLApartment2Object</code> | [<code>highlife.apartment.2</code>](places/high-life-apartment-2-richards-majestic.md) | High Life apartment 2 (Richards Majestic) |
| <code>GetHLApartment3Object</code> | [<code>highlife.apartment.3</code>](places/high-life-apartment-3-tinsel-towers.md) | High Life apartment 3 (Tinsel Towers) |
| <code>GetHLApartment4Object</code> | [<code>highlife.apartment.4</code>](places/high-life-apartment-4-eclipse-towers.md) | High Life apartment 4 (Eclipse Towers) |
| <code>GetHLApartment5Object</code> | [<code>highlife.apartment.5</code>](places/high-life-apartment-5-4-integrity-way.md) | High Life apartment 5 (4 Integrity Way) |
| <code>GetHLApartment6Object</code> | [<code>highlife.apartment.6</code>](places/high-life-apartment-6-underground-copy.md) | High Life apartment 6 (underground copy) |
| <code>GetImportCEOGarage1Object</code> | [<code>importexport.garage.arcadius.a</code>](places/executive-garage-level-1-arcadius.md) | CEO garage level 1 (Arcadius) |
|  | [<code>importexport.garage.arcadius.b</code>](places/executive-garage-level-2-arcadius.md) | CEO garage level 2 (Arcadius) |
|  | [<code>importexport.garage.arcadius.c</code>](places/executive-garage-level-3-arcadius.md) | CEO garage level 3 (Arcadius) |
|  | [<code>importexport.garage.arcadius.modshop</code>](places/vehicle-workshop-arcadius.md) | CEO vehicle workshop (Arcadius) |
| <code>GetImportCEOGarage2Object</code> | [<code>importexport.garage.mazebanktower.a</code>](places/executive-garage-level-1-maze-bank-tower.md) | CEO garage level 1 (Maze Bank Tower) |
|  | [<code>importexport.garage.mazebanktower.b</code>](places/executive-garage-level-2-maze-bank-tower.md) | CEO garage level 2 (Maze Bank Tower) |
|  | [<code>importexport.garage.mazebanktower.c</code>](places/executive-garage-level-3-maze-bank-tower.md) | CEO garage level 3 (Maze Bank Tower) |
|  | [<code>importexport.garage.mazebanktower.modshop</code>](places/vehicle-workshop-maze-bank-tower.md) | CEO vehicle workshop (Maze Bank Tower) |
| <code>GetImportCEOGarage3Object</code> | [<code>importexport.garage.lombank.a</code>](places/executive-garage-level-1-lombank-west.md) | CEO garage level 1 (Lombank West) |
|  | [<code>importexport.garage.lombank.b</code>](places/executive-garage-level-2-lombank-west.md) | CEO garage level 2 (Lombank West) |
|  | [<code>importexport.garage.lombank.c</code>](places/executive-garage-level-3-lombank-west.md) | CEO garage level 3 (Lombank West) |
|  | [<code>importexport.garage.lombank.modshop</code>](places/vehicle-workshop-lombank-west.md) | CEO vehicle workshop (Lombank West) |
| <code>GetImportCEOGarage4Object</code> | [<code>importexport.garage.mazebankwest.a</code>](places/executive-garage-level-1-maze-bank-west.md) | CEO garage level 1 (Maze Bank West) |
|  | [<code>importexport.garage.mazebankwest.b</code>](places/executive-garage-level-2-maze-bank-west.md) | CEO garage level 2 (Maze Bank West) |
|  | [<code>importexport.garage.mazebankwest.c</code>](places/executive-garage-level-3-maze-bank-west.md) | CEO garage level 3 (Maze Bank West) |
|  | [<code>importexport.garage.mazebankwest.modshop</code>](places/vehicle-workshop-maze-bank-west.md) | CEO vehicle workshop (Maze Bank West) |
| <code>GetImportVehicleWarehouseObject</code> | [<code>importexport.warehouse.upper</code>](places/vehicle-warehouse-upper-floor.md) | Vehicle warehouse (upper floor) |
|  | [<code>importexport.warehouse.lower</code>](places/vehicle-warehouse-lower-floor.md) | Vehicle warehouse (lower floor) |
| <code>GetKortzBasement</code> | [<code>kortz.interior.basement</code>](places/kortz-center-basement-vault.md) | Kortz Center basement (vault) |
| <code>GetKortzExhibition</code> | [<code>kortz.interior.exhibition</code>](places/kortz-center-exhibition-hall.md) | Kortz Center exhibition hall |
| <code>GetKortzLoadingBay</code> | [<code>kortz.interior.loadingbay</code>](places/kortz-center-loading-bay.md) | Kortz Center loading bay |
| <code>GetKortzWorkshop</code> | [<code>kortz.interior.workshop</code>](places/art-studio-workshop-heist-planning.md) | Art studio workshop (Kortz Center Heist planning) |
| <code>GetKortzMuseum</code> | [<code>kortz.museum.exterior</code>](places/kortz-center-exterior.md) | Kortz Center (exterior) |
| <code>GetKortzSewers</code> | [<code>kortz.interior.sewers</code>](places/kortz-center-sewers.md) | Kortz Center sewers |
| <code>GetMansion1</code> | [<code>mansions.villa.vinewood</code>](places/vinewood-residence.md) | Vinewood Residence |
| <code>GetMansion2</code> | [<code>mansions.villa.richman</code>](places/richman-villa.md) | Richman Villa |
| <code>GetMansion3</code> | [<code>mansions.villa.tongva</code>](places/tongva-estate.md) | Tongva Estate |
| <code>GetMansionBasement1</code> | [<code>mansions.basement.vinewood</code>](places/vinewood-residence-basement.md) | Vinewood Residence basement |
| <code>GetMansionBasement2</code> | [<code>mansions.basement.richman</code>](places/richman-villa-basement.md) | Richman Villa basement |
| <code>GetMansionBasement3</code> | [<code>mansions.basement.tongva</code>](places/tongva-estate-basement.md) | Tongva Estate basement |
| <code>GetMercenariesClubObject</code> | [<code>mercenaries.club.main</code>](places/avenger-operations-club.md) | Avenger operations club (Mercenaries) |
| <code>GetMercenariesFixesObject</code> | [<code>mercenaries.fix.legacy</code>](places/san-andreas-mercenaries-map-fixes.md) | San Andreas Mercenaries map fixes |
| <code>GetMercenariesLabObject</code> | [<code>mercenaries.lab.main</code>](places/mercenaries-lab.md) | Mercenaries lab |
| <code>GetMoneyCarwash</code> | [<code>moneyfronts.carwash.main</code>](places/hands-on-car-wash-back-office.md) | Hands On Car Wash (back office) |
| <code>GetMoneyConstruction</code> | [<code>moneyfronts.event.construction.vinewood</code>](places/construction-site-vinewood-hills-before-the-mansion.md) | Construction site (Vinewood Hills, before the mansion) |
|  | [<code>moneyfronts.event.construction.richman</code>](places/construction-site-richman-before-the-mansion.md) | Construction site (Richman, before the mansion) |
| <code>GetMoneyOffice</code> | [<code>moneyfronts.office.main</code>](places/money-fronts-office-higgins-helitours-smoke-on-the-water.md) | Money Fronts office (Higgins Helitours / Smoke on the Water) |
| <code>GetMpSecurityBillboardsObject</code> | [<code>contract.world.billboards</code>](places/the-contract-billboards.md) | The Contract billboards |
| <code>GetMpSecurityGarageObject</code> | [<code>contract.garage.main</code>](places/agency-vehicle-workshop.md) | Agency vehicle workshop (garage) |
| <code>GetMpSecurityMusicRoofTopObject</code> | [<code>contract.world.musicrooftop</code>](places/music-rooftop-rockford-hills.md) | Music rooftop (Rockford Hills) |
| <code>GetMpSecurityOffice1Object</code> | [<code>contract.agency.rockford</code>](places/agency-rockford-hills.md) | Agency (Rockford Hills) |
| <code>GetMpSecurityOffice2Object</code> | [<code>contract.agency.hawick</code>](places/agency-hawick.md) | Agency (Hawick) |
| <code>GetMpSecurityOffice3Object</code> | [<code>contract.agency.vespucci</code>](places/agency-vespucci-canals.md) | Agency (Vespucci Canals) |
| <code>GetMpSecurityOffice4Object</code> | [<code>contract.agency.littleseoul</code>](places/agency-little-seoul.md) | Agency (Little Seoul) |
| <code>GetMpSecurityStudioObject</code> | [<code>contract.studio.main</code>](places/record-a-studios.md) | Record A Studios |
| <code>GetSmugglerHangarObject</code> | [<code>smuggler.hangar.main</code>](places/hangar.md) | Aircraft hangar |
| <code>GetTunerGarageObject</code> | [<code>tuner.autoshop.main</code>](places/auto-shop.md) | Auto shop |
| <code>GetTunerMeetupObject</code> | [<code>tuner.carmeet.main</code>](places/ls-car-meet.md) | LS Car Meet |
| <code>GetTunerMethLabObject</code> | [<code>tuner.methlab.main</code>](places/meth-lab-los-santos-tuners.md) | Tuners meth lab |
| <code>GetCriminalEnterpriseSmeonFixObject</code> | [<code>enterprises.fix.simeon</code>](places/simeons-showroom-update.md) | Simeon showroom update (Criminal Enterprises) |
| <code>GetCriminalEnterpriseVehicleWarehouseObject</code> | [<code>enterprises.warehouse.vehicles</code>](places/vehicle-warehouse-the-criminal-enterprises.md) | Vehicle warehouse (Criminal Enterprises) |
| <code>GetCriminalEnterpriseWarehouseObject</code> | [<code>enterprises.warehouse.main</code>](places/warehouse-the-criminal-enterprises.md) | Warehouse (Criminal Enterprises) |
| <code>GetGTAOApartmentHi1Object</code> | [<code>gtao.apartment.integrityway</code>](places/high-end-apartment-4-integrity-way-apt-30.md) | High-end apartment (4 Integrity Way, Apt 30) |
| <code>GetGTAOApartmentHi2Object</code> | [<code>gtao.apartment.delperro</code>](places/high-end-apartment-del-perro-heights-apt-7.md) | High-end apartment (Del Perro Heights, Apt 7) |
| <code>GetGTAOHouseHi1Object</code> | [<code>apartment.stilts.wildoats</code>](places/3655-wild-oats-drive.md) | Stilt house (3655 Wild Oats Drive) |
| <code>GetGTAOHouseHi2Object</code> | [<code>apartment.stilts.northconker2044</code>](places/2044-north-conker-avenue.md) | Stilt house (2044 North Conker Avenue) |
| <code>GetGTAOHouseHi3Object</code> | [<code>apartment.stilts.northconker2045</code>](places/2045-north-conker-avenue.md) | Stilt house (2045 North Conker Avenue) |
| <code>GetGTAOHouseHi4Object</code> | [<code>apartment.stilts.hillcrest2862</code>](places/2862-hillcrest-avenue.md) | Stilt house (2862 Hillcrest Avenue) |
| <code>GetGTAOHouseHi5Object</code> | [<code>apartment.stilts.hillcrest2868</code>](places/2868-hillcrest-avenue.md) | Stilt house (2868 Hillcrest Avenue) |
| <code>GetGTAOHouseHi6Object</code> | [<code>apartment.stilts.hillcrest2874</code>](places/2874-hillcrest-avenue.md) | Stilt house (2874 Hillcrest Avenue) |
| <code>GetGTAOHouseHi7Object</code> | [<code>apartment.stilts.milton</code>](places/2117-milton-road.md) | Stilt house (2117 Milton Road) |
| <code>GetGTAOHouseHi8Object</code> | [<code>apartment.stilts.madwayne</code>](places/2113-mad-wayne-thunder-drive.md) | Stilt house (2113 Mad Wayne Thunder Drive) |
| <code>GetGTAOHouseLow1Object</code> | [<code>gtao.apartment.lowend</code>](places/low-end-studio.md) | Low-end studio (GTA Online) |
| <code>GetGTAOHouseMid1Object</code> | [<code>gtao.apartment.midrange</code>](places/mid-range-apartment.md) | Mid-range apartment (GTA Online) |
| <code>GetAmmunationsObject</code> | [<code>world.ammunation.hawick</code>](places/ammu-nation-hawick.md) | Ammu-Nation (Hawick) |
|  | [<code>world.ammunation.lamesa</code>](places/ammu-nation-la-mesa.md) | Ammu-Nation (La Mesa) |
|  | [<code>world.ammunation.littleseoul</code>](places/ammu-nation-little-seoul.md) | Ammu-Nation (Little Seoul) |
|  | [<code>world.ammunation.morningwood</code>](places/ammu-nation-morningwood.md) | Ammu-Nation (Morningwood) |
|  | [<code>world.ammunation.chumash</code>](places/ammu-nation-chumash.md) | Ammu-Nation (Chumash) |
|  | [<code>world.ammunation.route68</code>](places/ammu-nation-route-68.md) | Ammu-Nation (Route 68) |
|  | [<code>world.ammunation.sandyshores</code>](places/ammu-nation-sandy-shores.md) | Ammu-Nation (Sandy Shores) |
|  | [<code>world.ammunation.paleto</code>](places/ammu-nation-paleto-bay.md) | Ammu-Nation (Paleto Bay) |
|  | [<code>world.ammunation.tataviam</code>](places/ammu-nation-tataviam-mountains.md) | Ammu-Nation (Tataviam Mountains) |
|  | [<code>world.ammunation.pillboxrange</code>](places/ammu-nation-with-shooting-range-pillbox-hill.md) | Ammu-Nation with shooting range (Pillbox Hill) |
|  | [<code>world.ammunation.cypressrange</code>](places/ammu-nation-with-shooting-range-cypress-flats.md) | Ammu-Nation with shooting range (Cypress Flats) |
| <code>GetBahamaMamasObject</code> | [<code>world.fix.bahamamamas</code>](places/bahama-mamas-west.md) | Bahama Mamas West |
| <code>GetCargoShipObject</code> | [<code>world.ship.cargo</code>](places/cargo-ship-port-of-los-santos.md) | Cargo ship (Port of Los Santos) |
| <code>GetFloydObject</code> | [<code>story.apartment.floyd</code>](places/floyds-apartment-vespucci-beach.md) | Floyd's apartment (Vespucci Beach) |
| <code>GetFranklinObject</code> | [<code>story.house.franklin</code>](places/franklins-house-vinewood-hills.md) | Franklin's house (Vinewood Hills) |
| <code>GetFranklinAuntObject</code> | [<code>story.house.franklinaunt</code>](places/franklins-aunts-house-strawberry.md) | Franklin's aunt's house (Strawberry) |
| <code>GetGraffitisObject</code> | [<code>world.event.graffiti.bishops</code>](places/graffiti-on-the-bishops-chicken-billboard.md) | Graffiti on Bishop's Chicken billboard |
|  | [<code>world.event.graffiti.maze</code>](places/graffiti-on-the-maze-billboard.md) | Graffiti on Maze billboard |
|  | [<code>world.event.graffiti.ronoil</code>](places/graffiti-on-the-ron-oil-billboard.md) | Graffiti on RON oil billboard |
| <code>GetLesterFactoryObject</code> | [<code>story.factory.lester</code>](places/lesters-factory-la-mesa.md) | Lester's factory (La Mesa) |
| <code>GetMichaelObject</code> | [<code>story.house.michael</code>](places/michaels-house.md) | Michael's house |
|  | [<code>story.garage.michael</code>](places/michaels-garage.md) | Michael's garage |
| <code>GetNorthYanktonObject</code> | [<code>northyankton.map.prologue</code>](places/north-yankton-ludendorff.md) | North Yankton (Ludendorff) |
| <code>GetPillboxHospitalObject</code> | [<code>world.hospital.pillbox</code>](places/pillbox-hill-medical-center.md) | Pillbox Hill Medical Center |
| <code>GetRedCarpetObject</code> | [<code>world.event.redcarpet</code>](places/red-carpet-oriental-theater.md) | Red carpet (Oriental Theater) |
| <code>GetSimeonObject</code> | [<code>story.showroom.simeon</code>](places/premium-deluxe-motorsport-simeon.md) | Premium Deluxe Motorsport (Simeon) |
| <code>GetStripClubObject</code> | [<code>story.club.stripclub</code>](places/vanilla-unicorn.md) | Vanilla Unicorn |
| <code>GetTrevorsTrailerObject</code> | [<code>story.trailer.trevor</code>](places/trevors-trailer-sandy-shores.md) | Trevor's trailer (Sandy Shores) |
| <code>GetUFOObject</code> | [<code>world.event.ufo</code>](places/ufos-hippie-camp-mount-chiliad-fort-zancudo.md) | UFOs (hippie camp, Mount Chiliad, Fort Zancudo) |
| <code>GetZancudoGatesObject</code> | [<code>world.gate.zancudo</code>](places/fort-zancudo-gates-open.md) | Fort Zancudo gates (open) |
| <code>GetFinanceOrganizationObject</code> | <code>sign</code>: [<code>executive.office.arcadius</code>](places/executive-office-arcadius-business-center.md), [<code>executive.office.mazebanktower</code>](places/executive-office-maze-bank-tower.md), [<code>executive.office.lombank</code>](places/executive-office-lombank-west.md), [<code>executive.office.mazebankwest</code>](places/executive-office-maze-bank-west.md) | — |
| <code>GetBikerGangObject</code> | <code>sign</code>: [<code>biker.clubhouse.1</code>](places/clubhouse-1-warehouse.md), [<code>biker.clubhouse.2</code>](places/clubhouse-2-barn.md) | — |

### A bob74_ipl indításkor tölti be, exportobjektum nélkül

| disdev-ipl id | Név |
|---|---|
| [<code>world.fix.jewelry</code>](places/vangelico-jewelry-store-open-before-the-heist.md) | Vangelico jewelry store (open, before the heist) |
| [<code>world.fix.maxrenda</code>](places/max-renda-shop-before-the-refit.md) | Max Renda shop (refit unloaded) |
| [<code>world.fix.unionvault</code>](places/union-depository-vault.md) | Union Depository vault |
| [<code>world.fix.morgue</code>](places/morgue-coroner.md) | Morgue (coroner) |
| [<code>world.fix.cluckinbell</code>](places/cluckin-bell-factory-paleto-bay.md) | Cluckin' Bell factory (Paleto Bay) |
| [<code>world.farm.oneil</code>](places/oneil-ranch.md) | O'Neil ranch |
| [<code>world.fix.fiblobby</code>](places/fib-building-lobby.md) | FIB building lobby (real lobby) |
| [<code>world.fix.fibatrium</code>](places/fib-building-roof-glass.md) | FIB building roof (atrium glass) |
| [<code>world.fix.fibfountain</code>](places/fib-fountain-after-the-construction-site.md) | FIB fountain (after the construction site) |
| [<code>world.fix.billboards</code>](places/updated-billboards.md) | Updated billboards |
| [<code>world.fix.lifeinvader</code>](places/lifeinvader-lobby.md) | Lifeinvader lobby |
| [<code>world.fix.stadium</code>](places/maze-bank-arena-interior.md) | Maze Bank Arena interior |
| [<code>world.fix.joshhouse</code>](places/joshs-house.md) | Josh’s house |
| [<code>world.fix.rivers</code>](places/zancudo-river-and-cassidy-creek-water.md) | Zancudo river and Cassidy Creek water |
| [<code>world.fix.rails</code>](places/railway-tracks-and-train-cars.md) | Railway tracks and train cars |
| [<code>world.fix.docks</code>](places/port-cranes-and-containers.md) | Port cranes and containers |
| [<code>world.fix.misc</code>](places/other-base-map-fixes.md) | Other base map fixes |
| [<code>world.event.ferriswheel</code>](places/del-perro-pier-ferris-wheel-finale.md) | Del Perro pier Ferris wheel (finale animation) |
| [<code>chopshop.fix.base</code>](places/the-chop-shop-map-fixes.md) | The Chop Shop map fixes |
| [<code>bounties.fix.base</code>](places/bottom-dollar-bounties-map-fixes.md) | Bottom Dollar Bounties map fixes |
| [<code>sabotage.fix.base</code>](places/agents-of-sabotage-map-fixes.md) | Agents of Sabotage map fixes |
| [<code>moneyfronts.fix.base</code>](places/money-fronts-map-fixes-and-additions.md) | Money Fronts map fixes and additions |
| [<code>mansions.world.knowaysign</code>](places/knoway-sign.md) | Knoway sign (A Safehouse in the Hills) |
| [<code>kortz.fix.base</code>](places/kortz-center-heist-additions.md) | Kortz Center Heist critical additions |
| [<code>world.fix.bikerdoor</code>](places/biker-door-fix-rancho.md) | Biker door fix (Rancho) |
| [<code>drugwars.fix.base</code>](places/drug-wars-map-fixes.md) | Drug Wars map fixes |
| [<code>cayoperico.mansion.mainland</code>](places/cayo-perico-heist-mansion-richman.md) | Cayo Perico Heist mansion (Richman, mainland) |
| [<code>world.fix.grave</code>](places/closed-grave-harmony.md) | Closed grave (Harmony) |

### Nincs a bob74_ipl-ben

| disdev-ipl id | Név |
|---|---|
| [<code>world.state.trailerpark</code>](places/sandy-shores-trailer-park.md) | Sandy Shores trailer park |
| [<code>world.state.stilthouse</code>](places/stilt-house-above-vinewood-marriage-counseling.md) | Stilt house above Vinewood (Marriage Counseling) |
| [<code>world.state.tanker</code>](places/oil-field-tanker-el-burro-heights.md) | Oil field tanker (El Burro Heights) |
| [<code>world.state.smash2</code>](places/cypress-flats-warehouse-wall.md) | Cypress Flats warehouse wall |
| [<code>world.state.scaffolding</code>](places/vespucci-beach-scaffolding.md) | Vespucci Beach scaffolding |
| [<code>world.state.cargoplane</code>](places/crashed-cargo-plane-alamo-sea.md) | Crashed cargo plane (Alamo Sea) |
| [<code>world.state.planetrench</code>](places/plane-crash-trench-grapeseed.md) | Plane crash trench (Grapeseed) |
| [<code>world.state.paletohouse</code>](places/paleto-bay-house-paleto-score.md) | Paleto Bay house (Paleto Score) |
| [<code>world.state.crimescene</code>](places/vespucci-beach-flat-crime-scene.md) | Vespucci Beach flat (crime scene) |
| [<code>world.state.paletogas</code>](places/paleto-bay-gas-station.md) | Paleto Bay gas station |
| [<code>world.state.chemgrill</code>](places/humane-labs-drain-grill.md) | Humane Labs drain grill |
| [<code>world.state.golfflags</code>](places/golf-course-flags.md) | Golf course flags |
| [<code>mercenaries.avenger.main</code>](places/avenger-san-andreas-mercenaries-interior.md) | Avenger (San Andreas Mercenaries interior) |
| [<code>chopshop.interior.casinobase</code>](places/chop-shop-interior-casino-base.md) | Chop Shop interior (casino base, unmanaged by bob74) |
| [<code>chopshop.interior.counterfeit</code>](places/chop-shop-interior-counterfeit.md) | Chop Shop interior (counterfeit, unmanaged by bob74) |
| [<code>chopshop.interior.warehouse2</code>](places/chop-shop-interior-warehouse-2.md) | Chop Shop interior (warehouse 2, unmanaged by bob74) |
| [<code>chopshop.garage.enhanced</code>](places/the-chop-shop-garage-enhanced.md) | The Chop Shop garage (Enhanced) |
| [<code>bounties.workshop.enhanced</code>](places/bottom-dollar-bounties-workshop-enhanced.md) | Bottom Dollar Bounties workshop (Enhanced) |
| [<code>sabotage.garage.hacker</code>](places/hacker-garage.md) | Hacker garage (unmanaged by bob74) |
| [<code>moneyfronts.studio.low</code>](places/money-fronts-studio-low.md) | Money Fronts studio (low, unmanaged by bob74) |
| [<code>moneyfronts.studio.mid</code>](places/money-fronts-studio-middle.md) | Money Fronts studio (mid, unmanaged by bob74) |
| [<code>mansions.garage.vinewood</code>](places/vinewood-residence-garage.md) | Vinewood Residence garage |
| [<code>mansions.garage.richman</code>](places/richman-villa-garage.md) | Richman Villa garage |
| [<code>mansions.garage.tongva</code>](places/tongva-estate-garage.md) | Tongva Estate garage |
| [<code>yacht.private.01</code>](places/private-yacht-lago-zancudo-1.md) | Private yacht (Lago Zancudo 1) |
| [<code>yacht.private.02</code>](places/private-yacht-lago-zancudo-2.md) | Private yacht (Lago Zancudo 2) |
| [<code>yacht.private.03</code>](places/private-yacht-lago-zancudo-3.md) | Private yacht (Lago Zancudo 3) |
| [<code>yacht.private.04</code>](places/private-yacht-north-chumash-1.md) | Private yacht (North Chumash 1) |
| [<code>yacht.private.05</code>](places/private-yacht-north-chumash-2.md) | Private yacht (North Chumash 2) |
| [<code>yacht.private.06</code>](places/private-yacht-north-chumash-3.md) | Private yacht (North Chumash 3) |
| [<code>yacht.private.07</code>](places/private-yacht-pacific-bluffs-1.md) | Private yacht (Pacific Bluffs 1) |
| [<code>yacht.private.08</code>](places/private-yacht-pacific-bluffs-2.md) | Private yacht (Pacific Bluffs 2) |
| [<code>yacht.private.09</code>](places/private-yacht-pacific-bluffs-3.md) | Private yacht (Pacific Bluffs 3) |
| [<code>yacht.private.10</code>](places/private-yacht-vespucci-beach-1.md) | Private yacht (Vespucci Beach 1) |
| [<code>yacht.private.11</code>](places/private-yacht-vespucci-beach-2.md) | Private yacht (Vespucci Beach 2) |
| [<code>yacht.private.12</code>](places/private-yacht-vespucci-beach-3.md) | Private yacht (Vespucci Beach 3) |
| [<code>yacht.private.13</code>](places/private-yacht-lsia-1.md) | Private yacht (LSIA 1) |
| [<code>yacht.private.14</code>](places/private-yacht-lsia-2.md) | Private yacht (LSIA 2) |
| [<code>yacht.private.15</code>](places/private-yacht-lsia-3.md) | Private yacht (LSIA 3) |
| [<code>yacht.private.16</code>](places/private-yacht-terminal-1.md) | Private yacht (Terminal 1) |
| [<code>yacht.private.17</code>](places/private-yacht-terminal-2.md) | Private yacht (Terminal 2) |
| [<code>yacht.private.18</code>](places/private-yacht-terminal-3.md) | Private yacht (Terminal 3) |
| [<code>yacht.private.19</code>](places/private-yacht-palomino-highlands-1.md) | Private yacht (Palomino Highlands 1) |
| [<code>yacht.private.20</code>](places/private-yacht-palomino-highlands-2.md) | Private yacht (Palomino Highlands 2) |
| [<code>yacht.private.21</code>](places/private-yacht-palomino-highlands-3.md) | Private yacht (Palomino Highlands 3) |
| [<code>yacht.private.22</code>](places/private-yacht-tataviam-mountains-1.md) | Private yacht (Tataviam Mountains 1) |
| [<code>yacht.private.23</code>](places/private-yacht-tataviam-mountains-2.md) | Private yacht (Tataviam Mountains 2) |
| [<code>yacht.private.24</code>](places/private-yacht-tataviam-mountains-3.md) | Private yacht (Tataviam Mountains 3) |
| [<code>yacht.private.25</code>](places/private-yacht-san-chianski-mountain-range-1.md) | Private yacht (San Chianski Mountain Range 1) |
| [<code>yacht.private.26</code>](places/private-yacht-san-chianski-mountain-range-2.md) | Private yacht (San Chianski Mountain Range 2) |
| [<code>yacht.private.27</code>](places/private-yacht-san-chianski-mountain-range-3.md) | Private yacht (San Chianski Mountain Range 3) |
| [<code>yacht.private.28</code>](places/private-yacht-mount-gordo-1.md) | Private yacht (Mount Gordo 1) |
| [<code>yacht.private.29</code>](places/private-yacht-mount-gordo-2.md) | Private yacht (Mount Gordo 2) |
| [<code>yacht.private.30</code>](places/private-yacht-mount-gordo-3.md) | Private yacht (Mount Gordo 3) |
| [<code>yacht.private.31</code>](places/private-yacht-procopio-beach-1.md) | Private yacht (Procopio Beach 1) |
| [<code>yacht.private.32</code>](places/private-yacht-procopio-beach-2.md) | Private yacht (Procopio Beach 2) |
| [<code>yacht.private.33</code>](places/private-yacht-procopio-beach-3.md) | Private yacht (Procopio Beach 3) |
| [<code>yacht.private.34</code>](places/private-yacht-paleto-bay-1.md) | Private yacht (Paleto Bay 1) |
| [<code>yacht.private.35</code>](places/private-yacht-paleto-bay-2.md) | Private yacht (Paleto Bay 2) |
| [<code>yacht.private.36</code>](places/private-yacht-paleto-bay-3.md) | Private yacht (Paleto Bay 3) |
| [<code>afterhours.warehouse.main</code>](places/nightclub-warehouse.md) | Nightclub warehouse |
| [<code>afterhours.terrorbyte.main</code>](places/terrorbyte.md) | Terrorbyte |
| [<code>biker.clubhouse.lost</code>](places/the-lost-mc-clubhouse-east-vinewood.md) | The Lost MC clubhouse (East Vinewood) |
| [<code>doomsday.avenger.main</code>](places/avenger-2017-interior.md) | Avenger (2017 interior) |
| [<code>doomsday.iaa.main</code>](places/iaa-facility-doomsday-heist.md) | IAA facility (Doomsday Heist) |
| [<code>doomsday.iaa.lower</code>](places/iaa-facility-lower-level.md) | IAA facility (lower level) |
| [<code>doomsday.submarine.main</code>](places/submarine-doomsday-heist.md) | Submarine (Doomsday Heist) |
| [<code>doomsday.silo.main</code>](places/underground-base-and-silo-doomsday-heist.md) | Underground base and silo (Doomsday Heist) |
| [<code>arena.arena.main</code>](places/arena-war-arena.md) | Arena War arena |
| [<code>arena.arena.vip</code>](places/arena-war-vip-lounge.md) | Arena War VIP lounge |
| [<code>arena.workshop.main</code>](places/arena-workshop.md) | Arena workshop |
| [<code>arena.workshop.upper</code>](places/arena-workshop-upper-level.md) | Arena workshop (upper level) |
| [<code>executive.warehouse.small</code>](places/special-cargo-warehouse-small.md) | Special cargo warehouse (small) |
| [<code>executive.warehouse.medium</code>](places/special-cargo-warehouse-medium.md) | Special cargo warehouse (medium) |
| [<code>executive.warehouse.large</code>](places/special-cargo-warehouse-large.md) | Special cargo warehouse (large) |
| [<code>gunrunning.moc.main</code>](places/mobile-operations-center.md) | Mobile Operations Center |
| [<code>heist.bank.pacific</code>](places/pacific-standard-bank.md) | Pacific Standard Bank |
| [<code>heist.bank.greatocean</code>](places/fleeca-bank-great-ocean-highway.md) | Fleeca bank (Great Ocean Highway) |
| [<code>heist.police.missionrow</code>](places/mission-row-police-station.md) | Mission Row police station |
| [<code>casinoheist.back.main</code>](places/casino-staff-area.md) | Diamond Casino staff area |
| [<code>casinoheist.tunnel.main</code>](places/casino-tunnel.md) | Diamond Casino tunnel |
| [<code>casinoheist.hotel.main</code>](places/diamond-casino-hotel-floor-heist.md) | Diamond Casino hotel floor (heist) |
| [<code>casinoheist.utility.main</code>](places/diamond-casino-utility-rooms-heist.md) | Diamond Casino utility rooms (heist) |
| [<code>casinoheist.shaft.main</code>](places/diamond-casino-lift-shaft-heist.md) | Diamond Casino lift shaft (heist) |
| [<code>yacht.cayo.01</code>](places/cayo-perico-heist-yacht-1.md) | Cayo Perico Heist yacht (1) |
| [<code>yacht.cayo.02</code>](places/cayo-perico-heist-yacht-2.md) | Cayo Perico Heist yacht (2) |
| [<code>yacht.cayo.03</code>](places/cayo-perico-heist-yacht-3.md) | Cayo Perico Heist yacht (3) |
| [<code>cayoperico.vault.main</code>](places/compound-vault-cayo-perico.md) | Compound vault (Cayo Perico) |
| [<code>cayoperico.office.main</code>](places/compound-office-cayo-perico.md) | Compound office (Cayo Perico) |
| [<code>cayoperico.storage.north</code>](places/compound-storage-1-cayo-perico.md) | Compound storage 1 (Cayo Perico) |
| [<code>cayoperico.storage.west</code>](places/compound-storage-2-cayo-perico.md) | Compound storage 2 (Cayo Perico) |
| [<code>cayoperico.storage.east</code>](places/compound-storage-3-cayo-perico.md) | Compound storage 3 (Cayo Perico) |
| [<code>cayoperico.hangar.airstrip</code>](places/airstrip-hangar-cayo-perico.md) | Airstrip hangar (Cayo Perico) |
| [<code>yacht.agency.01</code>](places/the-contract-yacht-1.md) | The Contract yacht (1) |
| [<code>yacht.agency.02</code>](places/the-contract-yacht-2.md) | The Contract yacht (2) |
| [<code>contract.warehouse.main</code>](places/agency-warehouse.md) | Agency warehouse |
| [<code>summer.yacht.lost</code>](places/the-lost-mc-yacht.md) | The Lost MC yacht |

## Miért a DisDev IPL a bob74_ipl helyett

A [bob74_ipl](https://github.com/Bob74/bob74_ipl) Bob74 munkája, a FiveM történelmi IPL-betöltője, és az a referencia, amelyet helyszínről helyszínre tanulmányoztunk. A DisDev IPL megtartja, amit csinál, és az alábbiakat adja hozzá. A számokat a katalógusunkban és a bob74_ipl 2.7.1 verziójában számoltuk (2026-12-15).

|  | bob74_ipl | DisDev IPL | Hogyan számoltunk |
|---|---:|---:|---|
| **Helyszínek** | 172 | **270** (+98) | A katalógusunk bejegyzései; a bob74_ipl esetén azok, amelyek forrásai egy bob74_ipl fájlt neveznek meg (nyitott pull requestek nélkül). |
| **Entity setek** | 870 | **1292** (+422) | A katalógusunk különböző entity set nevei; a bob74_ipl esetén azok, amelyek a Lua fájljaiban is szerepelnek. |
| **IPL nevek** | 363 | **679** (+316) | A katalógusunk különböző IPL nevei; a bob74_ipl esetén azok, amelyek a Lua fájljaiban is szerepelnek. |
| **Jachtok** | 2 | **44** (+42) | Helyszínek, amelyek azonosítójában szerepel a „yacht”; a bob74_ipl esetén azok, amelyeket betölt. |
| **A történet világállapotai** | 0 | **12** (+12) | <code>world.state.*</code> helyszínek (a történet küldetései által beállított térképállapotok); a bob74_ipl esetén azok, amelyeket betölt. |

### Amit a DisDev IPL hozzáad

- **Játékon belüli menü `/ipl`**: minden helyszín a játék képeivel (galéria), egy helyszíni panel a módosításhoz és a saját scriptbe másolható kód.
- **A szerver által mentett beállítások**: amit a menüben, a konzolban vagy az API-val választasz, újraindítás után is megmarad, fájlszerkesztés nélkül.
- **Több helyszín**: magánjachtok, Terrorbyte, Avenger, a Doomsday tengeralattjárója, silója és IAA-ja, a Cayo Perico-i birtok, az Arena War arénája és műhelye, a Diamond Casino-rablás hátsó részei, árkádgépek, a történet világállapotai.
- **Játékforrások minden helyszínhez**: minden bejegyzés megnevezi, honnan származnak az adatai (a játék fájljai és scriptjei), és automatikus ellenőrzések (katalógusformátum, helyszínek, offline tesztek) futnak minden változtatáskor.
- **Opciók csak a megfelelő stílusban**: egy opciót, amely a játékban csak néhány stílusban létezik, csak azokban kínálunk.
- **Teleport padlóra**: a mért belépési pont, egyébként a helyszín alatt talált padló.
- **Dokumentált exportok**: 9 szerver- és 10 kliensexport, egyetlen forma minden helyszínhez, mindegyik aláírással és példával a [Fejlesztői API](api.md) oldalon.
- **Hibakereső eszközök**: `/ipldebug` a `dump` (minden környező helyszín állapota), `entry` (belépési pont mérése), `find` (egy modell legközelebbi térképobjektuma) és `pictures` parancsokkal.
- **Dokumentációs oldal 14 nyelven**; a játékon belüli menü angolul és franciául.

### Átállás a bob74_ipl-ről 2 perc alatt

A `server.cfg` fájlban töröld az `ensure bob74_ipl` sort, és add hozzá az `ensure disdev-ipl` sort: a normál világ minden helyszíne az alapértelmezett stílusával töltődik be, más teendő nincs. A bob74_ipl objektumainak (`exports.bob74_ipl:GetXxxObject()`) nincs azonos nevű másolata: mindegyik egy katalógusazonosítónak felel meg, és a `SetStyle(id, choices)` váltja fel a stílushívásait. Az [átállási oldal](migrate-from-bob74.md) megadja minden objektum azonosítóját.
