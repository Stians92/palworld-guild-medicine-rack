# Steam Workshop listing

**Title:** Guild Medicine Rack Sync

**Short description:** Automatically distribute medical supplies among your
guild's vanilla Medicine Racks—even across bases.

## Description (Steam BBCode)

[h1]Guild Medicine Rack Sync[/h1]

Keep your guild's medical supplies distributed without manually visiting every
base. Guild Medicine Rack Sync periodically balances each medicine type among
the vanilla Medicine Racks owned by the same guild.

It adds no building, recipe, or custom inventory. Your existing Medicine Racks
retain their normal interface and behavior.

[h2]Features[/h2]
[list]
[*]Balances Herbs, Medical Supplies, and High Grade Medical Supplies.
[*]Works between Medicine Racks at the same base or different bases.
[*]Keeps guild inventories isolated from one another.
[*]Supports empty destination racks and newly built racks.
[*]Runs on the authoritative host/server; other players use ordinary vanilla inventories.
[*]Uses conservative readiness checks and verifies every submitted transfer.
[/list]

[h2]How it works[/h2]

Each medicine type is divided as evenly as possible among eligible loaded racks.
Unavoidable remainders are assigned deterministically. The mod snapshots one
rack every half-second, plans approximately every five seconds, and submits at
most one transfer per pass, so large imbalances settle gradually.

The first balance waits for several stable world scans—normally around 40
seconds—to avoid moving inventory while a world is still loading. Building or
removing a rack triggers a shorter readiness check.

[h2]Installation[/h2]
[list=1]
[*]Subscribe to [url=https://steamcommunity.com/sharedfiles/filedetails/?id=3625223587]UE4SS[/url].
[*]Subscribe to Guild Medicine Rack Sync.
[*]Enable both items in Palworld's Mods menu and restart the game.
[/list]

For co-op, install the mod on the player hosting the world. Do not install both
Workshop and manual copies on the same host.

[h2]Beta status[/h2]

Version 0.1.0-beta.3 fixes a crash when loading a world with UE4SS 4.0.0.

Version 0.1.0-beta.2 has been tested on a listen host with two and three racks,
empty destinations, live construction/removal, all three medical-supply grades,
and racks at separate bases. The inventory synchronization engine is shared
with the released Guild Feed Box Sync mod.

An unmodded co-op guest and a dedicated server have not yet been separately
validated for this target. Please include relevant [GuildMedicineRack] lines
from UE4SS.log when reporting a beta issue.

[h2]Compatibility[/h2]

This is a server-oriented UE4SS Lua mod. Mods that replace Medicine Rack actors,
containers, filters, or native inventory operations may conflict.

Guild Medicine Rack Sync is an unofficial fan-made mod and is not affiliated
with Pocketpair.

## Publication checklist

- Upload `dist/GuildMedicineRack-0.1.0-beta.3-workshop/` with the official uploader.
- Set UE4SS (Workshop item `3625223587`) as a required Workshop item.
- Add real in-game screenshots showing the source imbalance and balanced racks.
- Link the GitHub repository and issue tracker after publication.
