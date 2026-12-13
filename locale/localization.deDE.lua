local addonName, HRT = ...

if HRT.State and HRT.State.libraryIncompatible then return end

if GetLocale() ~= "deDE" then return end

local L = HRT.Localization

-- Help

L["help.tracker"] = "Blendet die Kampfzeitanzeige ein."

L["help.faq.encounter-start.question"] = "Warum startet die Kampfzeitanzeige bei manchen Gegnern nicht?"
L["help.faq.encounter-start.answer"] = "Die Zeitmessung beginnt, sobald das Spiel den Beginn eines unterstützten Bosskampfs meldet. Gewöhnliche Kämpfe gegen andere Gegner lösen keine Messung aus."
L["help.faq.reset-display.question"] = "Löscht „Anzeige zurücksetzen“ auch die Bestzeit?"
L["help.faq.reset-display.answer"] = "Nein. Die Schaltfläche setzt die angezeigte Zeit auf null und zeigt wieder „Warten auf Kampfbeginn…“ an. Gespeicherte Bestzeiten, Siege und Niederlagen bleiben erhalten."
L["help.faq.bar-colors.question"] = "Was bedeuten die Farben des Zeitbalkens?"
L["help.faq.bar-colors.answer"] = "Ein blauer Balken bedeutet, dass noch keine Bestzeit vorliegt. Ein grüner Balken zeigt die verbleibende Zeit bis zur bisherigen Bestzeit. Sobald diese Zeit erreicht ist, wird der Balken rot."
L["help.faq.difficulty.question"] = "Werden Bestzeiten für jeden Schwierigkeitsgrad getrennt gespeichert?"
L["help.faq.difficulty.answer"] = "Ja. Horatum speichert Bestzeiten, Siege und Niederlagen für jeden Boss und Schwierigkeitsgrad getrennt."
L["help.faq.character-stats.question"] = "Gelten die aufgezeichneten Ergebnisse für alle Charaktere?"
L["help.faq.character-stats.answer"] = "Nein. Jeder Charakter hat eine eigene Kampfstatistik. Auch bei Verwendung des Accountprofils bleiben die Ergebnisse getrennt."
L["help.faq.chat-notifications.question"] = "Werden Kämpfe auch bei deaktivierten Chatbenachrichtigungen aufgezeichnet?"
L["help.faq.chat-notifications.answer"] = "Ja. Die Einstellung betrifft nur die Ausgabe im Chat. Horatum misst weiterhin die Kampfzeit und speichert das Ergebnis."

-- Options

L["options.general"] = "Allgemeine Einstellungen"
L["options.general.notification.name"] = "Chatbenachrichtigung"
L["options.general.notification.tooltip"] = "Zeigt nach dem Kampf eine Chatbenachrichtigung an."
L["options.general.minimap-button.name"] = "Minimap-Button"
L["options.general.minimap-button.tooltip"] = "Zeigt den Minimap-Button an."
L["options.general.debug-mode.name"] = "Debugmodus"
L["options.general.debug-mode.tooltip"] = "Zeigt Debugmeldungen der ausgewählten Stufe im Chat an."
L["options.general.debug-mode.level.name"] = "Debugstufe"
L["options.general.debug-mode.level.tooltip"] = "Einfach zeigt wichtige Meldungen. Erweitert zeigt zusätzlich technische Details."
L["options.general.debug-mode.level.value.basic"] = "Einfach"
L["options.general.debug-mode.level.value.advanced"] = "Erweitert"

L["options.combat-time-tracker"] = "Kampfzeitanzeige"
L["options.combat-time-tracker.show-border.name"] = "Rahmen anzeigen"
L["options.combat-time-tracker.show-border.tooltip"] = "Zeigt einen Rahmen um die Kampfzeitanzeige an."
L["options.combat-time-tracker.scale.name"] = "Skalierung"
L["options.combat-time-tracker.scale.tooltip"] = "Legt die Größe der Kampfzeitanzeige fest."
L["options.combat-time-tracker.background-transparency.name"] = "Hintergrundtransparenz"
L["options.combat-time-tracker.background-transparency.tooltip"] = "Legt die Hintergrundtransparenz der Kampfzeitanzeige fest."
L["options.combat-time-tracker.decimal-places.name"] = "Nachkommastellen"
L["options.combat-time-tracker.decimal-places.tooltip"] = "Legt fest, wie viele Nachkommastellen bei Kampfzeiten angezeigt werden."

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:Linksklick|r zum Anzeigen oder Ausblenden der Kampfzeitanzeige.\n|cnLINK_FONT_COLOR:Rechtsklick|r zum Öffnen der Einstellungen."

-- Chat

L["chat.current-record"] = "Aktuelle Bestzeit für |cnGOLD_FONT_COLOR:%s|r (%s): %s."
L["chat.new-record"] = "Neue Bestzeit für |cnGOLD_FONT_COLOR:%s|r (%s): %s."

L["chat.first-victory"] = "Erster Sieg über |cnGOLD_FONT_COLOR:%s|r (%s). (Niederlagen: %s)"
L["chat.another-victory"] = "Erneuter Sieg über |cnGOLD_FONT_COLOR:%s|r (%s). (Siege: %s - Niederlagen: %s)"
L["chat.first-wipe"] = "Erste Niederlage gegen |cnGOLD_FONT_COLOR:%s|r (%s). (Siege: %s)"
L["chat.another-wipe"] = "Erneute Niederlage gegen |cnGOLD_FONT_COLOR:%s|r (%s). (Siege: %s - Niederlagen: %s)"

-- Combat Time Tracker

L["combat-time-tracker.button-reset"] = "Anzeige zurücksetzen"
L["combat-time-tracker.wait-combat"] = "Warten auf Kampfbeginn…"
L["combat-time-tracker.dungeon"] = "Dungeon"
L["combat-time-tracker.raid"] = "Schlachtzug"
L["combat-time-tracker.event"] = "Ereignis"
L["combat-time-tracker.delves-tier"] = "Stufe"
