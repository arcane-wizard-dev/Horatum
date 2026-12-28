local addonName, HRT = ...

if HRT.State and HRT.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Module imports
local CombatTimeTracker = HRT.Modules.CombatTimeTracker
local Options = HRT.Modules.Options
local Utils = HRT.Modules.Utils

-- Variables
local isInitialized = false
local isInCombat = false

--------------
--- Frames ---
--------------

local HoratumFrame = CreateFrame("Frame", "Horatum")

-----------------------
--- Local Functions ---
-----------------------

local function SlashCommand(msg)
	if not isInitialized then return end

	local command = strtrim(msg or ""):lower()

	if command == "" then
		Utils:OpenSettings()
	elseif command == "changelog" then
		AWL.Frames:OpenChangelog(addonName, HRT.CHANGELOG)
	elseif command == "tracker" then
		CombatTimeTracker:Show()
	elseif command == "log" then
		AWL.Frames:OpenDebugHistory(addonName)
	elseif command == "version" then
		Addon:PrintVersion()
	elseif command == "profile" then
		Addon:PrintActiveProfile()
	elseif command == "help" then
		Utils.OpenHelp()
	else
		Addon:PrintSlashHelp(SLASH_Horatum1)
	end
end

------------------------
--- Public Functions ---
------------------------

function HoratumFrame:OnEvent(event, ...)
	self[event](self, event, ...)
end

function HoratumFrame:ADDON_LOADED(_, addOnName)
	if addOnName ~= addonName or isInitialized then return end

	local dbInit = Utils:InitializeDatabase()

	if not dbInit then
		Addon:AbortInitialization(self)

		return
	end

	Utils:InitializeMinimapButton()
	Options:Initialize()
	CombatTimeTracker:Initialize()

	Addon:OpenSettingsOnLoading()

	isInitialized = true

	Utils:PrintDebugAdvanced(
		"InitializeDatabase: key=%s, createdProfile=%s, createdProfileKey=%s, cleanedOptions=%s, activeProfile=%s",
		dbInit.characterGUID,
		dbInit.createdProfile,
		dbInit.createdProfileKey,
		dbInit.cleanedOptions,
		dbInit.activeProfile
	)
	Utils:PrintDebug("Addon fully loaded.")
end

function HoratumFrame:ENCOUNTER_START(_, encounterID, encounterName, difficultyID, groupSize)
	Utils:PrintDebugAdvanced(
		"Event 'ENCOUNTER_START' fired. Payload: encounterID=%s, encounterName=%s, difficultyID=%s, groupSize=%s",
		encounterID, encounterName, difficultyID, groupSize
	)

	isInCombat = CombatTimeTracker:EncounterStart(encounterID, encounterName, difficultyID)

	if isInCombat then
		Utils:PrintDebug("The encounter has started.")
	end
end

function HoratumFrame:ENCOUNTER_END(_, encounterID, encounterName, difficultyID, groupSize, success)
	Utils:PrintDebugAdvanced(
		"Event 'ENCOUNTER_END' fired. Payload: encounterID=%s, encounterName=%s, difficultyID=%s, groupSize=%s, success=%s",
		encounterID, encounterName, difficultyID, groupSize, success
	)

	if isInCombat then
		CombatTimeTracker:EncounterEnd(success)
		isInCombat = false

		Utils:PrintDebug("The encounter has ended.")
	end
end

HoratumFrame:RegisterEvent("ADDON_LOADED")
HoratumFrame:RegisterEvent("ENCOUNTER_START")
HoratumFrame:RegisterEvent("ENCOUNTER_END")
HoratumFrame:SetScript("OnEvent", HoratumFrame.OnEvent)

SLASH_Horatum1, SLASH_Horatum2 = "/hrt", "/horatum"

SlashCmdList["Horatum"] = SlashCommand
