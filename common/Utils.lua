local addonName, HRT = ...

if HRT.State and HRT.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = HRT.Localization

-- Current module
local Utils = HRT.Modules.Utils

-----------------------
--- Local Functions ---
-----------------------

local function PrintChatMessage(color, prefix, msg)
	DEFAULT_CHAT_FRAME:AddMessage(color:WrapTextInColorCode(prefix .. ": ") .. tostring(msg))
end

------------------------
--- Module Functions ---
------------------------

function Utils:PrintMessage(msg)
	PrintChatMessage(NORMAL_FONT_COLOR, addonName, msg)
end

function Utils:PrintDebug(msg, ...)
	if not HRT.Settings.general["debug-mode"] then return end

	Addon:PrintDebug(msg, ...)
end

function Utils:PrintDebugAdvanced(msg, ...)
	if not HRT.Settings.general["debug-mode"] or HRT.Settings.general["debug-level"] ~= "advanced" then return end

	Addon:PrintDebug(msg, ...)
end

function Utils.OpenHelp()
	AWL.Frames:OpenSlashHelp(addonName, {SLASH_Horatum1, SLASH_Horatum2}, {
		{name = "tracker", description = L["help.tracker"]},
		{name = "log"},
		{name = "version"},
		{name = "profile"}
	}, {
		{id = "HRT-001", question = L["help.faq.encounter-start.question"], answer = L["help.faq.encounter-start.answer"]},
		{id = "HRT-002", question = L["help.faq.reset-display.question"], answer = L["help.faq.reset-display.answer"]},
		{id = "HRT-003", question = L["help.faq.bar-colors.question"], answer = L["help.faq.bar-colors.answer"]},
		{id = "HRT-004", question = L["help.faq.difficulty.question"], answer = L["help.faq.difficulty.answer"]},
		{id = "HRT-005", question = L["help.faq.character-stats.question"], answer = L["help.faq.character-stats.answer"]},
		{id = "HRT-006", question = L["help.faq.chat-notifications.question"], answer = L["help.faq.chat-notifications.answer"]}
	})
end

function Utils:OpenSettings()
	if not Addon:OpenCategory() then
		self:PrintDebug("In combat. The options menu cannot be opened.")

		return false
	end

	return true
end

function Utils:ToggleCombatTimeTracker()
	if HRT.Modules.CombatTimeTracker:IsShown() then
		HRT.Modules.CombatTimeTracker:Hide()
	else
		HRT.Modules.CombatTimeTracker:Show()
	end
end

function Utils:InitializeDatabase()
	local dbInit = Addon:InitializeOptions({
		databaseName = "Horatum_Options_v3",
		defaults = HRT.OPTIONS_DEFAULTS,
		onOpenSettings = function()
			return self:OpenSettings()
		end
	})

	if not dbInit then
		return nil
	end

	HRT.Settings.global = dbInit.global
	HRT.Settings.general = dbInit.settings["general"]
	HRT.Settings.combatTimeTracker = dbInit.settings["combat-time-tracker"]
	HRT.Settings.combatOverview = dbInit.settings["combat-overview"]

	if type(Horatum_CombatEncounterData) ~= "table" then
		Horatum_CombatEncounterData = {}
	end

	HRT.Data.combatEncounter = Horatum_CombatEncounterData

	return dbInit
end

function Utils:InitializeMinimapButton()
	self.minimapButton = Addon:RegisterMinimapButton({
		db = HRT.Settings.general["minimap-button"],
		tooltip = L["minimap-button.tooltip"],
		onLeftClick = function()
			Utils:ToggleCombatTimeTracker()
		end
	})
end
