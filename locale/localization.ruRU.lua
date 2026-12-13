local addonName, HRT = ...

if HRT.State and HRT.State.libraryIncompatible then return end

if GetLocale() ~= "ruRU" then return end

local L = HRT.Localization

-- Help

L["help.tracker"] = "Показывает таймер боя."

L["help.faq.encounter-start.question"] = "Почему таймер боя запускается не для всех противников?"
L["help.faq.encounter-start.answer"] = "Horatum запускает таймер, когда игра сообщает о начале поддерживаемого боя с боссом. В обычных боях таймер не запускается."
L["help.faq.reset-display.question"] = "Удаляется ли лучшее время при нажатии «Сбросить показания»?"
L["help.faq.reset-display.answer"] = "Нет. Таймер обнуляется, и снова появляется надпись «Ожидание начала боя…». Лучшие результаты, победы и поражения сохраняются."
L["help.faq.bar-colors.question"] = "Что означают цвета полосы времени?"
L["help.faq.bar-colors.answer"] = "Синяя полоса означает, что рекорда пока нет. Зелёная показывает, сколько времени осталось до текущего рекорда. Когда таймер достигает этого значения, полоса становится красной."
L["help.faq.difficulty.question"] = "Для каждого уровня сложности сохраняется отдельный рекорд?"
L["help.faq.difficulty.answer"] = "Да. Horatum ведёт отдельный учёт рекордов, побед и поражений для каждого босса на каждом уровне сложности."
L["help.faq.character-stats.question"] = "У всех персонажей общая статистика боёв?"
L["help.faq.character-stats.answer"] = "Нет. У каждого персонажа своя статистика боёв, даже если несколько персонажей используют профиль учётной записи."
L["help.faq.chat-notifications.question"] = "Записывает ли Horatum результаты боёв при отключённых уведомлениях в чате?"
L["help.faq.chat-notifications.answer"] = "Да. Эта настройка влияет только на сообщения в чате. Horatum продолжает измерять время боя и сохранять результат."

-- Options

L["options.general"] = "Общие параметры"
L["options.general.notification.name"] = "Уведомления в чате"
L["options.general.notification.tooltip"] = "Показывает уведомление в чате после боя."
L["options.general.minimap-button.name"] = "Кнопка у мини-карты"
L["options.general.minimap-button.tooltip"] = "Показывает кнопку у мини-карты."
L["options.general.debug-mode.name"] = "Режим отладки"
L["options.general.debug-mode.tooltip"] = "Показывает в чате отладочные сообщения выбранного уровня."
L["options.general.debug-mode.level.name"] = "Уровень отладки"
L["options.general.debug-mode.level.tooltip"] = "Базовый уровень показывает основные сообщения. Расширенный также показывает технические подробности."
L["options.general.debug-mode.level.value.basic"] = "Базовый"
L["options.general.debug-mode.level.value.advanced"] = "Расширенный"

L["options.combat-time-tracker"] = "Таймер боя"
L["options.combat-time-tracker.show-border.name"] = "Показывать рамку"
L["options.combat-time-tracker.show-border.tooltip"] = "Показывает рамку вокруг таймера боя."
L["options.combat-time-tracker.scale.name"] = "Масштаб"
L["options.combat-time-tracker.scale.tooltip"] = "Определяет масштаб таймера боя."
L["options.combat-time-tracker.background-transparency.name"] = "Прозрачность фона"
L["options.combat-time-tracker.background-transparency.tooltip"] = "Определяет прозрачность фона таймера боя."
L["options.combat-time-tracker.decimal-places.name"] = "Знаков после запятой"
L["options.combat-time-tracker.decimal-places.tooltip"] = "Определяет количество знаков после запятой при отображении времени боя."

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:Щёлкните левой кнопкой мыши|r, чтобы показать или скрыть таймер боя.\n|cnLINK_FONT_COLOR:Щёлкните правой кнопкой мыши|r, чтобы открыть настройки."

-- Chat

L["chat.current-record"] = "Текущий рекорд: |cnGOLD_FONT_COLOR:%s|r (%s) - %s."
L["chat.new-record"] = "Новый рекорд: |cnGOLD_FONT_COLOR:%s|r (%s) - %s."

L["chat.first-victory"] = "Первая победа: |cnGOLD_FONT_COLOR:%s|r (%s). (Поражений: %s)"
L["chat.another-victory"] = "Повторная победа: |cnGOLD_FONT_COLOR:%s|r (%s). (Побед: %s - Поражений: %s)"
L["chat.first-wipe"] = "Первое поражение: |cnGOLD_FONT_COLOR:%s|r (%s). (Побед: %s)"
L["chat.another-wipe"] = "Повторное поражение: |cnGOLD_FONT_COLOR:%s|r (%s). (Побед: %s - Поражений: %s)"

-- Combat Time Tracker

L["combat-time-tracker.button-reset"] = "Сбросить показания"
L["combat-time-tracker.wait-combat"] = "Ожидание начала боя…"
L["combat-time-tracker.dungeon"] = "Подземелье"
L["combat-time-tracker.raid"] = "Рейд"
L["combat-time-tracker.event"] = "Событие"
L["combat-time-tracker.delves-tier"] = "Уровень"
