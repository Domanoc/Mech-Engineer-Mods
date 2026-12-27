------------------------------------------------------------------------------
--- DATABASE FUNCTIONS -------------------------------------------------------
------------------------------------------------------------------------------

---Access to the functions for the Database.
---@type ModFrameworkDatabase
local Database = {}

---Access to the private functions in this file.
---@class ModFrameworkDatabasePrivate
local Private = {}

------------------------------------------------------------------------------

---Access to the Storage of mod framework variables.
local Storage = require("ModFrameworkStorage")
---Access to the Common functions.
local Common = require("ModFrameworkCommon")
---Access to Types used by the framework.
local Types = require("ModFrameworkTypes")

------------------------------------------------------------------------------
------------------------------------------------------------------------------
------------------------------------------------------------------------------

---Adds a new mech to the games obj_database.
---@param mechData MechCreationData The dataset for adding a new mech.
function Database.AddMech(mechData)
	local component = Common.GetModdedComponent(mechData.ReferenceName, Types.ComponentTypes.Mech)
	if (component ~= nil) then
		local newName = string.sub(mechData.ReferenceName.."_"..tostring(irandom_range(1000, 10000000)), 1, -3)
		local message = "Trying to add a new component, but the reference name was already used.\n\n"
		message = message.."Please provide a reference name that is unique, consider adding a prefix or suffix referencing your mod to prevent other mods from using the same name.\n\n"
		message = message.."Debug info:\nName given: "..mechData.ReferenceName.."\nGenerated name: "..newName
		Common.ShowError(message)
		mechData.ReferenceName = newName
	end

	local obj_database = Common.GetObjDatabase()

	--Copy the array to the working set
	local mech_stat = obj_database.mech_stat
	local mechIndex = #mech_stat + 1
	local mech = ds_map_create()

	--ENGINEERING PRICE
	ds_map_add(mech, "price_metallite",	mechData.PriceMetallite)
	ds_map_add(mech, "price_bjorn",		mechData.PriceBjorn)
	ds_map_add(mech, "price_munilon",	mechData.PriceMunilon)
	ds_map_add(mech, "price_skalaknit",	mechData.PriceSkalaknit)
	ds_map_add(mech, "price_staff",		mechData.PriceStaff)
	ds_map_add(mech, "days",			mechData.ProductionDays)

	--RESISTANCES
	ds_map_add(mech, "heat_resist",		mechData.HeatResist)
	ds_map_add(mech, "impact_resist",	mechData.ImpactResist)
	ds_map_add(mech, "current_resist",	mechData.CurrentResist)

	--STATS
	ds_map_add(mech, "hp", 				1000)  --1000 is the default for all mechs, not sure if the game does something with this value
	ds_map_add(mech, "armor",			mechData.PassiveArmor)
	ds_map_add(mech, "weight",			mechData.Weight)
	ds_map_add(mech, "speed",			mechData.Speed)
	ds_map_add(mech, "reload_time",		mechData.ReloadTime)
	ds_map_add(mech, "battle_time",		mechData.BattleTime)

	--MODULE CELLS
	Private.AddCells(mech, mechData.MechCells)

	--SPRITES
	--small sprite
	local spriteIndex = Common.AddSprite(mechData.SpritePathProduction, 1, false, false, 23, 49) --(expected 46x49 pixels)

	ds_map_add(mech, "sprite_small", spriteIndex)
	--big sprite
	ds_map_add(mech, "sprite_big", Common.AddSprite(mechData.SpritePathBig, 1, false, false, 199, 343)) --(expected 398x343 pixels)
	--battle sprite
	ds_map_add(mech, "sprite_battle", Common.AddSprite(mechData.SpritePathBattle, 2, false, false, 25, 25)) --(expected 100x50 pixels, 2 frames)
	--dead sprite
	ds_map_add(mech, "sprite_battle_dead", Common.AddSprite(mechData.SpritePathDestroyed, 1, false, false, 25, 25)) --(expected 50x50 pixels)

	--Melee
	if (mechData.HasMelee) then
		if (mechData.SpritePathMeleeVertical == nil) then
			local message = "Trying add a melee function to the mech. But the vertical melee sprite is missing.\n"
			message = message.."Please check the spritePath for 'SpriteMeleeVertical'.\n"
			message = message.."Debug info:\nMech reference name: "..mechData.ReferenceName
			Common.ShowError(message)
		end
		if (mechData.SpritePathMeleeHorizontal == nil) then
			local message = "Trying add a melee function to the mech. But the horizontal melee sprite is missing.\n"
			message = message.."Please check the spritePath for 'SpriteMeleeHorizontal'.\n"
			message = message.."Debug info:\nMech reference name: "..mechData.ReferenceName
			Common.ShowError(message)
		end

		ds_map_add(mech, "melee_option", mechData.HasMelee)
		--melee vertical sprite
		ds_map_add(mech, "sprite_battle_melee_ver", Common.AddSprite(mechData.SpritePathMeleeVertical, 7, true, false, 25, 25)) --(expected 350x50 pixels, 7 frames)
		--melee horizontal sprite
		ds_map_add(mech, "sprite_battle_melee_hor", Common.AddSprite(mechData.SpritePathMeleeHorizontal, 7, true, false, 25, 25)) --(expected 350x50 pixels, 7 frames)
	end

	--Add the map the the list
	mech_stat[mechIndex] = mech

	--Add the newly modded item to the component list. So we can find the reference later.
	---@type ModdedComponent
	local moddedComponent = {
		ReferenceName = mechData.ReferenceName,
		ComponentType = Types.ComponentTypes.Mech,
		ComponentSize = mechData.ComponentSize,
		DatabaseIndex = mechIndex,
		ResourceNumber = mechIndex - 1,
		IsResearched = mechData.IsResearched,
		CanBeConstructed = mechData.CanBeConstructed,
		GiveFreeItem = mechData.GiveFreeItem,
		SpriteIndex = spriteIndex,
	}
	table.insert(Storage.ModdedComponentList, moddedComponent)

	--return new data
	obj_database.mech_stat = mech_stat
