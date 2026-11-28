local addonName, HRT = ...

if HRT.State and HRT.State.libraryIncompatible then return end

local version = C_AddOns.GetAddOnMetadata(addonName, "Version") or ""
local buildDate = C_AddOns.GetAddOnMetadata(addonName, "X-BuildDate") or ""

HRT.CHANGELOG = {
	notices = {},
	-- BEGIN GENERATED CHANGELOG
	{
		version = version,
		date = buildDate ~= "" and buildDate or nil,
		entries = {
			"Added: View and copy the last 250 debug messages from the addon settings, even after a reload or logout",
			"Requires Arcane Wizard: Library revision 9 or later"
		}
	},
	{
		version = "v2.48",
		date = "2026-11-25",
		entries = {
			"Added: In-game help answers common questions and explains each chat command. Open it from the addon settings or type the addon's slash command followed by 'help'",
			"Updated: deDE, enUS, ruRU localizations",
			"Requires Arcane Wizard: Library revision 8 or later"
		}
	},
	{
		version = "v2.47",
		date = "2026-11-17",
		entries = {
			"Added: A help command lists available slash commands, and unknown commands show a hint in chat",
			"Requires Arcane Wizard: Library revision 6 or later"
		}
	},
	{
		version = "v2.46",
		date = "2026-11-14",
		entries = {
			"Changed: Reduced repeated calculations, time formatting, and display updates in the combat timer",
			"Minor code adjustments"
		}
	},
	{
		version = "v2.45",
		date = "2026-11-10",
		entries = {
			"Changed: Reworked the options menu to prevent errors in Blizzard's settings and added a button to restore default values",
			"Removed: Addon options from Blizzard's settings search",
			"Requires Arcane Wizard: Library revision 5 or later"
		}
	},
	{
		version = "v2.44",
		date = "2026-11-08",
		entries = {
			"Minor code adjustments"
		}
	},
	{
		version = "v2.43",
		date = "2026-11-06",
		entries = {
			"Changed: The Basic debug level now shows important messages, while Advanced also includes technical details",
			"Updated: deDE, enUS, ruRU localizations"
		}
	},
	{
		version = "v2.42",
		date = "2026-11-05",
		entries = {
			"Changed: Debug messages are now converted and formatted only when debug mode is enabled",
			"Requires Arcane Wizard: Library revision 4 or later"
		}
	},
	{
		version = "v2.41",
		date = "2026-11-03",
		entries = {
			"Added: Completed boss attempts are saved with start and end times, duration, and victory or defeat result",
			"Changed: The debug mode option now combines an enable checkbox with a Basic or Advanced level selector",
			"Updated: deDE, enUS, ruRU localizations",
			"Requires Arcane Wizard: Library revision 2 or later",
			"Minor code adjustments"
		}
	},
	{
		version = "v2.40",
		date = "2026-11-01",
		entries = {
			"Changed: The TOC now excludes only Talebound by game type"
		}
	}
	-- END GENERATED CHANGELOG
}
