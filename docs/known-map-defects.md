# Known defects of the game map

Holes in the collision, missing props and closed doors of the GTA V map that DisDev IPL does **not** fix yet. Each one
will be fixed with our own work only: no file of another resource is copied or shipped. Help is welcome
([CONTRIBUTING.md](../CONTRIBUTING.md)).

Ways to fix one, simplest first:

- **(a)** catalogue data and natives: load or remove an IPL of the game, `hideModel:`, `object:`, an entity set. No
  streamed file.
- **(b)** a map file of our own (ymap written from public game data).
- **(c)** collision or 3D model to rebuild: **needs a 3D editor**. This would add a `stream/` folder, built from the
  game files of the person who makes it.

Positions are measured in game with `/ipldebug find <model> [radius]` (debug tool: `setr disdev_ipl_debug true` and the
ACE `command.ipldebug`). It prints the `hideModel:` and `object:` tags ready for `special`
([catalogue-format.md](catalogue-format.md)). It finds objects only (doors, props), not static buildings.

Coordinates: `~` = area of the map sector (from the name of the game collision file), still to locate in game.

| # | Game file | Defect | Where | Way | State |
|---|---|---|---|---|---|
| 1 | collision `vb_20_0` | hole in the side wall of a beach building: the player walks through | Vespucci Beach ~ -1290, -1250 | (c) | needs a 3D editor |
| 2 | collision `bh1_14_0` | hole in the collision of sector bh1_14 | Rockford Hills / Burton ~ -700, -300 | (c) | needs a 3D editor, exact place to find |
| 3 | collision `hei_bh1_20_0` | garage wall without collision | Rockford Hills / Burton, sector bh1_20 (to find) | (c) | needs a 3D editor |
| 4 | collision `hei_ap1_03_4` | roof of the airport control tower: the player falls through | LSIA, sector ap1_03 ~ -900, -2300 | (c) | needs a 3D editor |
| 5 | collision `po1_05_4` | wall without collision near the docks | Port of Los Santos, sector po1_05 ~ 200, -2950 | (c) | needs a 3D editor |
| 6 | collision `hei_ch3_08_17` | wall of the Mirror Park dam without collision | Mirror Park, sector ch3_08 (to find) | (c) | needs a 3D editor |
| 7 | collision `hei_ch3_12_16` | holes in the ground around the Lost MC compound (since the Diamond Casino update) | East Vinewood ~ 985, -120, 74 | (c) | needs a 3D editor |
| 8 | collision `hei_ch3_12_17` | same, another part of the compound | East Vinewood ~ 985, -120, 74 | (c) | needs a 3D editor |
| 9 | map | small triangular hole in the ground just outside the wall of the Lost MC | East Vinewood ~ 985, -120, 74 | (a) `object:` of a ground prop of the game over the hole, on `world.fix.*` | position and prop to measure in game |
| 10 | collision `id2_18_1` | holes in the collision of an industrial building | near Lester's factory ~ 716, -962 | (c) | needs a 3D editor |
| 11 | collision `lr_cs4_04_0` | boathouse door with a wrong collision | Sandy Shores, sector cs4_04 ~ 1590, 3830 | (c) | needs a 3D editor |
| 12 | collision `lr_cs4_10_3` | roof of the 24/7 without collision | Sandy Shores ~ 1960, 3740, 32 | (c) | needs a 3D editor |
| 13 | collision `m24_2_garment_factory_1` | invisible wall in front of the door of the garment factory, brought by the IPL `m24_2_garment_factory` (loaded by `sabotage.factory.main`) | 718.1, -975.5, 25.5 | (a) to try: also load `m24_2_garment_factory_door` (door of the game at the same place), so that the collision matches a door the player sees; else (c) | to test in game; may conflict with `id2_14_during_door` (same door, loaded by `world.fix.*`) |
| 14 | map `m23_2_cargoship` | gangway door of the cargo ship closed for good | Chop Shop cargo ship, gangway -398.2, -4118.9, 25.5 | (a) `hideModel:m23_2_int5_m232_door@...` (open way), or hidden + `object:` of the game door `m23_2_prop_m32_shipdoor_01a`, on `chopshop.ship.cargo` | to measure in game (`/ipldebug find m23_2_int5_m232_door 40`) |
| 15 | archetypes `m23_2_mp2023_02_dlc_int_5` | same defect seen from inside the ship (`m23_2_dlc_int_ship`) | same | handled with 14 | same |
| 16 | archetypes `v_int_24` | living room of Franklin: the coffee table is missing (only its shadow is left), the sofa is another one | Franklin's house, Vinewood Hills 3.2, 529.8, 169.6 | (a) `object:v_24_llga_mesh_coffeetable@...` and `object:v_24_lgb_mesh_sofa@...` (models of the game) on `story.house.franklin` | to measure in game; (c) if these models do not fit |
| 17 | model of the former sofa | no longer in the game | same | handled with 16 | same |
| 18 | model of the former coffee table | no longer in the game | same | handled with 16 | same |
| 19 | model `prop_palm_fan_04_d` | palm tree with a hole in its trunk | everywhere this palm tree stands | (c); a local `CREATE_MODEL_SWAP` to `prop_palm_fan_04_c` would work but changes the look | needs a 3D editor |
