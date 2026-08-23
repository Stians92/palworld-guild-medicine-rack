# Guild Medicine Rack Sync alpha guide

The mod periodically distributes each eligible medicine item as evenly as
possible between loaded vanilla Medicine Racks belonging to the same guild.
Racks outside a valid base or without resolved guild ownership are ignored.

This alpha supports Palworld `Medicine` and `Drug` item categories only. It
does not add a shared UI or new building and does not intentionally cross guild
boundaries. Only the authoritative host/server should submit inventory moves.

For the first test, use two racks in one base, one medicine type, and an obvious
imbalance. Wait at least 45 seconds after loading. Search `UE4SS.log` for
`[GuildMedicineRack]` if nothing moves. A line reporting an unexpected filter
deny-list is a useful alpha finding; the runtime rejects that destination rather
than guessing.

Back up important saves before testing an alpha inventory mod.
