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
			"Added: Chat commands to open the debug history (log), show version information (version), and check the active profile (profile)",
			"Requires Arcane Wizard: Library revision 11 or later"
		}
	},
	{
		version = "v2.54",
		date = "2026-12-23",
		entries = {
			"Added: TOC version for patch 1.60.2 [forever]"
		}
	},
	{
		version = "v2.53",
		date = "2026-12-17",
		entries = {
			"Added: TOC version for patch 12.2.0 [retail]"
		}
	},
	{
		version = "v2.52",
		date = "2026-12-13",
		entries = {
			"Added: More questions and answers in the in-game help window",
			"Updated: deDE, enUS, ruRU localizations"
		}
	},
	{
		version = "v2.51",
		date = "2026-12-07",
		entries = {
			"Changed: Chat commands now ignore capitalization"
		}
	},
	{
		version = "v2.50",
		date = "2026-12-02",
		entries = {
			"Removed: TOC version for patch 12.1.5 [retail]"
		}
	},
	{
		version = "v2.49",
		date = "2026-11-28",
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
	}
	-- END GENERATED CHANGELOG
}
