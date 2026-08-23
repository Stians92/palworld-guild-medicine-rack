# Alpha validation plan

- Confirm capture of `BP_BuildObject_PalMedicineBox_C` actors.
- Confirm concrete model, container, base, guild, slots, and filters resolve.
- Verify one small same-base medicine transfer and both endpoint deltas.
- Verify `Medicine` (60) and `Drug` (61) items independently.
- Verify large stacks, empty destination slots, construction, destruction, and
  restart recovery.
- Verify racks at separate bases belonging to the same guild.
- Verify unresolved ownership never crosses guild boundaries.
- Complete listen-host, unmodded-client, and dedicated-server checks before a
  stable release.
