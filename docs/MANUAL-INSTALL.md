# Manual installation

Guild Medicine Rack Sync is a UE4SS Lua mod and does not require a `.pak`.

1. Install exactly one Palworld-compatible UE4SS distribution.
2. Close Palworld.
3. Extract `GuildMedicineRack-<Version>-manual.zip` into the active UE4SS
   `Mods` directory, preserving the outer `GuildMedicineRack` directory.
4. Confirm this file exists:
   `Mods\GuildMedicineRack\Scripts\main.lua`.
5. Restart Palworld.

Do not install both a Workshop copy and a manual copy. On startup, search
`UE4SS.log` for `[GuildMedicineRack]`. The first automatic move waits for
multiple stable inventory passes and normally takes roughly 40 seconds.

To upgrade, close Palworld, remove only the existing `GuildMedicineRack`
directory from the active UE4SS `Mods` directory, and extract the replacement.

To uninstall, close Palworld and remove only that same `GuildMedicineRack`
directory. The mod adds no custom items or buildings to the save.
