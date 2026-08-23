-- All Palworld-facing names live here. Manifest/header evidence was checked
-- against the locally installed 2026-08-05 Palworld build. Runtime behavior
-- remains alpha until the medicine rack transfer path is verified in game.

local Defs = {}

-- VERIFIED asset path and generated actor class name.
Defs.MEDICINE_RACK_CLASSES = {
    {
        class = "BP_BuildObject_PalMedicineBox_C",
        path = "/Game/Pal/Blueprint/MapObject/BuildObject/BP_BuildObject_PalMedicineBox.BP_BuildObject_PalMedicineBox_C",
    },
}

-- VERIFIED by the sibling Pin Pal mod on Palworld 0.7.x.
Defs.BASE_CAMP_CLASS = "PalBaseCampModel"
Defs.CONCRETE_MODEL_BASE_CLASS = "PalMapObjectConcreteModelBase"

-- CANDIDATE access paths. Discovery tries each without assuming one succeeds.
Defs.MODEL_FUNCTIONS = { "TryGetConcreteModel", "GetConcreteModel" }
Defs.MODEL_PROPERTIES = { "ConcreteModel", "Model", "MapObjectModel" }
Defs.OWNER_MODEL_FUNCTIONS = { "GetOwnerModel", "GetMapObjectModel", "GetModel" }
Defs.OWNER_MODEL_PROPERTIES = { "OwnerModel", "MapObjectModel", "Model" }
Defs.CONTAINER_MODULE_FUNCTIONS = { "GetItemContainerModule" }
Defs.CONTAINER_MODULE_PROPERTIES = { "ItemContainerModule" }
Defs.CONTAINER_FUNCTIONS = { "GetContainer" }
Defs.CONTAINER_PROPERTIES = { "Container" }
Defs.CONTAINER_ACCESS_FUNCTIONS = { "GetItemContainerAccess", "GetItemChestContainerAccess" }
Defs.CONTAINER_MANAGER_CLASSES = { "BP_PalItemContainerManager_C", "PalItemContainerManager" }
Defs.NETWORK_TRANSMITTER_CLASSES = { "BP_PalNetworkTransmitter_C", "PalNetworkTransmitter" }
Defs.KISMET_GUID_LIBRARY = "/Script/Engine.Default__KismetGuidLibrary"
Defs.BASE_FUNCTIONS = { "GetBaseCampModelBelongTo", "GetBaseCampModel" }
Defs.BASE_PROPERTIES = { "BaseCampModel", "BelongToBaseCampModel" }
Defs.GUILD_FUNCTIONS = { "GetGroupIdBelongTo", "GetOwnerGroupId", "GetGroupId", "GetGuildId" }
Defs.GUILD_PROPERTIES = { "OwnerGroupId", "GroupId", "GuildId", "OwnerGuildId" }

Defs.SLOT_ARRAY_PROPERTIES = { "ItemSlotArray", "Slots", "ItemSlots" }

-- VERIFIED enum values from Pal_enums.hpp. The alpha intentionally balances
-- only medicine categories even if an unexpected item exists in a rack.
Defs.ALLOWED_ITEM_TYPE_B = { [60] = true, [61] = true }

return Defs
