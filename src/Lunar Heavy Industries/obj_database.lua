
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
---@param q game_obj_database
---@param v_modid string
function create(q,v_modid)
	--load the mod framework as a global for use within this file
	Mod = GetModFramework()

	--path to the mod folder
	local modFilepath = Mod.Common.GetModPath()

	--load needed types
	local componentSizes = Mod.Types.ComponentSizes
	local reactorTypes = Mod.Types.ReactorTypes
	local weaponTypes = Mod.Types.WeaponTypes

	--Motors
	Mod.Database.AddMotor({
		ReferenceName = 	"motor_tier1",	  	  --The reference name of the motor, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    true,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    5,					  --The amount of metallite needed to produce this motor
		PriceBjorn = 	    1,					  --The amount of bjorn needed to produce this motor
		PriceMunilon =      0,					  --The amount of munilon needed to produce this motor
		PriceSkalaknit =    3,					  --The amount of skalaknit needed to produce this motor
		PriceStaff = 	    2,					  --The amount of staff needed to produce this motor
		ProductionDays =    1,					  --The amount of days it takes to produce this motor 
		Weight = 			1,					  --The base weight of the motor.
		EnergyCost = 		3,					  --The amount of energy is needed to run this motor.
		Power = 			50,					  --The amount of carry weight this motor adds.
		Speed = 			1,					  --The base speed of the motor.
		SpritePathProduction = modFilepath.."sprites\\motor_tier1.png",	--The filepath for the motor's production sprite. Used on the production tab. (expected 28x17 pixels)
	})

	Mod.Database.AddMotor({
		ReferenceName = 	"motor_tier2",	  	  --The reference name of the motor, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    35,					  --The amount of metallite needed to produce this motor
		PriceBjorn = 	    4,					  --The amount of bjorn needed to produce this motor
		PriceMunilon =      5,					  --The amount of munilon needed to produce this motor
		PriceSkalaknit =    10,					  --The amount of skalaknit needed to produce this motor
		PriceStaff = 	    10,					  --The amount of staff needed to produce this motor
		ProductionDays =    1,					  --The amount of days it takes to produce this motor 
		Weight = 			6,					  --The base weight of the motor.
		EnergyCost = 		4,					  --The amount of energy is needed to run this motor.
		Power = 			70,					  --The amount of carry weight this motor adds.
		Speed = 			4,					  --The base speed of the motor.
		SpritePathProduction = modFilepath.."sprites\\motor_tier2.png",	--The filepath for the motor's production sprite. Used on the production tab. (expected 28x17 pixels)
	})

	Mod.Database.AddMotor({
		ReferenceName = 	"motor_tier3",	  	  --The reference name of the motor, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    50,				  --The amount of metallite needed to produce this motor
		PriceBjorn = 	    2,					  --The amount of bjorn needed to produce this motor
		PriceMunilon =      55,					  --The amount of munilon needed to produce this motor
		PriceSkalaknit =    5,					  --The amount of skalaknit needed to produce this motor
		PriceStaff = 	    15,					  --The amount of staff needed to produce this motor
		ProductionDays =    1,					  --The amount of days it takes to produce this motor 
		Weight = 			12,					  --The base weight of the motor.
		EnergyCost = 		8,					  --The amount of energy is needed to run this motor.
		Power = 			55,					  --The amount of carry weight this motor adds.
		Speed = 			40,					  --The base speed of the motor.
		SpritePathProduction = modFilepath.."sprites\\motor_tier3.png",	--The filepath for the motor's production sprite. Used on the production tab. (expected 28x17 pixels)
	})

	Mod.Database.AddMotor({
		ReferenceName = 	"motor_tier4",	  	  --The reference name of the motor, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    150,				  --The amount of metallite needed to produce this motor
		PriceBjorn = 	    7,					  --The amount of bjorn needed to produce this motor
		PriceMunilon =      5,					  --The amount of munilon needed to produce this motor
		PriceSkalaknit =    17,					  --The amount of skalaknit needed to produce this motor
		PriceStaff = 	    15,					  --The amount of staff needed to produce this motor
		ProductionDays =    2,					  --The amount of days it takes to produce this motor 
		Weight = 			6,					  --The base weight of the motor.
		EnergyCost = 		5,					  --The amount of energy is needed to run this motor.
		Power = 			92,					  --The amount of carry weight this motor adds.
		Speed = 			5,					  --The base speed of the motor.
		SpritePathProduction = modFilepath.."sprites\\motor_tier4.png",	--The filepath for the motor's production sprite. Used on the production tab. (expected 28x17 pixels)
	})

	Mod.Database.AddMotor({
		ReferenceName = 	"motor_tier5",	  	  --The reference name of the motor, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    50,					  --The amount of metallite needed to produce this motor
		PriceBjorn = 	    50,					  --The amount of bjorn needed to produce this motor
		PriceMunilon =      100,				  --The amount of munilon needed to produce this motor
		PriceSkalaknit =    70,					  --The amount of skalaknit needed to produce this motor
		PriceStaff = 	    40,					  --The amount of staff needed to produce this motor
		ProductionDays =    2,					  --The amount of days it takes to produce this motor 
		Weight = 			14,					  --The base weight of the motor.
		EnergyCost = 		31,					  --The amount of energy is needed to run this motor.
		Power = 			71,					  --The amount of carry weight this motor adds.
		Speed = 			15,					  --The base speed of the motor.
		SpritePathProduction = modFilepath.."sprites\\motor_tier5.png",	--The filepath for the motor's production sprite. Used on the production tab. (expected 28x17 pixels)
	})

	Mod.Database.AddMotor({
		ReferenceName = 	"motor_tier6",	  	  --The reference name of the motor, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    50,					  --The amount of metallite needed to produce this motor
		PriceBjorn = 	    74,					  --The amount of bjorn needed to produce this motor
		PriceMunilon =      200,				  --The amount of munilon needed to produce this motor
		PriceSkalaknit =    90,					  --The amount of skalaknit needed to produce this motor
		PriceStaff = 	    40,					  --The amount of staff needed to produce this motor
		ProductionDays =    4,					  --The amount of days it takes to produce this motor 
		Weight = 			50,					  --The base weight of the motor.
		EnergyCost = 		65,					  --The amount of energy is needed to run this motor.
		Power = 			99,					  --The amount of carry weight this motor adds.
		Speed = 			4,					  --The base speed of the motor.
		SpritePathProduction = modFilepath.."sprites\\motor_tier6.png",	--The filepath for the motor's production sprite. Used on the production tab. (expected 28x17 pixels)
	})

	--Cabins
	Mod.Database.AddCabin({
		ReferenceName = 	"cabin_tier1",	  	  --The reference name of the cabin, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    true,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    10,					  --The amount of metallite needed to produce this cabin
		PriceBjorn = 	    0,					  --The amount of bjorn needed to produce this cabin
		PriceMunilon =      0,					  --The amount of munilon needed to produce this cabin
		PriceSkalaknit =    0,					  --The amount of skalaknit needed to produce this cabin
		PriceStaff = 	    2,					  --The amount of staff needed to produce this cabin
		ProductionDays =    1,					  --The amount of days it takes to produce this cabin 
		Weight = 			2,					  --The weight of the cabin.
		Control = 			2,					  --The control of the cabin.
		Safety =			2,					  --The safety of the cabin.
		SpritePathProduction = modFilepath.."sprites\\cabin_tier1.png",	--The filepath for the cabin's production sprite. Used on the production tab. (expected 16x30 pixels)
	})

	Mod.Database.AddCabin({
		ReferenceName = 	"cabin_tier2",	  	  --The reference name of the cabin, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    30,					  --The amount of metallite needed to produce this cabin
		PriceBjorn = 	    0,					  --The amount of bjorn needed to produce this cabin
		PriceMunilon =      0,					  --The amount of munilon needed to produce this cabin
		PriceSkalaknit =    30,					  --The amount of skalaknit needed to produce this cabin
		PriceStaff = 	    10,					  --The amount of staff needed to produce this cabin
		ProductionDays =    1,					  --The amount of days it takes to produce this cabin 
		Weight = 			12,					  --The weight of the cabin.
		Control = 			18,					  --The control of the cabin.
		Safety =			18,					  --The safety of the cabin.
		SpritePathProduction = modFilepath.."sprites\\cabin_tier2.png",	--The filepath for the cabin's production sprite. Used on the production tab. (expected 16x30 pixels)
	})

	Mod.Database.AddCabin({
		ReferenceName = 	"cabin_tier3",	  	  --The reference name of the cabin, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    30,					  --The amount of metallite needed to produce this cabin
		PriceBjorn = 	    50,					  --The amount of bjorn needed to produce this cabin
		PriceMunilon =      50,					  --The amount of munilon needed to produce this cabin
		PriceSkalaknit =    15,					  --The amount of skalaknit needed to produce this cabin
		PriceStaff = 	    15,					  --The amount of staff needed to produce this cabin
		ProductionDays =    1,					  --The amount of days it takes to produce this cabin 
		Weight = 			30,					  --The weight of the cabin.
		Control = 			25,					  --The control of the cabin.
		Safety =			25,					  --The safety of the cabin.
		SpritePathProduction = modFilepath.."sprites\\cabin_tier3.png",	--The filepath for the cabin's production sprite. Used on the production tab. (expected 16x30 pixels)
	})

	Mod.Database.AddCabin({
		ReferenceName = 	"cabin_tier4",	  	  --The reference name of the cabin, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    30,					  --The amount of metallite needed to produce this cabin
		PriceBjorn = 	    50,					  --The amount of bjorn needed to produce this cabin
		PriceMunilon =      50,					  --The amount of munilon needed to produce this cabin
		PriceSkalaknit =    15,					  --The amount of skalaknit needed to produce this cabin
		PriceStaff = 	    15,					  --The amount of staff needed to produce this cabin
		ProductionDays =    1,					  --The amount of days it takes to produce this cabin 
		Weight = 			20,					  --The weight of the cabin.
		Control = 			20,					  --The control of the cabin.
		Safety =			30,					  --The safety of the cabin.
		SpritePathProduction = modFilepath.."sprites\\cabin_tier4.png",	--The filepath for the cabin's production sprite. Used on the production tab. (expected 16x30 pixels)
	})

	Mod.Database.AddCabin({
		ReferenceName = 	"cabin_tier5",	  	  --The reference name of the cabin, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    135,				  --The amount of metallite needed to produce this cabin
		PriceBjorn = 	    125,				  --The amount of bjorn needed to produce this cabin
		PriceMunilon =      125,				  --The amount of munilon needed to produce this cabin
		PriceSkalaknit =    150,				  --The amount of skalaknit needed to produce this cabin
		PriceStaff = 	    40,					  --The amount of staff needed to produce this cabin
		ProductionDays =    3,					  --The amount of days it takes to produce this cabin 
		Weight = 			25,					  --The weight of the cabin.
		Control = 			60,					  --The control of the cabin.
		Safety =			10,					  --The safety of the cabin.
		SpritePathProduction = modFilepath.."sprites\\cabin_tier5.png",	--The filepath for the cabin's production sprite. Used on the production tab. (expected 16x30 pixels)
	})

	Mod.Database.AddCabin({
		ReferenceName = 	"cabin_tier6",	  	  --The reference name of the cabin, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    175,				  --The amount of metallite needed to produce this cabin
		PriceBjorn = 	    215,				  --The amount of bjorn needed to produce this cabin
		PriceMunilon =      135,				  --The amount of munilon needed to produce this cabin
		PriceSkalaknit =    165,				  --The amount of skalaknit needed to produce this cabin
		PriceStaff = 	    50,					  --The amount of staff needed to produce this cabin
		ProductionDays =    6,					  --The amount of days it takes to produce this cabin 
		Weight = 			65,					  --The weight of the cabin.
		Control = 			75,					  --The control of the cabin.
		Safety =			75,					  --The safety of the cabin.
		SpritePathProduction = modFilepath.."sprites\\cabin_tier6.png",	--The filepath for the cabin's production sprite. Used on the production tab. (expected 16x30 pixels)
	})

	--Reactors
	Mod.Database.AddReactor({
		ReferenceName = 	"ice_reactor",	  	  --The reference name of the reactor, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    175,				  --The amount of metallite needed to produce this reactor
		PriceBjorn = 	    215,				  --The amount of bjorn needed to produce this reactor
		PriceMunilon =      135,				  --The amount of munilon needed to produce this reactor
		PriceSkalaknit =    165,				  --The amount of skalaknit needed to produce this reactor
		PriceStaff = 	    70,					  --The amount of staff needed to produce this reactor
		ProductionDays =    2,					  --The amount of days it takes to produce this reactor 
		CoolantPower = 		1,					  --The coolant power for this reactor.
		MaxHeat = 			225,				  --The maximum heat for this reactor.
		WorkHeat = 			2.99, 				  --The work heat for this reactor.
		EnergyOutput = 		9,					  --The base energy output for this reactor.
		Type = 				reactorTypes.Combustion, --The type of reactor (1 = ICE, 2 = Fission, 3 = Fusion)
		Weight = 			67, 				  --The weight of the reactor
		SpritePathProduction = modFilepath.."sprites\\ice_reactor.png", --The filepath for the reactor's production sprite. Used on the production tab. (expected 28x29 pixels)
		SpritePathOpen = modFilepath.."sprites\\ice_reactor_open.png", --The filepath for the reactor's open State. (expected 398x398 pixels)
		SpritePathStartup = modFilepath.."sprites\\ice_reactor_start.png", --The filepath for the reactor's startup animation. (expected 398x398 pixels)
		SpriteStartupFrames = 27, --The number of frames for the startup animation.
		SpritePathStop = modFilepath.."sprites\\ice_reactor_stop.png", --The filepath for the reactor's stop animation. (expected 398x398 pixels)
		SpriteStopFrames = 26, --The number of frames for the stop animation.
		SpritePathRunning = modFilepath.."sprites\\ice_reactor_work.png", --The filepath for the reactor's running animation. (expected 398x398 pixels)
		SpriteRunningFrames = 16, --The number of frames for the running animation.
	})

	Mod.Database.AddReactor({
		ReferenceName = 	"fission_reactor",	  --The reference name of the reactor, used to find its references
		ComponentSize =     componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    375,				  --The amount of metallite needed to produce this reactor
		PriceBjorn = 	    175,				  --The amount of bjorn needed to produce this reactor
		PriceMunilon =      185,				  --The amount of munilon needed to produce this reactor
		PriceSkalaknit =    565,				  --The amount of skalaknit needed to produce this reactor
		PriceStaff = 	    95,					  --The amount of staff needed to produce this reactor
		ProductionDays =    2,					  --The amount of days it takes to produce this reactor 
		CoolantPower = 		11,					  --The coolant power for this reactor.
		MaxHeat = 			1900,				  --The maximum heat for this reactor.
		WorkHeat = 			5.0, 				  --The work heat for this reactor.
		EnergyOutput = 		10, 				  --The base energy output for this reactor.
		Type = 				reactorTypes.Fission, --The type of reactor (1 = ICE, 2 = Fission, 3 = Fusion)
		Weight = 			70, 				  --The weight of the reactor
		SpritePathProduction = modFilepath.."sprites\\fission_reactor.png", --The filepath for the reactor's production sprite. Used on the production tab. (expected 28x29 pixels)
		SpritePathOpen = modFilepath.."sprites\\fission_reactor_open.png", --The filepath for the reactor's open State. (expected 398x398 pixels)
		SpritePathStartup = modFilepath.."sprites\\fission_reactor_start.png", --The filepath for the reactor's startup animation. (expected 398x398 pixels)
		SpriteStartupFrames = 27, --The number of frames for the startup animation.
		SpritePathStop = modFilepath.."sprites\\fission_reactor_stop.png", --The filepath for the reactor's stop animation. (expected 398x398 pixels)
		SpriteStopFrames = 19, --The number of frames for the stop animation.
		SpritePathRunning = modFilepath.."sprites\\fission_reactor_work.png", --The filepath for the reactor's running animation. (expected 398x398 pixels)
		SpriteRunningFrames = 5, --The number of frames for the running animation.
	})

	Mod.Database.AddReactor({
		ReferenceName = 	"fusion_reactor",	  --The reference name of the reactor, used to find its references
		ComponentSize =     componentSizes.Large, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    455,				  --The amount of metallite needed to produce this reactor
		PriceBjorn = 	    255,				  --The amount of bjorn needed to produce this reactor
		PriceMunilon =      335,				  --The amount of munilon needed to produce this reactor
		PriceSkalaknit =    465,				  --The amount of skalaknit needed to produce this reactor
		PriceStaff = 	    150,				  --The amount of staff needed to produce this reactor
		ProductionDays =    8,					  --The amount of days it takes to produce this reactor 
		CoolantPower = 		4630,				  --The coolant power for this reactor.
		MaxHeat = 			19500,				  --The maximum heat for this reactor.
		WorkHeat = 			4628, 				  --The work heat for this reactor.
		EnergyOutput = 		377, 				  --The base energy output for this reactor.
		Type = 				reactorTypes.Fusion,  --The type of reactor (1 = ICE, 2 = Fission, 3 = Fusion)
		Weight = 			450, 				  --The weight of the reactor
		SpritePathProduction = modFilepath.."sprites\\fusion_reactor.png", --The filepath for the reactor's production sprite. Used on the production tab. (expected 28x29 pixels)
		SpritePathOpen = modFilepath.."sprites\\fusion_reactor_open.png", --The filepath for the reactor's open State. (expected 398x398 pixels)
		SpritePathStartup = modFilepath.."sprites\\fusion_reactor_start.png", --The filepath for the reactor's startup animation. (expected 398x398 pixels)
		SpriteStartupFrames = 16, --The number of frames for the startup animation.
		SpritePathStop = modFilepath.."sprites\\fusion_reactor_stop.png", --The filepath for the reactor's stop animation. (expected 398x398 pixels)
		SpriteStopFrames = 11, --The number of frames for the stop animation.
		SpritePathRunning = modFilepath.."sprites\\fusion_reactor_work.png", --The filepath for the reactor's running animation. (expected 398x398 pixels)
		SpriteRunningFrames = 5, --The number of frames for the running animation.
	})

	--Weapons
	Mod.Database.AddWeapon({
		ReferenceName = 	"calliope",	  		  --The reference name of the weapon, used to find its references
		Description = {							  --the description text for a weapon. used when the weapon is added to the main slot in engineering.
			--Data that represents a string that will be localized. Its recommended to be in english for code readability
			--The other actual values will be pulled from the mods localization files
			--Use the GenerateLocalizationFiles() function to generate the mods localization files in development
			LocalizedDefaultValue = "CALLIOPE MISSILE POD#Allows the simultaneous launch of missiles."
		},
		ComponentSize =     	componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    	false,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  	true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    	true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    	50,					  --The amount of metallite needed to produce this weapon
		PriceBjorn = 	    	35,					  --The amount of bjorn needed to produce this weapon
		PriceMunilon =      	75,					  --The amount of munilon needed to produce this weapon
		PriceSkalaknit =    	235,				  --The amount of skalaknit needed to produce this weapon
		PriceStaff = 	    	35,					  --The amount of staff needed to produce this weapon
		ProductionDays =    	2,					  --The amount of days it takes to produce this weapon
		WeaponType =	    	weaponTypes.Missile,  --the type of weapon (white = kinetic, red = missiles, blue = energy, yellow = thermal)
		FireRate =		    	70,					  --the base fire rate. higher values offer a faster rate, 600 with full fire speed points will fill the fire speed bar completely
		Weight = 		    	33,					  --the base weight of the weapon
		Accuracy = 		    	52.0,				  --the base accuracy for the weapon. accuracy in degrees, 0 is perfect accuracy
		EnergyCost = 			5,					  --the base energy cost of the weapon
		Damage = 		    	9,					  --the base damage value of the weapon
		Penetration = 	    	7,					  --the base penetration value of the weapon
		ProjectileSpeed =   	0,					  --the base projectile speed of the weapon
		IsEnergyBuffed =    	false,				  --whether the energy cost boost damage output, for energy weapons this is an additional increase on their native bonus.
		BlueLength =        	0,					  --the range of a blue weapon, default is 750
		AdditionalProjectiles = 6,					  --amount of additional projectiles per shot
		SpritePathProduction =	modFilepath.."sprites\\calliope_production.png",	--The filepath for the weapon's production sprite. Used on the production tab. (expected 56x24 pixels)
		SpritePathBig =			modFilepath.."sprites\\calliope_big.png",			--The filepath for the weapon's big sprite. Used on the engineering tab. (expected 796x134 pixels, 2 frames)
	})

	Mod.Database.AddWeapon({
		ReferenceName = 	"sg-524_kriegsman",	  --The reference name of the weapon, used to find its references
		Description = {							  --the description text for a weapon. used when the weapon is added to the main slot in engineering.
			--Data that represents a string that will be localized. Its recommended to be in english for code readability
			--The other actual values will be pulled from the mods localization files
			--Use the GenerateLocalizationFiles() function to generate the mods localization files in development
			LocalizedDefaultValue = "SG-524 KRIEGSMAN#An oversized shotgun for mech combat."
		},
		ComponentSize =     	componentSizes.Small, --The size of the component when constructing it. 1 for single slot or 5 for a full row
		IsResearched = 	    	true,				  --Set to true if its pre researched, else false.
		CanBeConstructed =  	true,				  --Set to true if it can be constructed in the component shop, false otherwise
		GiveFreeItem = 	    	true,				  --Set to true to return a free copy when triggered as an unlock
		PriceMetallite =    	75,					  --The amount of metallite needed to produce this weapon
		PriceBjorn = 	    	15,					  --The amount of bjorn needed to produce this weapon
		PriceMunilon =      	43,					  --The amount of munilon needed to produce this weapon
		PriceSkalaknit =    	275,				  --The amount of skalaknit needed to produce this weapon
		PriceStaff = 	    	30,					  --The amount of staff needed to produce this weapon
		ProductionDays =    	1,					  --The amount of days it takes to produce this weapon
		WeaponType =	    	weaponTypes.Kinetic,  --the type of weapon (white = kinetic, red = missiles, blue = energy, yellow = thermal)
		FireRate =		    	50,					  --the base fire rate. higher values offer a faster rate, 600 with full fire speed points will fill the fire speed bar completely
		Weight = 		    	15,					  --the base weight of the weapon
		Accuracy = 		    	25.0,				  --the base accuracy for the weapon. accuracy in degrees, 0 is perfect accuracy
		EnergyCost = 			5,					  --the base energy cost of the weapon
		Damage = 		    	22,					  --the base damage value of the weapon
		Penetration = 	    	12,					  --the base penetration value of the weapon
		ProjectileSpeed =   	16,					  --the base projectile speed of the weapon
		IsEnergyBuffed =    	false,				  --whether the energy cost boost damage output, for energy weapons this is an additional increase on their native bonus.
		BlueLength =        	0,					  --the range of a blue weapon, default is 750
		AdditionalProjectiles = 15,					  --amount of additional projectiles per shot
		ProjectileLifetime = 	0.1,				  --a percentage amount that changes the projectiles lifetime. (IE: 0.5 for halve, 2 for double)
		SpritePathProduction =	modFilepath.."sprites\\kriegsman_production.png",	--The filepath for the weapon's production sprite. Used on the production tab. (expected 56x24 pixels)
		SpritePathBig =			modFilepath.."sprites\\kriegsman_big.png",			--The filepath for the weapon's big sprite. Used on the engineering tab. (expected 796x134 pixels, 2 frames)
	})
end

---saving system deletes the file and creates new one before saving new info
---@param q any
function save_game_pre_event(q)
end

---@param q game_obj_database
function save_game_post_event(q)
end

---@param q game_obj_database
function load_game_pre_event(q)
end

---Called after the game is loaded
---@param q game_obj_database
function load_game_post_event(q)
end

---The draw call that runs every frame
---@param q game_obj_database
function draw_top_menu(q)
end

---The draw call that runs every frame while debug is active (F6)
---@param q game_obj_database
function draw_debug(q)
end