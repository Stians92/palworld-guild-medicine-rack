local path = "mod/Scripts/main.lua"
local file = assert(io.open(path, "rb"))
local source = file:read("*a")
file:close()

assert(source:find("LoopInGameThreadWithDelay(Config.SNAPSHOT_TICK_MS", 1, true),
    "runtime loop must use the amortized snapshot interval")
assert(not source:find("LoopInGameThreadWithDelay(Config.BALANCE_INTERVAL_MS", 1, true),
    "runtime must not resolve every rack in a five-second callback")
assert(not source:find("LoopAsync", 1, true),
    "runtime must not execute Lua on UE4SS's async thread")
assert(not source:find("ExecuteInGameThread(", 1, true),
    "runtime must not queue a second game-thread callback from its loop")
assert(not source:find("FindAllOf", 1, true),
    "runtime must use stream-in hooks instead of global object scans")
assert(source:find("Defs.MEDICINE_RACK_CLASSES", 1, true),
    "runtime must target the medicine rack class list")
assert(not source:find("Defs.FEED_BOX_CLASSES", 1, true),
    "runtime must not target feed box classes")

print("runtime_policy_spec.lua: all tests passed")
