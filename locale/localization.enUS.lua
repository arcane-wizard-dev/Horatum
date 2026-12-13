local addonName, HRT = ...

if HRT.State and HRT.State.libraryIncompatible then return end

HRT.Localization = setmetatable({}, {
	__index=function(self, key)
		rawset(self, key, key)

		geterrorhandler()("Horatum (Debug): Missing entry for '" .. tostring(key) .. "'")

		return key
	end
})

local L = HRT.Localization

-- Help

L["help.tracker"] = "Shows the combat time tracker."

L["help.faq.encounter-start.question"] = "Why does the combat timer start for some enemies but not others?"
L["help.faq.encounter-start.answer"] = "Horatum starts the timer when the game reports the start of a supported boss encounter. Ordinary fights do not trigger the timer."
L["help.faq.reset-display.question"] = "Does \"Reset Display\" also clear the best time?"
L["help.faq.reset-display.answer"] = "No. The button sets the timer to zero and shows \"Waiting for combat to begin…\" again. Recorded best times, victories, and wipes are kept."
L["help.faq.bar-colors.question"] = "What do the colors of the time bar mean?"
L["help.faq.bar-colors.answer"] = "Blue means no best time has been recorded yet. Green shows the time remaining to beat the current record. The bar turns red when the timer reaches that record."
L["help.faq.difficulty.question"] = "Are best times recorded separately for each difficulty?"
L["help.faq.difficulty.answer"] = "Yes. Horatum tracks best times, victories, and wipes separately for each boss and difficulty."
L["help.faq.character-stats.question"] = "Are combat results shared across characters?"
L["help.faq.character-stats.answer"] = "No. Each character has separate combat statistics, even when several characters use the account profile."
L["help.faq.chat-notifications.question"] = "Does Horatum still record fights when chat notifications are disabled?"
L["help.faq.chat-notifications.answer"] = "Yes. The setting only controls chat messages. Horatum continues to time each fight and record the result."

-- Options

L["options.general"] = "General Options"
L["options.general.notification.name"] = "Chat Notification"
L["options.general.notification.tooltip"] = "Displays a chat notification after combat."
L["options.general.minimap-button.name"] = "Minimap Button"
L["options.general.minimap-button.tooltip"] = "Shows the minimap button."
L["options.general.debug-mode.name"] = "Debug Mode"
L["options.general.debug-mode.tooltip"] = "Shows debug messages for the selected level in the chat."
L["options.general.debug-mode.level.name"] = "Debug Level"
L["options.general.debug-mode.level.tooltip"] = "Basic shows important messages. Advanced also shows technical details."
L["options.general.debug-mode.level.value.basic"] = "Basic"
L["options.general.debug-mode.level.value.advanced"] = "Advanced"

L["options.combat-time-tracker"] = "Combat Time Tracker"
L["options.combat-time-tracker.show-border.name"] = "Show Border"
L["options.combat-time-tracker.show-border.tooltip"] = "Shows a border around the Combat Time Tracker."
L["options.combat-time-tracker.scale.name"] = "Scale"
L["options.combat-time-tracker.scale.tooltip"] = "Sets the scale of the Combat Time Tracker."
L["options.combat-time-tracker.background-transparency.name"] = "Background Transparency"
L["options.combat-time-tracker.background-transparency.tooltip"] = "Sets the background transparency of the Combat Time Tracker."
L["options.combat-time-tracker.decimal-places.name"] = "Decimal Places"
L["options.combat-time-tracker.decimal-places.tooltip"] = "Sets how many decimal places are displayed for combat times."

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:Left-click|r to show or hide the Combat Time Tracker.\n|cnLINK_FONT_COLOR:Right-click|r to open the options."

-- Chat

L["chat.current-record"] = "Current best time for |cnGOLD_FONT_COLOR:%s|r (%s): %s."
L["chat.new-record"] = "New best time for |cnGOLD_FONT_COLOR:%s|r (%s): %s."

L["chat.first-victory"] = "First victory over |cnGOLD_FONT_COLOR:%s|r (%s). (Wipes: %s)"
L["chat.another-victory"] = "Another victory over |cnGOLD_FONT_COLOR:%s|r (%s). (Victories: %s - Wipes: %s)"
L["chat.first-wipe"] = "First wipe against |cnGOLD_FONT_COLOR:%s|r (%s). (Victories: %s)"
L["chat.another-wipe"] = "Another wipe against |cnGOLD_FONT_COLOR:%s|r (%s). (Victories: %s - Wipes: %s)"

-- Combat Time Tracker

L["combat-time-tracker.button-reset"] = "Reset Display"
L["combat-time-tracker.wait-combat"] = "Waiting for combat to begin…"
L["combat-time-tracker.dungeon"] = "Dungeon"
L["combat-time-tracker.raid"] = "Raid"
L["combat-time-tracker.event"] = "Event"
L["combat-time-tracker.delves-tier"] = "Tier"