end

---Adds the Cell data to the ds_map of the mech.
---@param mech ds_map The reference to the ds_map of the mech.
---@param cells MechCell[] The cell data array for the mech.
function Private.AddCells(mech, cells)
	local auxCount = 0
	local weaponCount = 0

	for i = 1, #cells, 1 do
		local cell = cells[i]
		Private.AddCell(mech, i, cell)

		if (cell.ModuleType == Types.MechModules.Aux) then
			auxCount = auxCount + 1
		end
		if (cell.ModuleType == Types.MechModules.Weapon) then
			weaponCount = weaponCount + 1
		end
	end

	if (weaponCount > 12) then
		local message = "Trying add more than 12 weapons to a mech.\n"
		message = message.."Adding more than 12 weapons will result in the game crashing when the mech enters combat.\n"
		message = message.."Debug info:\nWeapon count: "..weaponCount
		Common.ShowError(message)
	end

	ds_map_add(mech, "number_of_aux",	  auxCount)
	ds_map_add(mech, "number_of_weapons", weaponCount)
	ds_map_add(mech, "number_of_cells",   #cells)
end

---Adds a new cell to the ds_map for the mech.
---@param mech ds_map The reference to the ds_map of the mech.
---@param cell_num number The number of the newly added cell.
---@param cell MechCell The data for the cell.
function Private.AddCell(mech, cell_num, cell)
	ds_map_add(mech, "cell_"..cell_num, 	cell.ModuleType)
	ds_map_add(mech, "cell_x_"..cell_num, 	cell.X)
	ds_map_add(mech, "cell_y_"..cell_num, 	cell.Y)
end

---Add a new weapon to the games obj_database.
---@param weaponData WeaponCreationData The dataset for adding a new weapon.
function Database.AddWeapon(weaponData)
	local component = Common.GetModdedComponent(weaponData.ReferenceName, Types.ComponentTypes.Weapon)
	if (component ~= nil) then
		local newName = string.sub(weaponData.ReferenceName.."_"..tostring(irandom_range(1000, 10000000)), 1, -3)
		local message = "Trying to add a new component, but the reference name was already used.\n\n"
		message = message.."Please provide a reference name that is unique, consider adding a prefix or suffix referencing your mod to prevent other mods from using the same name.\n\n"
		message = message.."Debug info:\nName given: "..weaponData.ReferenceName.."\nGenerated name: "..newName
		Common.ShowError(message)
		weaponData.ReferenceName = newName
	end

	local obj_database = Common.GetObjDatabase()

	--Copy the array to the working set
	local weapon_stat = obj_database.weapon_stat
	local weaponIndex = #weapon_stat + 1
	local weapon = ds_map_create()

	--ENGINEERING PRICE
	ds_map_add(weapon, "price_metallite",	weaponData.PriceMetallite)
	ds_map_add(weapon, "price_bjorn",		weaponData.PriceBjorn)
	ds_map_add(weapon, "price_munilon",		weaponData.PriceMunilon)
	ds_map_add(weapon, "price_skalaknit",	weaponData.PriceSkalaknit)
	ds_map_add(weapon, "price_staff",		weaponData.PriceStaff)
	ds_map_add(weapon, "days",				weaponData.ProductionDays)

	--STATS
	ds_map_add(weapon, "hp",				1000)	--a default value the game doesn't seem to use.
	ds_map_add(weapon, "number",			3)		--doesn't seem to do anything
	ds_map_add(weapon, "type",				weaponData.WeaponType)
	ds_map_add(weapon, "start_fire_speed",	weaponData.FireRate)
	ds_map_add(weapon, "start_weight",		weaponData.Weight)
	ds_map_add(weapon, "start_accuracy",	weaponData.Accuracy)
	ds_map_add(weapon, "start_energy",		weaponData.EnergyCost)
	ds_map_add(weapon, "start_damage",		weaponData.Damage)
	ds_map_add(weapon, "start_penetration",	weaponData.Penetration)
	ds_map_add(weapon, "start_speed",		weaponData.ProjectileSpeed)
	ds_map_add(weapon, "energy_buffed",		weaponData.IsEnergyBuffed)

	--SPRITES
	--small sprite
	local smallIndex = Common.AddSprite(weaponData.SpritePathProduction, 1, false, false, 0, 0) --(expected 56x24 pixels)
	ds_map_add(weapon, "sprite", smallIndex)
	ds_map_add(weapon, "sprite_big", Common.AddSprite(weaponData.SpritePathBig, 2, false, false, 199, 134)) --(expected 796x134 pixels, 2 frames)

	--Add the map the the list
	weapon_stat[weaponIndex] = weapon

	--Add the newly modded item to the component list. So we can find the reference later.
	---@type ModdedComponent
	local moddedComponent = {
		ReferenceName = weaponData.ReferenceName,
		ComponentType = Types.ComponentTypes.Weapon,
		ComponentSize = weaponData.ComponentSize,
		DatabaseIndex = weaponIndex,
		ResourceNumber = weaponIndex - 1,
		IsResearched = weaponData.IsResearched,
		CanBeConstructed = weaponData.CanBeConstructed,
		GiveFreeItem = weaponData.GiveFreeItem,
		SpriteIndex = smallIndex,
		WeaponData = {
			Description = Common.GetLocalizedString("WeaponDescription", weaponData.ReferenceName, weaponData.Description),
			BlueLength = weaponData.BlueLength,
			HomingPower = weaponData.HomingPower,
			AdditionalProjectiles = weaponData.AdditionalProjectiles,
			ProjectileLifetime = weaponData.ProjectileLifetime
		},
	}
	table.insert(Storage.ModdedComponentList, moddedComponent)

	--return new data
	obj_database.weapon_stat = weapon_stat
end

---Add a new motor to the games obj_database.
---@param motorData MotorCreationData The dataset for adding a new motor.
function Database.AddMotor(motorData)
	local component = Common.GetModdedComponent(motorData.ReferenceName, Types.ComponentTypes.Motor)
	if (component ~= nil) then
		local newName = string.sub(motorData.ReferenceName.."_"..tostring(irandom_range(1000, 10000000)), 1, -3)
		local message = "Trying to add a new component, but the reference name was already used.\n\n"
		message = message.."Please provide a reference name that is unique, consider adding a prefix or suffix referencing your mod to prevent other mods from using the same name.\n\n"
		message = message.."Debug info:\nName given: "..motorData.ReferenceName.."\nGenerated name: "..newName
		Common.ShowError(message)
		motorData.ReferenceName = newName
	end

	local obj_database = Common.GetObjDatabase()

	--Copy the array to the working set
	local motor_stat = obj_database.motor_stat
	local motorIndex = #motor_stat + 1
	local motor = ds_map_create()

	--ENGINEERING PRICE
	ds_map_add(motor, "price_metallite",	motorData.PriceMetallite)
	ds_map_add(motor, "price_bjorn",		motorData.PriceBjorn)
	ds_map_add(motor, "price_munilon",		motorData.PriceMunilon)
	ds_map_add(motor, "price_skalaknit",	motorData.PriceSkalaknit)
	ds_map_add(motor, "price_staff",		motorData.PriceStaff)
	ds_map_add(motor, "days",				motorData.ProductionDays)

	--STATS
	ds_map_add(motor, "hp",					1000)	--a default value the game doesn't seem to use.
	ds_map_add(motor, "type",				1) 		--doesn't seem to do anything
	ds_map_add(motor, "energy",				motorData.EnergyCost)
	ds_map_add(motor, "power",				motorData.Power)
	ds_map_add(motor, "speed",				motorData.Speed)
	ds_map_add(motor, "weight",				motorData.Weight)

	--SPRITES
	--small sprite
	local spriteIndex = Common.AddSprite(motorData.SpritePathProduction, 1, false, false, 0, 0) --(expected 28x17 pixels)

	ds_map_add(motor, "sprite", spriteIndex)

	--Add the map the the list
	motor_stat[motorIndex] = motor

	--Add the newly modded item to the component list. So we can find the reference later.
	---@type ModdedComponent
	local moddedComponent = {
		ReferenceName = motorData.ReferenceName,
		ComponentType = Types.ComponentTypes.Motor,
		ComponentSize = motorData.ComponentSize,
		DatabaseIndex = motorIndex,
		ResourceNumber = motorIndex - 1,
		IsResearched = motorData.IsResearched,
		CanBeConstructed = motorData.CanBeConstructed,
		GiveFreeItem = motorData.GiveFreeItem,
		SpriteIndex = spriteIndex,
	}
	table.insert(Storage.ModdedComponentList, moddedComponent)

	--return new data
	obj_database.motor_stat = motor_stat
end

---Add a new cabin to the games obj_database.
---@param cabinData CabinCreationData The dataset for adding a new cabin.
function Database.AddCabin(cabinData)
	local component = Common.GetModdedComponent(cabinData.ReferenceName, Types.ComponentTypes.Cabin)
	if (component ~= nil) then
		local newName = string.sub(cabinData.ReferenceName.."_"..tostring(irandom_range(1000, 10000000)), 1, -3)
		local message = "Trying to add a new component, but the reference name was already used.\n\n"
		message = message.."Please provide a reference name that is unique, consider adding a prefix or suffix referencing your mod to prevent other mods from using the same name.\n\n"
		message = message.."Debug info:\nName given: "..cabinData.ReferenceName.."\nGenerated name: "..newName
		Common.ShowError(message)
		cabinData.ReferenceName = newName
	end

	local obj_database = Common.GetObjDatabase()

	--Copy the array to the working set
	local cabin_stat = obj_database.cabin_stat
	local cabinIndex = #cabin_stat + 1
	local cabin = ds_map_create()

	--ENGINEERING PRICE
	ds_map_add(cabin, "price_metallite",	cabinData.PriceMetallite)
	ds_map_add(cabin, "price_bjorn",		cabinData.PriceBjorn)
	ds_map_add(cabin, "price_munilon",		cabinData.PriceMunilon)
	ds_map_add(cabin, "price_skalaknit",	cabinData.PriceSkalaknit)
	ds_map_add(cabin, "price_staff",		cabinData.PriceStaff)
	ds_map_add(cabin, "days",				cabinData.ProductionDays)

	--STATS
	ds_map_add(cabin, "hp",					1000)	--a default value the game doesn't seem to use.
	ds_map_add(cabin, "type",				1) 		--doesn't seem to do anything
	ds_map_add(cabin, "weight",				cabinData.Weight)
	ds_map_add(cabin, "control",			cabinData.Control)
	ds_map_add(cabin, "safety",				cabinData.Safety)

	--SPRITES
	--small sprite
	local spriteIndex = Common.AddSprite(cabinData.SpritePathProduction, 1, false, false, 0, 0) --(expected 16x30 pixels)

	ds_map_add(cabin, "sprite", spriteIndex)

	--Add the map the the list
	cabin_stat[cabinIndex] = cabin

	--Add the newly modded item to the component list. So we can find the reference later.
	---@type ModdedComponent
	local moddedComponent = {
		ReferenceName = cabinData.ReferenceName,
		ComponentType = Types.ComponentTypes.Cabin,
		ComponentSize = cabinData.ComponentSize,
		DatabaseIndex = cabinIndex,
		ResourceNumber = cabinIndex - 1,
		IsResearched = cabinData.IsResearched,
		CanBeConstructed = cabinData.CanBeConstructed,
		GiveFreeItem = cabinData.GiveFreeItem,
		SpriteIndex = spriteIndex,
	}
	table.insert(Storage.ModdedComponentList, moddedComponent)

	--return new data
	obj_database.cabin_stat = cabin_stat
end

---Add a new solenoid to the games obj_database.
---@param solenoidData SolenoidCreationData The dataset for adding a new solenoid.
function Database.AddSolenoid(solenoidData)
	local component = Common.GetModdedComponent(solenoidData.ReferenceName, Types.ComponentTypes.Solenoid)
	if (component ~= nil) then
		local newName = string.sub(solenoidData.ReferenceName.."_"..tostring(irandom_range(1000, 10000000)), 1, -3)
		local message = "Trying to add a new component, but the reference name was already used.\n\n"
		message = message.."Please provide a reference name that is unique, consider adding a prefix or suffix referencing your mod to prevent other mods from using the same name.\n\n"
		message = message.."Debug info:\nName given: "..solenoidData.ReferenceName.."\nGenerated name: "..newName
		Common.ShowError(message)
		solenoidData.ReferenceName = newName
	end
	local obj_database = Common.GetObjDatabase()

	--Copy the array to the working set
	local solenoid_stat = obj_database.solenoid_stat
	local solenoidIndex = #solenoid_stat + 1
	local solenoid = ds_map_create()

	--ENGINEERING PRICE
	ds_map_add(solenoid, "price_metallite",	solenoidData.PriceMetallite)
	ds_map_add(solenoid, "price_bjorn",		solenoidData.PriceBjorn)
	ds_map_add(solenoid, "price_munilon",	solenoidData.PriceMunilon)
	ds_map_add(solenoid, "price_skalaknit",	solenoidData.PriceSkalaknit)
	ds_map_add(solenoid, "price_staff",		solenoidData.PriceStaff)
	ds_map_add(solenoid, "days",			solenoidData.ProductionDays)

	--STATS
	ds_map_add(solenoid, "hp",				1000)	--doesn't seem to do anything
	ds_map_add(solenoid, "power",			solenoidData.Power)
	ds_map_add(solenoid, "induction",		solenoidData.Induction)
	ds_map_add(solenoid, "weight",			2)		--cant find an effect on the reactor so i left it at the same value as a regular solenoid
	ds_map_add(solenoid, "type",			1)		--As far as i can see there is only type 1 for solenoids

	--SPRITE
	local spriteIndex = Common.AddSprite(solenoidData.SpritePath, 1, false, false, 0, 0) --(expected 37x33 pixels)
	ds_map_add(solenoid, "sprite", spriteIndex)

	--Add the map the the list
	solenoid_stat[solenoidIndex] = solenoid

	--Add the newly modded item to the component list. So we can find the reference later.
	---@type ModdedComponent
	local moddedComponent = {
		ReferenceName = solenoidData.ReferenceName,
		ComponentType = Types.ComponentTypes.Solenoid,
		ComponentSize = solenoidData.ComponentSize,
		DatabaseIndex = solenoidIndex,
		ResourceNumber = solenoidIndex - 1,
		IsResearched = solenoidData.IsResearched,
		CanBeConstructed = solenoidData.CanBeConstructed,
		GiveFreeItem = solenoidData.GiveFreeItem,
		SpriteIndex = spriteIndex,
	}
	table.insert(Storage.ModdedComponentList, moddedComponent)

	--return new data
	obj_database.solenoid_stat = solenoid_stat
end

---Add a new reactor to the games obj_database.
---@param reactorData ReactorCreationData The dataset for adding a new reactor.
function Database.AddReactor(reactorData)
	local component = Common.GetModdedComponent(reactorData.ReferenceName, Types.ComponentTypes.Reactor)
	if (component ~= nil) then
		local newName = string.sub(reactorData.ReferenceName.."_"..tostring(irandom_range(1000, 10000000)), 1, -3)
		local message = "Trying to add a new component, but the reference name was already used.\n\n"
		message = message.."Please provide a reference name that is unique, consider adding a prefix or suffix referencing your mod to prevent other mods from using the same name.\n\n"
		message = message.."Debug info:\nName given: "..reactorData.ReferenceName.."\nGenerated name: "..newName
		Common.ShowError(message)
		reactorData.ReferenceName = newName
	end
	local obj_database = Common.GetObjDatabase()

	--Copy the array to the working set
	local reactor_stat = obj_database.reactor_stat
	local reactorIndex = #reactor_stat + 1
	local reactor = ds_map_create()

	--ENGINEERING PRICE
	ds_map_add(reactor, "price_metallite",	reactorData.PriceMetallite)
	ds_map_add(reactor, "price_bjorn",		reactorData.PriceBjorn)
	ds_map_add(reactor, "price_munilon",	reactorData.PriceMunilon)
	ds_map_add(reactor, "price_skalaknit",	reactorData.PriceSkalaknit)
	ds_map_add(reactor, "price_staff",		reactorData.PriceStaff)
	ds_map_add(reactor, "days",				reactorData.ProductionDays)

	--STATS
	ds_map_add(reactor, "hp",				1000)	--doesn't seem to do anything
	ds_map_add(reactor, "type",				reactorData.Type)
	ds_map_add(reactor, "coolent_power",	reactorData.CoolantPower)
	ds_map_add(reactor, "max_heat",			reactorData.MaxHeat)
	ds_map_add(reactor, "work_heat",		reactorData.WorkHeat)
	ds_map_add(reactor, "output",			reactorData.EnergyOutput)
	ds_map_add(reactor, "weight",			reactorData.Weight)

	Private.AddReactorCells(reactor, reactorData.Type)

	--SPRITE
	local spriteIndex = Common.AddSprite(reactorData.SpritePathProduction, 1, false, false, 0, 0) --(expected 28x29 pixels)
	ds_map_add(reactor, "sprite", spriteIndex)

	ds_map_add(reactor, "sprite_big", Common.AddSprite(reactorData.SpritePathOpen, 1, false, false, 199, 398)) --(expected 398x398 pixels)
	ds_map_add(reactor, "sprite_big_start", Common.AddSprite(reactorData.SpritePathStartup, reactorData.SpriteStartupFrames, false, false, 199, 398)) --(expected 398x398 pixels)
	ds_map_add(reactor, "sprite_big_stop", Common.AddSprite(reactorData.SpritePathStop, reactorData.SpriteStopFrames, false, false, 199, 398)) --(expected 398x398 pixels)
	ds_map_add(reactor, "sprite_big_work", Common.AddSprite(reactorData.SpritePathRunning, reactorData.SpriteRunningFrames, false, false, 199, 398)) --(expected 398x398 pixels)

	--Add the map the the list
	reactor_stat[reactorIndex] = reactor

	--Add the newly modded item to the component list. So we can find the reference later.
	---@type ModdedComponent
	local moddedComponent = {
		ReferenceName = reactorData.ReferenceName,
		ComponentType = Types.ComponentTypes.Reactor,
		ComponentSize = reactorData.ComponentSize,
		DatabaseIndex = reactorIndex,
		ResourceNumber = reactorIndex - 1,
		IsResearched = reactorData.IsResearched,
		CanBeConstructed = reactorData.CanBeConstructed,
		GiveFreeItem = reactorData.GiveFreeItem,
		SpriteIndex = 124,
	}
	table.insert(Storage.ModdedComponentList, moddedComponent)

	--return new data
	obj_database.reactor_stat = reactor_stat
end

---Adds the cells to the ds_map for the reactor for the given type.
---@param reactor ds_map The reference to the ds_map of the reactor.
---@param type ReactorType The type of reactor.
function Private.AddReactorCells(reactor, type)
	if type == 1 then --ICE
		Private.AddReactorCell(reactor, 1, { X = -15, Y = 20, ModuleType = 6})
		Private.AddReactorCell(reactor, 2, { X = -17, Y = 27, ModuleType = 7})
		Private.AddReactorCell(reactor, 3, { X =  15, Y = 25, ModuleType = 8})
		Private.AddReactorCell(reactor, 4, { X =  23, Y = 25, ModuleType = 8})
		Private.AddReactorCell(reactor, 5, { X =  15, Y = 19, ModuleType = 8})
		Private.AddReactorCell(reactor, 6, { X =  23, Y = 19, ModuleType = 8})
		Private.AddReactorCell(reactor, 7, { X =  15, Y = 13, ModuleType = 8})
		Private.AddReactorCell(reactor, 8, { X =  23, Y = 13, ModuleType = 8})
		ds_map_add(reactor, "number_of_cells", 8)
	elseif type == 2 then --FISSION
		Private.AddReactorCell(reactor,  1, { X =  15, Y = 29, ModuleType = 9})
		Private.AddReactorCell(reactor,  2, { X =  23, Y = 29, ModuleType = 9})
		Private.AddReactorCell(reactor,  3, { X =  15, Y = 23, ModuleType = 9})
		Private.AddReactorCell(reactor,  4, { X =  23, Y = 23, ModuleType = 9})
		Private.AddReactorCell(reactor,  5, { X =  15, Y = 17, ModuleType = 9})
		Private.AddReactorCell(reactor,  6, { X =  23, Y = 17, ModuleType = 9})
		Private.AddReactorCell(reactor,  7, { X = -15, Y = 39, ModuleType = 10})
		Private.AddReactorCell(reactor,  8, { X = -23, Y = 39, ModuleType = 10})
		Private.AddReactorCell(reactor,  9, { X = -15, Y = 31, ModuleType = 10})
		Private.AddReactorCell(reactor, 10, { X = -23, Y = 31, ModuleType = 10})
		Private.AddReactorCell(reactor, 11, { X = -15, Y = 23, ModuleType = 10})
		Private.AddReactorCell(reactor, 12, { X = -23, Y = 23, ModuleType = 10})
		Private.AddReactorCell(reactor, 13, { X = -15, Y = 15, ModuleType = 10})
		Private.AddReactorCell(reactor, 14, { X = -23, Y = 15, ModuleType = 10})
		Private.AddReactorCell(reactor, 15, { X = -18, Y =  8, ModuleType = 11})
		ds_map_add(reactor, "number_of_cells", 15)
	else --FUSION
		Private.AddReactorCell(reactor,  1, { X =  22, Y = 37, ModuleType = 12})
		Private.AddReactorCell(reactor,  2, { X =  22, Y = 31, ModuleType = 12})
		Private.AddReactorCell(reactor,  3, { X =  22, Y = 25, ModuleType = 12})
		Private.AddReactorCell(reactor,  4, { X =  22, Y = 19, ModuleType = 12})
		Private.AddReactorCell(reactor,  5, { X =  22, Y = 13, ModuleType = 12})
		Private.AddReactorCell(reactor,  6, { X =  22, Y =  7, ModuleType = 12})
		Private.AddReactorCell(reactor,  7, { X =  -3, Y =  7, ModuleType = 13})
		Private.AddReactorCell(reactor,  8, { X = -23, Y = 37, ModuleType = 14})
		Private.AddReactorCell(reactor,  9, { X = -23, Y = 31, ModuleType = 14})
		Private.AddReactorCell(reactor, 10, { X = -23, Y = 25, ModuleType = 14})
		Private.AddReactorCell(reactor, 11, { X = -23, Y = 19, ModuleType = 14})
		Private.AddReactorCell(reactor, 12, { X = -23, Y = 13, ModuleType = 14})
		Private.AddReactorCell(reactor, 13, { X = -23, Y =  7, ModuleType = 14})
		ds_map_add(reactor, "number_of_cells", 13)
	end
end

---Adds a new cell to the ds_map for the reactor.
---@param reactor ds_map The reference to the ds_map of the reactor.
---@param cell_num number The number of the newly added cell.
---@param cell ReactorCell The data for the cell.
function Private.AddReactorCell(reactor, cell_num, cell)
	ds_map_add(reactor, "cell_"..cell_num, 		cell.ModuleType)
	ds_map_add(reactor, "cell_x_"..cell_num, 	cell.X)
	ds_map_add(reactor, "cell_y_"..cell_num, 	cell.Y)
end

---Add a new pilot template to the games obj_database.
---@param pilotData PilotTemplateData The dataset for creating a new pilot template.
function Database.AddPilotTemplate(pilotData)
	local duplicate = Common.GetPilotTemplateIndex(pilotData.Name)
	if (duplicate ~= nil) then
		local newName = string.sub(pilotData.Name.."_"..tostring(irandom_range(1000, 10000000)), 1, -3)
		local message = "Trying to add a new pilot template, but the reference name was already used.\n\n"
		message = message.."Please provide a reference name that is unique.\n\n"
		message = message.."Debug info:\nName given: "..pilotData.Name.."\nGenerated name: "..newName
		Common.ShowError(message)
		pilotData.Name = newName
	end

	local obj_database = Common.GetObjDatabase()

	--Copy the array to the working set
	local pilot_stat = obj_database.pilot_stat
	local pilotIndex = #pilot_stat + 1
	local pilot = ds_map_create()
	local sprite = Common.AddSprite(pilotData.SpritePath, 4, false, false, 23, 23) --(expected 184x46 pixels, 4 frames)

	ds_map_add(pilot, "hp",						1000)									  --doesn't seem to do anything
	ds_map_add(pilot, "type",					1)										  --Seems to be a default value
	ds_map_add(pilot, "name",					pilotData.Name)							  --the name of the pilot
	ds_map_add(pilot, "level",					pilotData.Level)						  --the level of the pilot
	ds_map_add(pilot, "level_ex",				pilotData.LevelExperience) 				  --the amount of experience in the current level
	ds_map_add(pilot, "stat_skill",				pilotData.Skill)						  --the skill stat of the pilot (0-100)
	ds_map_add(pilot, "stat_reaction",			pilotData.Reaction)						  --the reaction stat of the pilot (0-100)
	ds_map_add(pilot, "stat_vitality",			pilotData.Vitality)						  --the vitality stat of the pilot (0-100)
	ds_map_add(pilot, "stat_stress_resistance",	pilotData.StressResistance)				  --the stress resistance stat of the pilot (0-100)
	ds_map_add(pilot, "sound_index",			pilotData.Voice)						  --the voice used by the pilot
	ds_map_add(pilot, "phrase_num",				Common.GetPhraseNumber(pilotData.Voice))  --the voice used by the pilot
	ds_map_add(pilot, "sprite",					sprite)								  	  --the sprite sheet for the pilot

	--Add the map the the list
	pilot_stat[pilotIndex] = pilot

	--return new data
	obj_database.pilot_stat = pilot_stat
end

---Add a new custom component to the game.
---
---Reminder this will only create the shop listing. A completion trigger needs to manually created.
---@param componentData CustomComponentCreationData The dataset for adding a new custom component.
function Database.AddCustomComponent(componentData)
	local component = Common.GetCustomComponent(componentData.ReferenceName)
	if (component ~= nil) then
		local newName = string.sub(componentData.ReferenceName.."_"..tostring(irandom_range(1000, 10000000)), 1, -3)
		local message = "Trying to add a new custom component, but the reference name was already used.\n\n"
		message = message.."Please provide a reference name that is unique, consider adding a prefix or suffix referencing your mod to prevent other mods from using the same name.\n\n"
		message = message.."Debug info:\nName given: "..componentData.ReferenceName.."\nGenerated name: "..newName
		Common.ShowError(message)
		componentData.ReferenceName = newName
	end

	local componentType = Private.GetNextCustomComponentType()

	local spriteIndex = Common.AddSprite(componentData.SpritePath, 0, false, false, 0, 0) --(expected 48x48 pixels)

	---@type LocalizedShopDescriptionLine[]
	local shopDescription = {}
	for Key, line in ipairs(componentData.ShopDescription) do
		---@type LocalizedShopDescriptionLine
		local localizedLine = {
			Label = Common.GetLocalizedString("ShopDescription", componentData.ReferenceName.."_"..Key, line.Label),
			Value = line.Value
		}
		table.insert(shopDescription, localizedLine)
	end

	---@type ModdedComponent
	local moddedComponent = {
		ReferenceName = componentData.ReferenceName,
		ComponentType = componentType,
		ComponentSize = componentData.ComponentSize,
		DatabaseIndex = 1,
		ResourceNumber = 1,
		IsResearched = componentData.IsResearched,
		CanBeConstructed = true, --The purpose of a custom component is the shop listing, so default true.
		GiveFreeItem = false, --We cant tell what the adding should do on custom items so false.
		SpriteIndex = spriteIndex,
		CustomData = {
			PriceMetallite = componentData.PriceMetallite,
			PriceBjorn = componentData.PriceBjorn,
			PriceMunilon = componentData.PriceMunilon,
			PriceSkalaknit = componentData.PriceSkalaknit,
			PriceStaff = componentData.PriceStaff,
			ProductionDays = componentData.ProductionDays,
			ShopDescription = shopDescription
		}
	}
	table.insert(Storage.ModdedComponentList, moddedComponent)
end

---Gets the next custom component type.
---@return number componentType The provided type that can be used.
function Private.GetNextCustomComponentType()
	local next = Storage.NextCustomComponentType
	Storage.NextCustomComponentType = Storage.NextCustomComponentType + 1
	return next
end

------------------------------------------------------------------------------
--- EXPORT DATABASE ----------------------------------------------------------
------------------------------------------------------------------------------

return Database