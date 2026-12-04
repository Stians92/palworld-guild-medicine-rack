# Guild Medicine Rack Sync user guide

The mod periodically distributes each eligible medicine item as evenly as
possible between loaded vanilla Medicine Racks belonging to the same guild.
Racks outside a valid base or without resolved guild ownership are ignored.

The mod supports Palworld `Medicine` and `Drug` item categories only. It
does not add a shared UI or new building and does not intentionally cross guild
boundaries. Only the authoritative host/server should submit inventory moves.

Syncing starts about 45 seconds after loading a world. If nothing moves, search
`UE4SS.log` for `[GuildMedicineRack]`. A line reporting an unexpected filter
deny-list is worth reporting as an issue; the runtime rejects that destination
rather than guessing.

As with any inventory mod, back up important saves.
