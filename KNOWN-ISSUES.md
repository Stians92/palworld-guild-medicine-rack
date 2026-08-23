# Known issues

## Filter identifiers are unknown

The beta accepts only an empty, successfully read filter deny-list. Any
non-empty list fails closed until its medicine-rack semantics are observed.

## Drug item category is not yet verified

The three vanilla medical-supply grades tested so far all report Palworld item
`TypeB` 60 (`Medicine`). The runtime also permits `TypeB` 61 (`Drug`), inherited
from the intended rack scope, but no item in that category has been moved yet.

## Multiplayer coverage is incomplete

Single-player/listen-host behavior is verified, including racks at separate
bases. An unmodded co-op guest and a dedicated server have not yet been tested.
