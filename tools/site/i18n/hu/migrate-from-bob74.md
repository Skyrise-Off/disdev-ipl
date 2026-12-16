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

@@BOB74_TABLE@@

@@WHY@@
