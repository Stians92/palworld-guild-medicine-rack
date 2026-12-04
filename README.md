# Guild Medicine Rack Sync

Guild Medicine Rack Sync is a server-oriented Palworld UE4SS Lua mod that
redistributes medicine between vanilla Medicine Racks owned by the same guild.
It reuses the synchronization, readiness, ownership, and native container-move
code proven by Guild Feed Box Sync while targeting `BP_BuildObject_PalMedicineBox_C`.

## Status

Version `0.1.0` is the first stable release, after the beta had been in use on
the Workshop for several months. It fixes a crash on world load with UE4SS
4.0.0, which the UE4SS Workshop item updated to in December 2026, and is
otherwise identical to `0.1.0-beta.2`. That version was validated in a
single-player/listen-host world.
The test covered two and three racks, empty destinations, live rack construction
and removal, racks at separate bases, and three medicine grades (`Herbs`,
`Medicines`, and `LuxuryMedicines`). Every submitted move observed in the log
was verified from a destination inventory increase.

The mod deliberately fails closed:

- only Palworld item `TypeB` values `Medicine` (60) and `Drug` (61) participate;
  all three tested medical-supply grades report `Medicine` (60), while `Drug`
  compatibility remains provisional;
- racks without a valid base, guild, container, snapshot, or server authority
  do not participate;
- a failed filter read or any unexpected non-empty filter deny-list prevents a
  rack from receiving items;
- moves use the same native exact-slot request, endpoint revalidation, result
  verification, cooldown, and readiness delay as Guild Feed Box Sync.

## Development install

Install UE4SS for Palworld (Workshop item `3625223587`), then run:

```powershell
.\tools\deploy.ps1
```

The script installs the development copy as `GuildMedicineRackDev` in the active
UE4SS Mods directory. Restart Palworld after every deployment.

For a non-default Palworld installation:

```powershell
.\tools\deploy.ps1 -PalworldPath "D:\SteamLibrary\steamapps\common\Palworld"
```

## Initial test

1. Back up the save and use a disposable or non-critical world.
2. Build at least two Medicine Racks owned by the same guild and base.
3. Put an uneven quantity of one medicine in the racks.
4. Restart or load the world, then wait at least 45 seconds without rebuilding
   either rack.
5. Inspect `UE4SS.log` for `[GuildMedicineRack]` and check both inventories.
6. Repeat with racks at different bases, then with another medicine type.

The runtime snapshots one rack every 500 ms, plans every five seconds, and
submits at most one native transfer per pass. It is periodic redistribution,
not a virtual shared inventory, so larger imbalances settle over time.

Please retain the relevant `[GuildMedicineRack]` log lines when reporting a
test result, including whether the inventories changed as expected.

## Tests and packaging

Run the Lua tests with Lua 5.4:

```powershell
lua .\tests\balance_spec.lua
lua .\tests\identity_spec.lua
lua .\tests\runtime_policy_spec.lua
lua .\tests\runtime_behavior_spec.lua
```

Build Workshop and manual archives with:

```powershell
.\tools\package.ps1
```

Generated archives and SHA-256 files are written to `dist/`.

## Credits

The synchronization implementation originates from Guild Feed Box Sync. This
project is an independent product with its own package name and version series.

Guild Medicine Rack Sync is an unofficial fan-made mod and is not affiliated
with Pocketpair.
