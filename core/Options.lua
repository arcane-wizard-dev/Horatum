local addonName, HRT = ...

if HRT.State and HRT.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = HRT.Localization

-- Current module
local Options = HRT.Modules.Options

-- Module imports
local CombatTimeTracker = HRT.Modules.CombatTimeTracker
local Utils = HRT.Modules.Utils

-- Variables
local minimapButtonProxy = setmetatable({}, {
	__index = function(_, key)
		if key == "hide" then
			return not HRT.Settings.general["minimap-button"]["hide"]
		end
	end,
	__newindex = function(_, key, value)
		if key ~= "hide" then
			return
		end

		HRT.Settings.general["minimap-button"]["hide"] = not value

		if value then
			Utils.minimapButton:Show(addonName)
		else
			Utils.minimapButton:Hide(addonName)
		end
	end,
})

------------------------
--- Module Functions ---
------------------------

function Options:Initialize()
	local category, layout = AWL.Settings:CreateCategory(addonName)

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.general"]))

	-- Notification
	AWL.Settings:AddCheckbox(category, {
		variableTable	= HRT.Settings.general,
		settingKey		= addonName .. "_notification",
		variableName	= "notification",
		name			= L["options.general.notification.name"],
		tooltip			= L["options.general.notification.tooltip"],
		default			= HRT.OPTIONS_DEFAULTS["general"]["notification"]
	})

	AWL.Settings:AddSeparator(layout)

	-- Minimap Button
	AWL.Settings:AddCheckbox(category, {
		variableTable	= minimapButtonProxy,
		settingKey		= addonName .. "_hide",
		variableName	= "hide",
		name			= L["options.general.minimap-button.name"],
		tooltip			= L["options.general.minimap-button.tooltip"],
		default			= not HRT.OPTIONS_DEFAULTS.general["minimap-button"].hide
	})

	-- Debug Mode
	AWL.Settings:AddCheckboxDropdownCombo(category, layout, {
		variableTable			= HRT.Settings.general,
		checkboxSettingKey		= addonName .. "_debug-mode",
		checkboxVariableName	= "debug-mode",
		checkboxName			= L["options.general.debug-mode.name"],
		checkboxTooltip			= L["options.general.debug-mode.tooltip"],
		checkboxDefault			= HRT.OPTIONS_DEFAULTS.general["debug-mode"],
		dropdownSettingKey		= addonName .. "_debug-level",
		dropdownVariableName	= "debug-level",
		dropdownName			= L["options.general.debug-mode.level.name"],
		dropdownTooltip			= L["options.general.debug-mode.level.tooltip"],
		dropdownDefault			= HRT.OPTIONS_DEFAULTS.general["debug-level"],
		dropdownOptions			= {
			{value = "basic", label = L["options.general.debug-mode.level.value.basic"]},
			{value = "advanced", label = L["options.general.debug-mode.level.value.advanced"]}
		}
	})

	-- Debug History
	AWL.Settings:AddDebugHistoryButton(layout, addonName)

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.combat-time-tracker"]))

	-- Scale
	AWL.Settings:AddSlider(category, {
		variableTable	= HRT.Settings.combatTimeTracker,
		settingKey		= addonName .. "_scale",
		variableName	= "scale",
		name			= L["options.combat-time-tracker.scale.name"],
		tooltip			= L["options.combat-time-tracker.scale.tooltip"],
		default			= HRT.OPTIONS_DEFAULTS["combat-time-tracker"]["scale"],
		minValue		= 50,
		maxValue		= 150,
		step			= 1,
		formatter		= function(value) return value .. " %" end,
		onClick			= function()
			CombatTimeTracker:Show()
			CombatTimeTracker:SetScale()
		end
	})

	-- Background Transparency
	AWL.Settings:AddSlider(category, {
		variableTable	= HRT.Settings.combatTimeTracker,
		settingKey		= addonName .. "_background-transparency",
		variableName	= "background-transparency",
		name			= L["options.combat-time-tracker.background-transparency.name"],
		tooltip			= L["options.combat-time-tracker.background-transparency.tooltip"],
		default			= HRT.OPTIONS_DEFAULTS["combat-time-tracker"]["background-transparency"],
		minValue		= 0,
		maxValue		= 100,
		step			= 1,
		formatter		= function(value) return value .. " %" end,
		onClick			= function()
			CombatTimeTracker:Show()
			CombatTimeTracker:SetBackgroundTransparency()
		end
	})

	-- Decimal Places
	AWL.Settings:AddSlider(category, {
		variableTable	= HRT.Settings.combatTimeTracker,
		settingKey		= addonName .. "_decimal-places",
		variableName	= "decimal-places",
		name			= L["options.combat-time-tracker.decimal-places.name"],
		tooltip			= L["options.combat-time-tracker.decimal-places.tooltip"],
		default			= HRT.OPTIONS_DEFAULTS["combat-time-tracker"]["decimal-places"],
		minValue		= 0,
		maxValue		= 3,
		step			= 1,
		formatter		= function(value) return tostring(value) end,
		onClick			= function()
			CombatTimeTracker:SetDecimalPlaces()
		end
	})

	-- Show Border
	AWL.Settings:AddCheckbox(category, {
		variableTable	= HRT.Settings.combatTimeTracker,
		settingKey		= addonName .. "_show-border",
		variableName	= "show-border",
		name			= L["options.combat-time-tracker.show-border.name"],
		tooltip			= L["options.combat-time-tracker.show-border.tooltip"],
		default			= HRT.OPTIONS_DEFAULTS["combat-time-tracker"]["show-border"],
		onClick			= function()
			CombatTimeTracker:SetBorderShown()
		end
	})

	-- Profiles Section
	AWL.Settings:AddProfilesSection(layout, {
		useAccountProfile			= Addon:IsAccountProfile(),
		onSwitchProfile				= function()
			Addon:ToggleProfileMode()
			ReloadUI()
		end,
		onDeleteCharacterProfiles	= function()
			Addon:ResetAllCharacterProfiles()
			ReloadUI()
		end
	})

	-- About Section
	AWL.Settings:AddAboutSection(layout, addonName, HRT.CHANGELOG, Utils.OpenHelp)

	Settings.RegisterAddOnCategory(category)

	Addon:SetMainCategoryId(category:GetID())
end
