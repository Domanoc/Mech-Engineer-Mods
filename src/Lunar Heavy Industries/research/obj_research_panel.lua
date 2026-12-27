
---Gets the ModFramework.
---Makes sure the require exception is handled is the framework cant be found.
---
---When the framework cant be found, a message is shown and then the game is close by forcing an error. This to prevent error message spam.
---@return ModFramework
function GetModFramework()
	local isLoaded = variable_global_get("IsModFrameworkLoaded")
    local ok, mod = pcall(require, "ModFramework")
    if (not ok or isLoaded ~= true) then
        local spacerLine = "\n###################################################\n"
		local info = debug.getinfo(2, "Sl")
		local caller = info.short_src:gsub("/","\\")
		local callerPrint = "Called from: " ..caller.." line: "..info.currentline
		local prefix = "MOD FRAMEWORK ERROR"..spacerLine
		local suffix = spacerLine..callerPrint..spacerLine..debug.traceback("Error", 2).."\n\n"
		local message = "Cannot find the ModFramework!!\n"
		message = message.."The ModFramework should be the first in the mod load order, please check and correct the mod load order."
		message = message..spacerLine.."The mod will now purposefully make the game crash to prevent error message spam."
		show_message(prefix..message..suffix)

		--We force the game to crash
		--if not the game will spam messages for every call it can make
		sprite_merge(-999, -999)
    end
    return mod
end

---One time script when the game is started
---@param q game_obj_research_panel
---@param v_modid string
function create(q, v_modid)
	--load the mod framework as a global for use within this file
	Mod = GetModFramework()

	--path to the mod folder
	local modFilepath = Mod.Common.GetModPath()

	--load needed types
	local componentTypes = Mod.Types.ComponentTypes
	local baseResearchResNumbers = Mod.Types.BaseResearchResNumbers

	--Cabins
	local unlock = Mod.Common.GetModdedComponent("cabin_tier2", componentTypes.Cabin)
	Mod.Research.AddUnlock(baseResearchResNumbers.CABIN_1_REINFORCED_FRAME, unlock)

    unlock = Mod.Common.GetModdedComponent("cabin_tier3", componentTypes.Cabin)
	Mod.Research.AddUnlock(baseResearchResNumbers.CABINS_2_AND_3, unlock)
    unlock = Mod.Common.GetModdedComponent("cabin_tier4", componentTypes.Cabin)
	Mod.Research.AddUnlock(baseResearchResNumbers.CABINS_2_AND_3, unlock)

    unlock = Mod.Common.GetModdedComponent("cabin_tier5", componentTypes.Cabin)
	Mod.Research.AddUnlock(baseResearchResNumbers.CABINS_4_AND_5, unlock)
    unlock = Mod.Common.GetModdedComponent("cabin_tier6", componentTypes.Cabin)
	Mod.Research.AddUnlock(baseResearchResNumbers.CABINS_4_AND_5, unlock)

	--Motors
	unlock = Mod.Common.GetModdedComponent("motor_tier2", componentTypes.Motor)
	Mod.Research.AddUnlock(baseResearchResNumbers.FIRST_GENERATION_ENGINE, unlock)

	unlock = Mod.Common.GetModdedComponent("motor_tier3", componentTypes.Motor)
	Mod.Research.AddUnlock(baseResearchResNumbers.FOURTH_GENERATION_ENGINE, unlock)

	unlock = Mod.Common.GetModdedComponent("motor_tier4", componentTypes.Motor)
	Mod.Research.AddUnlock(baseResearchResNumbers.THIRD_GENERATION_ENGINE, unlock)

	unlock = Mod.Common.GetModdedComponent("motor_tier5", componentTypes.Motor)
	Mod.Research.AddUnlock(baseResearchResNumbers.FIFTH_GENERATION_ENGINE, unlock)

	unlock = Mod.Common.GetModdedComponent("motor_tier6", componentTypes.Motor)
	Mod.Research.AddUnlock(baseResearchResNumbers.SIXTH_GENERATION_ENGINE, unlock)

	--Reactors
	unlock = Mod.Common.GetModdedComponent("ice_reactor", componentTypes.Reactor)
	Mod.Research.AddUnlock(baseResearchResNumbers.FIRST_GENERATION_ENGINE, unlock)

	unlock = Mod.Common.GetModdedComponent("fission_reactor", componentTypes.Reactor)
	Mod.Research.AddUnlock(baseResearchResNumbers.NUCLEAR_REACTOR, unlock)

	unlock = Mod.Common.GetModdedComponent("fusion_reactor", componentTypes.Reactor)
	Mod.Research.AddUnlock(baseResearchResNumbers.THERMONUCLEAR_REACTOR, unlock)

	--Weapons
	unlock = Mod.Common.GetModdedComponent("calliope", componentTypes.Weapon)
	Mod.Research.AddUnlock(baseResearchResNumbers.ROCKET_LAUNCH, unlock)
end

---if activated = true
---@param q any
function step(q)
end

---if activated = true
---@param q any
function draw(q)
end