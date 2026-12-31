// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localizations.g.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class L10nRu extends L10n {
  L10nRu([String locale = 'ru']) : super(locale);

  @override
  String get localeScriptName => 'Русский';

  @override
  String get appName => 'Таблица Привычек';

  @override
  String get common_listSeparator => ', ';

  @override
  String get habitEdit_saveButton_text => 'Сохранить';

  @override
  String get habitEdit_habitName_hintText => 'Название привычки ...';

  @override
  String get habitEdit_colorPicker_title => 'Выберите цвет';

  @override
  String get habitEdit_colorPicker_historySectionLabel =>
      'Недавно используемые';

  @override
  String habitEdit_colorPicker_customSectionLabel(String tinted) {
    String _temp0 = intl.Intl.selectLogic(tinted, {
      'true': 'Custom (Tinted)',
      'false': 'Custom',
      'other': 'Custom',
    });
    return '$_temp0';
  }

  @override
  String get habitEdit_colorPicker_cancel => 'Cancel';

  @override
  String get habitEdit_colorPicker_tintToggleLabel => 'Tint to theme';

  @override
  String get habitEdit_colorPicker_tintedLabel => 'Tinted';

  @override
  String get habitEdit_colorPicker_untintedLabel => 'Not tinted';

  @override
  String get habitEdit_colorPicker_tintToggleOnHint =>
      'Tinting may shift the final color away from the one you picked.';

  @override
  String get habitEdit_colorPicker_tintToggleOffHint =>
      'Some colors may reduce text readability in light or dark theme.';

  @override
  String get habitEdit_habitTypeDialog_title => 'Тип привычки';

  @override
  String get habitEdit_habitType_positiveText => 'Полезная';

  @override
  String get habitEdit_habitType_negativeText => 'Вредная';

  @override
  String habitEdit_habitDailyGoal_hintText(num number) {
    return 'Дневная цель, по умолчанию $number';
  }

  @override
  String habitEdit_habitDailyGoal_negativeHintText(num number) {
    return 'Минимальный дневной порог, по умолчанию $number';
  }

  @override
  String habitEdit_habitDailyGoal_errorText01(num number) {
    return 'дневная цель должна быть > $number';
  }

  @override
  String habitEdit_habitDailyGoal_errorText02(num number) {
    return 'дневная цель должна быть ≤ $number';
  }

  @override
  String habitEdit_habitDailyGoal_negativeErrorText01(num number) {
    return 'дневная цель должна быть ≥ $number';
  }

  @override
  String habitEdit_habitDailyGoal_negativeErrorText02(num number) {
    return 'дневная цель должна быть ≤ $number';
  }

  @override
  String get habitEdit_habitDailyGoalUnit_hintText => 'Единицы дневной цели';

  @override
  String get habitEdit_habitDailyGoalExtra_hintText =>
      'Желаемый максимум дневной цели';

  @override
  String habitEdit_habitDailyGoalExtra_errorText(num dailyGoal) {
    return 'некоректное значение, должно быть пустым или ≥ $dailyGoal';
  }

  @override
  String get habitEdit_habitDailyGoalExtra_negativeHintText =>
      'Максимальный дневной предел';

  @override
  String get habitEdit_frequencySelector_title => 'Выберите частоту';

  @override
  String get habitEdit_habitFreq_daily => 'Ежедневно';

  @override
  String get habitEdit_habitFreq_perweek_text =>
      'Каждую неделю %%time%% раз в неделю';

  @override
  String get habitEdit_habitFreq_permonth_text =>
      'Каждый месяц %%time%% раз(а) в месяц';

  @override
  String get habitEdit_habitFreq_predayfreq_text =>
      'Каждый день %%time%% раз в %%day%% дней';

  @override
  String get habitEdit_habitFreq_show_daily => 'Ежедневно';

  @override
  String habitEdit_habitFreq_show_perweek(int freq) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Хотя бы $freq раз в неделю',
      one: 'Еженедельно',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_habitFreq_show_permonth(int freq) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Хотя бы $freq раз в месяц',
      one: 'Ежемесячно',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_habitFreq_show_perdayfreq(int freq, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Хотя бы $freq раз в каждые $days дней',
      one: 'В каждые $days дней',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_targetDays_title(int targetDays) {
    return '$targetDays дней';
  }

  @override
  String get habitEdit_targetDays_dialogTitle => 'Выберите целевые дни';

  @override
  String get habitEdit_targetDays => 'дней';

  @override
  String get habitEdit_scoringMode_keep => 'Keep';

  @override
  String get habitEdit_scoringMode_continue => 'Continue';

  @override
  String get habitEdit_reminder_hintText => 'Напоминание';

  @override
  String get habitEdit_reminder_freq_weekHelpText => 'Любой день недели';

  @override
  String habitEdit_reminder_freq_week_text(String days) {
    return 'Каждую неделю в $days';
  }

  @override
  String get habitEdit_reminder_freq_monthHelpText => 'Любой день месяца';

  @override
  String habitEdit_reminder_freq_month_text(String days) {
    return 'Каждый месяц в $days дни';
  }

  @override
  String get habitEdit_reminderQuest_hintText =>
      'Вопрос, напр., Вы занимались сегодня?';

  @override
  String get habitEdit_reminder_dialogTitle => 'Выберите тип напоминания';

  @override
  String get habitEdit_reminder_dialogType_whenNeeded =>
      'Когда нужно проверить';

  @override
  String get habitEdit_reminder_dialogType_daily => 'Ежедневно';

  @override
  String get habitEdit_reminder_dialogType_week => 'Еженедельно';

  @override
  String get habitEdit_reminder_dialogType_month => 'Ежемесячно';

  @override
  String get habitEdit_reminder_dialogConfirm => 'подтвердить';

  @override
  String get habitEdit_reminder_dialogCancel => 'отмена';

  @override
  String get habitEdit_reminder_cancelDialogTitle => 'Подтвердить';

  @override
  String get habitEdit_reminder_cancelDialogSubtitle =>
      'Вы уверены, что хотите удалить это напоминание';

  @override
  String get habitEdit_reminder_cancelDialogConfirm => 'подтвердить';

  @override
  String get habitEdit_reminder_cancelDialogCancel => 'отмена';

  @override
  String get habitEdit_reminder_weekdayText_monday => 'Пн';

  @override
  String get habitEdit_reminder_weekdayText_tuesday => 'Вт';

  @override
  String get habitEdit_reminder_weekdayText_wednesday => 'Ср';

  @override
  String get habitEdit_reminder_weekdayText_thursday => 'Чт';

  @override
  String get habitEdit_reminder_weekdayText_friday => 'Пт';

  @override
  String get habitEdit_reminder_weekdayText_saturday => 'Сб';

  @override
  String get habitEdit_reminder_weekdayText_sunday => 'Вс';

  @override
  String get habitEdit_desc_hintText => 'Редактор, поддерживает Markdown';

  @override
  String get habitEdit_create_datetime_prefix => 'Создано: ';

  @override
  String get habitEdit_modify_datetime_prefix => 'Изменено: ';

  @override
  String get habitDisplay_fab_text => 'Новая Привычка';

  @override
  String get habitDisplay_emptyImage_text_01 =>
      'Путешествие в тысячу миль начинается с одного шага';

  @override
  String get habitDisplay_notFoundImage_text_01 => 'No matching habits found';

  @override
  String habitDisplay_notFoundImage_text_02(String keyword) {
    return 'No matching habits for \"$keyword\"';
  }

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_title =>
      'Архивировать выбранные привычки?';

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_confirm => 'подтвердить';

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_cancel => 'отмена';

  @override
  String habitDisplay_archiveHabitsSuccSnackbarText(int count) {
    return 'Архивировано $count привычек';
  }

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_title =>
      'Разархивировать выбранные привычки?';

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_confirm => 'подтвердить';

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_cancel => 'отмена';

  @override
  String habitDisplay_unarchiveHabitsSuccSnackbarText(int count) {
    return 'Разархивировано $count привычек';
  }

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_title =>
      'Удалить выбранные привычки?';

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_confirm => 'подтвердить';

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_cancel => 'отмена';

  @override
  String habitDisplay_deleteHabitsSuccSnackbarText(int count) {
    return 'Удалено $count привычек';
  }

  @override
  String habitDisplay_deleteSingleHabitSuccSnackbarText(String name) {
    return 'Удалена привычка: «$name»';
  }

  @override
  String habitDisplay_exportHabitsSuccSnackbarText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exported $count habits.',
      one: 'Exported habit.',
    );
    return '$_temp0';
  }

  @override
  String get habitDisplay_exportAllHabitsSuccSnackbarText =>
      'Exported All Habits';

  @override
  String get habitDisplay_editPopMenu_selectAll => 'Выбрать всё';

  @override
  String get habitDisplay_selectButton_label => 'Выбрать';

  @override
  String get habitDisplay_doneButton_label => 'Готово';

  @override
  String habitDisplay_selectedHabits_title(int count) {
    return 'Selected $count';
  }

  @override
  String get habitDisplay_editPopMenu_export => 'Экспорт';

  @override
  String get habitDisplay_editPopMenu_delete => 'Удалить';

  @override
  String get habitDisplay_editPopMenu_clone => 'Шаблон';

  @override
  String get habitDisplay_editButton_tooltip => 'Редактировать';

  @override
  String get habitDisplay_archiveButton_tooltip => 'Архивировать';

  @override
  String get habitDisplay_unarchiveButton_tooltip => 'Разархивировать';

  @override
  String get habitDisplay_settingButton_tooltip => 'Настройки';

  @override
  String get habitDisplay_statsMenu_statSubgroupText => 'Текущие';

  @override
  String get habitDisplay_statsMenu_completedTileText => 'Завершённые';

  @override
  String get habitDisplay_statsMenu_inProgresTileText => 'В прогрессе';

  @override
  String get habitDisplay_statsMenu_archivedTileText => 'Архивированные';

  @override
  String get habitDisplay_statsMenu_popularitySubgroupText =>
      'Топ привычек: изменения за последние 30 дней';

  @override
  String get habitDisplay_statisticsAction_label => 'Statistics';

  @override
  String get habitDisplay_displayFilterAction_label => 'Display Filter';

  @override
  String get habitDisplay_displayFilter_inProgress => 'В прогрессе';

  @override
  String get habitDisplay_displayFilter_archived => 'Архивированные';

  @override
  String get habitDisplay_displayFilter_completed => 'Завершённые';

  @override
  String get common_appThemeMode_light => 'Светлая';

  @override
  String get common_appThemeMode_dark => 'Тёмная';

  @override
  String get common_appThemeMode_followSystem => 'Авто';

  @override
  String get habitDisplay_mainMenu_showArchivedTileText =>
      'Показать Архивированные';

  @override
  String get habitDisplay_mainMenu_showCompletedTileText =>
      'Показать Завершённые';

  @override
  String get habitDisplay_mainMenu_showActivedTileText => 'Показать Активные';

  @override
  String get habitDisplay_mainMenu_settingTileText => 'Настройки';

  @override
  String get habitDisplay_groupType_name => 'По Названию';

  @override
  String get habitDisplay_groupType_colorType => 'По Цвету';

  @override
  String get habitDisplay_groupType_createDate => 'By Creation Date';

  @override
  String get habitDisplay_groupType_habitCount => 'By Habit Count';

  @override
  String get habitDisplay_groupTypeDialog_title => 'Group Sort';

  @override
  String get habitDisplay_groupTypeDialog_confirm => 'подтвердить';

  @override
  String get habitDisplay_groupTypeDialog_cancel => 'отмена';

  @override
  String get habitDisplay_groupTypeDialog_none => 'Flat';

  @override
  String get habitDisplay_editPopMenu_groupModify => 'Modify Group';

  @override
  String get habitDisplay_groupModifyDialog_title => 'Modify Group';

  @override
  String get habitDisplay_groupModifyDialog_removeGroup => 'Remove Group';

  @override
  String get habitDisplay_groupModifyDialog_emptyGroups =>
      'No groups available';

  @override
  String get habitDisplay_groupModifyDialog_alreadyInGroup =>
      'Selected habits are already in this group';

  @override
  String get habitDisplay_groupModifyDialog_createGroup => 'Create Group';

  @override
  String get habitDisplay_groupModifyDialog_saveAndApply => 'Save & Apply';

  @override
  String get habitDisplay_groupModifyConfirm_titleNew => 'Move to Group';

  @override
  String get habitDisplay_groupModifyConfirm_titleMixed =>
      'Confirm Group Change';

  @override
  String habitDisplay_groupModifyConfirm_bodyNewGroup(String groupName) {
    return '$groupName habits will be moved to this group';
  }

  @override
  String get habitDisplay_groupModifyConfirm_bodyRemoveGroup =>
      'Habits will have their group removed';

  @override
  String habitDisplay_groupModifyConfirm_bodyChangeStat(
    int count,
    String fromGroup,
    String toGroup,
    int remainingGroupCount,
    int totalGroupCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      remainingGroupCount,
      locale: localeName,
      other:
          ' and $remainingGroupCount more groups ($totalGroupCount groups in total)',
      one: ' and 1 more group ($totalGroupCount groups in total)',
      zero: '',
    );
    String _temp1 = intl.Intl.pluralLogic(
      remainingGroupCount,
      locale: localeName,
      other:
          ' and $remainingGroupCount more groups ($totalGroupCount groups in total)',
      one: ' and 1 more group ($totalGroupCount groups in total)',
      zero: '',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count habits will change from \"$fromGroup\"$_temp0 to \"$toGroup\"',
      one:
          '$count habit will change from \"$fromGroup\"$_temp1 to \"$toGroup\"',
    );
    return '$_temp2';
  }

  @override
  String habitDisplay_groupModifyConfirm_bodyAddStat(
    int count,
    String toGroup,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uncategorized habits will be added to \"$toGroup\"',
      one: '$count uncategorized habit will be added to \"$toGroup\"',
    );
    return '$_temp0';
  }

  @override
  String habitDisplay_groupModifyConfirm_bodyRemoveStat(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habits will have their groups removed',
      one: '$count habit will have its group removed',
    );
    return '$_temp0';
  }

  @override
  String get habitDisplay_groupModifyConfirm_nameSeparator => ', ';

  @override
  String habitDisplay_groupModify_snackbarText(int count, String groupName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count habits to \"$groupName\"',
      one: 'Moved habit to \"$groupName\"',
    );
    return '$_temp0';
  }

  @override
  String habitDisplay_groupModify_snackbarTextRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removed groups from $count habits',
      one: 'Removed group from habit',
    );
    return '$_temp0';
  }

  @override
  String get habitDisplay_groupModify_undoFailed =>
      'Group has been modified elsewhere, cannot undo';

  @override
  String get habitDisplay_sort_reverseText => 'Обратная';

  @override
  String get habitDisplay_sortDirection_asc => '(Восходящая)';

  @override
  String get habitDisplay_sortDirection_Desc => '(Нисходящая)';

  @override
  String get habitDisplay_sortType_manual => 'Свой порядок';

  @override
  String get habitDisplay_sortType_name => 'По Названию';

  @override
  String get habitDisplay_sortType_colorType => 'По Цвету';

  @override
  String get habitDisplay_sortType_progress => 'По Частоте';

  @override
  String get habitDisplay_sortType_startT => 'По Дате Начала';

  @override
  String get habitDisplay_sortType_status => 'По Статусу';

  @override
  String get habitDisplay_sortTypeDialog_title => 'Сортировка';

  @override
  String get habitDisplay_sortTypeDialog_confirm => 'подтвердить';

  @override
  String get habitDisplay_sortTypeDialog_cancel => 'отмена';

  @override
  String get habitDisplay_debug_debugSubgroup_title => '🛠 Отладка';

  @override
  String get habitDisplay_searchBar_hintText => 'Search habits';

  @override
  String get habitDisplay_searchFilter_ongoing => 'Ongoing';

  @override
  String get habitDisplay_searchFilter_ongoing_desc =>
      'Shows habits that are currently active and ongoing (not archived or deleted).';

  @override
  String get habitDisplay_searchFilter_completed => 'Завершённые';

  @override
  String get habitDisplay_searchFilter_habitType_groupTitle => 'Тип привычки';

  @override
  String get habitDisplay_searchFilter_tooltips => 'Show Filters';

  @override
  String get habitDisplay_searchFilter_clearFilter => 'Clear Filters';

  @override
  String get habitDisplay_tab_habits_label => 'Habits';

  @override
  String get habitDisplay_tab_today_label => 'Сегодня';

  @override
  String get habitToday_appBar_title => 'Сегодня';

  @override
  String get habitToday_image_desc => 'YOU MADE IT';

  @override
  String habitToday_card_subtitle_text(int days) {
    return 'Kept it up for $days days';
  }

  @override
  String get habitToday_card_donePlusButton_label => 'Done+';

  @override
  String get habitToday_card_skipPlusButton_label => 'Skip+';

  @override
  String get habitDetail_editButton_tooltip => 'Редактировать';

  @override
  String get habitDetail_recordCalendar_label => 'Check in';

  @override
  String get habitDetail_recordCalendar_tooltip => 'Open check-in calendar';

  @override
  String get habitDetail_editPopMenu_unarchive => 'Разархивировать';

  @override
  String get habitDetail_editPopMenu_archive => 'Архивировать';

  @override
  String get habitDetail_editPopMenu_export => 'Экспорт';

  @override
  String get habitDetail_editPopMenu_delete => 'Удалить';

  @override
  String get habitDetail_editPopMenu_clone => 'Шаблон';

  @override
  String get habitDetail_confirmDialog_confirm => 'подтвердить';

  @override
  String get habitDetail_confirmDialog_cancel => 'отмена';

  @override
  String get habitDetail_archiveConfirmDialog_titleText =>
      'Архивировать Привычку?';

  @override
  String get habitDetail_unarchiveConfirmDialog_titleText =>
      'Разархивировать Привычку?';

  @override
  String get habitDetail_deleteConfirmDialog_titleText => 'Удалить Привычку?';

  @override
  String get habitDetail_summary_title => 'Итоги';

  @override
  String habitDetail_summary_body(String score, int days) {
    return 'Текущая оценка - $score, и уже прошло $days дней со времени начала.';
  }

  @override
  String habitDetail_summary_preBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Начнётся через $days дней.',
      many: 'Начнётся через $days дней.',
      few: 'Начнётся через $days дня.',
      one: 'Начнётся через $days день.',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_heatmap_leftHelpText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: '',
      two: 'НЕИСКОРЕНО',
      one: 'НЕЗАКОНЧЕНО',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_heatmap_rightHelpText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: '',
      two: 'БЕЗУПРЕЧНО',
      one: 'ПЕРЕВЫПОЛНЕНО',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_descDailyGoal_titleText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: 'Цель',
      two: 'Порог',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_descDailyGoal_unitText(String unit) {
    return 'Единицы: $unit';
  }

  @override
  String get habitDetail_descDailyGoal_unitEmptyText => 'null';

  @override
  String habitDetail_descTargetDays_titleText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: 'Дней',
    );
    return '$_temp0';
  }

  @override
  String get habitDetail_descTargetDays_unitText => 'д';

  @override
  String get habitDetail_descRecordsNum_titleText => 'Записей';

  @override
  String get habitDetail_scoreChart_title => 'Оценка';

  @override
  String get habitDetail_scoreChartCombine_dailyText => 'День';

  @override
  String get habitDetail_scoreChartCombine_weeklyText => 'Неделя';

  @override
  String get habitDetail_scoreChartCombine_monthlyText => 'Месяц';

  @override
  String get habitDetail_scoreChartCombine_yearlyText => 'Год';

  @override
  String get habitDetail_freqChart_freqTitle => 'Частота';

  @override
  String get habitDetail_freqChart_historyTitle => 'История';

  @override
  String get habitDetail_freqChart_combinedTitle => 'Частота и История';

  @override
  String get habitDetail_freqChartCombine_weeklyText => 'Неделя';

  @override
  String get habitDetail_freqChartCombine_monthlyText => 'Месяц';

  @override
  String get habitDetail_freqChartCombine_yearlyText => 'Год';

  @override
  String get habitDetail_freqChartNaviBar_nowText => 'Сейчас';

  @override
  String get habitDetail_freqChart_expanded_hideTooltip =>
      'Спрятать историческую диаграмму';

  @override
  String get habitDetail_freqChart_expanded_showTooltip =>
      'Показать историческую диаграмму';

  @override
  String get habitDetail_descSubgroup_title => 'Заметка';

  @override
  String get habitDetail_otherSubgroup_title => 'Другое';

  @override
  String get habitDetail_habitType_title => 'Тип';

  @override
  String get habitDetail_reminderTile_title => 'Напоминание';

  @override
  String get habitDetail_freqTile_title => 'Повторять';

  @override
  String get habitDetail_startDateTile_title => 'Дата начала';

  @override
  String get habitDetail_createDateTile_title => 'Создано';

  @override
  String get habitDetail_modifyDateTile_title => 'Изменено';

  @override
  String get habitDetail_editHeatmapCal_dateButtonText => 'дата';

  @override
  String get habitDetail_editHeatmapCal_valueButtonText => 'значение';

  @override
  String get habitDetail_editHeatmapCal_backToToday_tooltipText =>
      'назад к сегодня';

  @override
  String get common_loadError_text => 'Failed to load';

  @override
  String get common_loadError_retryText => 'Попробовать снова';

  @override
  String get habitDetail_notFoundText => 'Загрузка привычки не удалась';

  @override
  String get habitDetail_notFoundRetryText => 'Попробовать снова';

  @override
  String get habitDetail_changeGoal_title => 'Изменить цель';

  @override
  String habitDetail_changeGoal_currentChipText(String goal) {
    return 'текущая: $goal';
  }

  @override
  String habitDetail_changeGoal_doneChipText(String goal) {
    return 'сделано: $goal';
  }

  @override
  String get habitDetail_changeGoal_undoneChipText => 'не сделано';

  @override
  String habitDetail_changeGoal_extraChipText(String goal) {
    return '$goal';
  }

  @override
  String habitDetail_changeGoal_helpText(String goal) {
    return 'Дневная цель, по умолчанию: $goal';
  }

  @override
  String get habitDetail_changeGoal_cancelText => 'отмена';

  @override
  String get habitDetail_changeGoal_saveText => 'сохранить';

  @override
  String get habitDetail_skipReason_title => 'Причина пропуска';

  @override
  String get habitDetail_skipReason_bodyHelpText =>
      'Напишите здесь что-нибудь...';

  @override
  String get habitDetail_skipReason_cancelText => 'отмена';

  @override
  String get habitDetail_skipReason_saveText => 'сохранить';

  @override
  String get appSetting_appbar_titleText => 'Настройки';

  @override
  String get appSetting_displaySubgroupText => 'Отобразить';

  @override
  String get appSetting_operationSubgroupText => 'Операция';

  @override
  String get appSetting_dragCalendarByPageTile_titleText =>
      'Перетаскивать календарь по странице';

  @override
  String get appSetting_dragCalendarByPageTile_subtitleText =>
      'Если переключатель включен, календарь панели приложений на домашней странице будет перетаскиваться по странице. По умолчанию переключатель отключен.';

  @override
  String get appSetting_changeRecordStatusOpTile_titleText =>
      'Изменить статус записи';

  @override
  String get appSetting_changeRecordStatusOpTile_subtitleText =>
      'Измените поведение клика, чтобы изменить статус ежедневных записей на главной странице.';

  @override
  String get appSetting_openRecordStatusDialogOpTile_titleText =>
      'Открыть подробную запись';

  @override
  String get appSetting_openRecordStatusDialogOpTile_subtitleText =>
      'Измените поведение клика, чтобы открыть подробное всплывающее окно для ежедневных записей на главной странице.';

  @override
  String get appSetting_expandTimerDelayTile_titleText => 'Group expand delay';

  @override
  String get appSetting_expandTimerDelayTile_subtitleText =>
      'Set how long to hover over a collapsed group header before it auto-expands during drag-and-drop.';

  @override
  String get appSetting_expandTimerDelay_default => 'Default';

  @override
  String get appSetting_expandTimerDelay_fast => 'Fast';

  @override
  String get appSetting_expandTimerDelay_slow => 'Slow';

  @override
  String get appSetting_appThemeColorTile_titleText => 'Theme Color';

  @override
  String get appSetting_appThemeModeTile_titleText => 'Theme Mode';

  @override
  String get appSetting_appThemeColorChosenDiloag_titleText =>
      'Выберите Цвет Темы';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_android =>
      'Использовать основной цвет обоев (Android 12+)';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_linux =>
      'Use GTK+ theme\'s selected background color';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_macos =>
      'Use system theme color';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_windows =>
      'Use system accent or window/glass color';

  @override
  String get appSetting_firstDayOfWeek_titleText => 'Первый день недели';

  @override
  String get appSetting_firstDayOfWeekDialog_titleText =>
      'Показывать первый день недели';

  @override
  String get appSetting_firstDayOfWeekDialog_defaultText => ' (По умолчанию)';

  @override
  String appSetting_changeLanguage_followSystem_text(String localeName) {
    return 'Как в системе ($localeName)';
  }

  @override
  String get appSetting_changeLanguage_followSystem_noLocale_text =>
      'Как в системе';

  @override
  String get appSetting_changeLanguageTile_titleText => 'Язык';

  @override
  String get appSetting_changeLanguageDialog_titleText => 'Выбор языка';

  @override
  String appSetting_changeLanguageDialog_currentLanguage_text(
    String localeName,
  ) {
    return 'Current language: $localeName';
  }

  @override
  String get appSetting_languageSubgroupText => 'Language';

  @override
  String get appSetting_openSystemLanguageTile_titleText =>
      'System Language Settings';

  @override
  String get appSetting_openSystemLanguageTile_dialogTitle =>
      'Open System Language Settings';

  @override
  String get appSetting_openSystemLanguageTile_macosDialogContent =>
      'Due to macOS limitations, the app language cannot be changed directly. To switch languages, follow these steps:\n\n1. Open **System Settings > General > Language & Region**\n2. Add this app in the **Applications** list and choose a language';

  @override
  String appSetting_dateDisplayFormat_titleText(String formatTemplate) {
    return 'Формат отображения даты ($formatTemplate)';
  }

  @override
  String get appSetting_dateDisplayFormat_titleTemplate_followSystemText =>
      'как в системе';

  @override
  String get appSetting_dateDisplayFormat_subTitleText =>
      'Настроенный формат даты будет применен к отображению даты на странице «Подробности привычки».';

  @override
  String get appSetting_compactUISwitcher_titleText =>
      'Включить компактный интерфейс на странице привычек';

  @override
  String get appSetting_compactUISwitcher_subtitleText =>
      'Позволяет показывать больше контента в таблице привычек, но некоторые элементы интерфейса и текст могут оказаться меньше.';

  @override
  String get appSetting_appleCollapsedSidebarSwitcher_titleText =>
      'Show horizontal Sidebar';

  @override
  String get appSetting_appleCollapsedSidebarSwitcher_subtitleText =>
      'Show navigation destinations in the top bar while the Sidebar is hidden.';

  @override
  String get appSetting_collapsed_calendar_bararea_titleText =>
      'Размер области отметок привычек';

  @override
  String get appSetting_collapsed_calendar_bararea_subtitleText =>
      'Adjust percentage for more/less space in habits check table area.';

  @override
  String get appSetting_collapsed_calendar_bararea_defaultText =>
      'По умолчанию';

  @override
  String get appSetting_reminderSubgroupText => 'Напоминание и уведомление';

  @override
  String get appSetting_dailyReminder_titleText => 'Ежедневное напоминание';

  @override
  String get appSetting_backupAndRestoreSubgroupText =>
      'Резервное копирование и восстановление';

  @override
  String get appSetting_export_titleText => 'Экспорт';

  @override
  String get appSetting_export_subtitleText =>
      'Привычки экспортируются в формате JSON. Этот файл можно импортировать обратно.';

  @override
  String get appSetting_import_titleText => 'Импорт';

  @override
  String get appSetting_import_subtitleText => 'Импорт привычек из json файла.';

  @override
  String get appSetting_thirdPartyImport_titleText => 'Import from third-party';

  @override
  String get appSetting_thirdPartyImport_subtitleText =>
      'Import habits from other habit tracker apps';

  @override
  String get appSetting_thirdPartyImport_provider_loopName =>
      'Loop Habit Tracker';

  @override
  String get appSetting_thirdPartyImport_provider_versionHint =>
      'Supports CSV (tested up to <ver/>)';

  @override
  String appSetting_importDialog_confirmTitle(int count) {
    return 'Подтвердить импорт $count привычек?';
  }

  @override
  String get appSetting_importDialog_confirmSubtitle =>
      'Примечание: импорт не удаляет существующие привычки.';

  @override
  String get appSetting_importDialog_option_includeHabits => 'Include habits';

  @override
  String get appSetting_importDialog_option_includeGroups => 'Include groups';

  @override
  String appSetting_importDialog_tile_includeHabits(int count) {
    return 'Include $count habits';
  }

  @override
  String appSetting_importDialog_tile_includeGroups(int count) {
    return 'Include $count groups';
  }

  @override
  String appSetting_importConfirmDialog_sourceLabel(String provider) {
    return 'Source: $provider';
  }

  @override
  String get appSetting_thirdPartyImport_error_fileReadError =>
      'Failed to read the selected file.';

  @override
  String get appSetting_thirdPartyImport_error_noHabitsFound =>
      'No habits found in the import file.';

  @override
  String get appSetting_thirdPartyImport_error_parseError =>
      'Failed to parse import file';

  @override
  String get appSetting_thirdPartyImport_error_unknown =>
      'An unexpected error occurred during import.';

  @override
  String get appSetting_importDialog_confirm_confirmText => 'подтвердить';

  @override
  String get appSetting_importDialog_confirm_cancelText => 'отмена';

  @override
  String appSetting_importDialog_importingTitle(
    int completeCount,
    int totalCount,
  ) {
    return 'Импортировано $completeCount/$totalCount';
  }

  @override
  String appSetting_importDialog_completeTitle(int count) {
    return 'Завершён импорт $count';
  }

  @override
  String appSetting_importDialog_completeTitleGroups(int count) {
    return 'Groups imported: $count';
  }

  @override
  String get appSetting_importDialog_complete_closeLabel => 'закрыть';

  @override
  String get appSetting_resetConfig_titleText => 'Сбросить настройки';

  @override
  String get appSetting_resetConfig_subtitleText =>
      'Сбросить все настройки к значениям по умолчанию.';

  @override
  String get appSetting_resetConfigDialog_titleText => 'Сбросить настройки?';

  @override
  String get appSetting_resetConfigDialog_subtitleText =>
      'После сброса нужно будет перезапустить приложение.';

  @override
  String get appSetting_resetConfigDialog_cancelText => 'отмена';

  @override
  String get appSetting_resetConfigDialog_confirmText => 'подтвердить';

  @override
  String get appSetting_resetConfigSuccess_snackbarText =>
      'настройки приложения сброшены';

  @override
  String get appSetting_otherSubgroupText => 'Другие';

  @override
  String get appSetting_developMode_titleText => 'Режим Разработчика';

  @override
  String get appSetting_clearCache_titleText => 'Очистить кэш';

  @override
  String get appSetting_clearCacheDialog_titleText => 'Очистить кеш';

  @override
  String get appSetting_clearCacheDialog_subtitleText =>
      'После очистки кэша некоторые пользовательские значения будут восстановлены по умолчанию.';

  @override
  String get appSetting_clearCacheDialog_cancelText => 'отмена';

  @override
  String get appSetting_clearCacheDialog_confirmText => 'подтвердить';

  @override
  String get appSetting_clearCache_snackBar_partSuccText =>
      'Не удалось частично очистить кэш';

  @override
  String get appSetting_clearCache_snackBar_succText => 'Кэш успешно очищен';

  @override
  String get appSetting_clearCache_snackBar_failText =>
      'Не удалось очистить кэш';

  @override
  String get appSetting_debugger_titleText => 'Отладочная информация';

  @override
  String get appSetting_about_titleText => 'О приложении';

  @override
  String get appSetting_experimentalFeatureTile_titleText =>
      'Экспериментальные возможности';

  @override
  String get appSetting_synSubgroupText => 'Синхронизировать';

  @override
  String get appSetting_syncOption_titleText => 'Настройки синхронизации';

  @override
  String get appSetting_notify_titleTile => 'Оповещения';

  @override
  String get appSetting_notify_subtitleTile => 'Настройка оповещения';

  @override
  String get appSetting_notify_subtitleTile_android =>
      'Нажмите, чтобы открыть настройки системных оповещений';

  @override
  String get appSync_nowTile_titleText => 'Синхронизировать сейчас';

  @override
  String get appSync_nowTile_titleText_syncing => 'Синхронизация';

  @override
  String appSync_nowTile_dateFormat(DateTime ymd, DateTime jms) {
    final intl.DateFormat ymdDateFormat = intl.DateFormat.yMd(localeName);
    final String ymdString = ymdDateFormat.format(ymd);
    final intl.DateFormat jmsDateFormat = intl.DateFormat.jms(localeName);
    final String jmsString = jmsDateFormat.format(jms);

    return '$ymdString $jmsString';
  }

  @override
  String get appSync_nowTile_text_noDate => 'Последняя синхронизация: не было';

  @override
  String appSync_nowTile_text(String dateStr) {
    return 'Последняя синхронизация: $dateStr';
  }

  @override
  String get appSync_nowTile_errorText_noDate =>
      'Последняя синхронизация (ошибка): не было';

  @override
  String appSync_nowTile_errorText(String dateStr) {
    return 'Последняя синхронизация (ошибка): $dateStr';
  }

  @override
  String get appSync_nowTile_syncingText => 'Синхронизация...';

  @override
  String appSync_nowTile_syncingText_withPrt(num prt) {
    final intl.NumberFormat prtNumberFormat =
        intl.NumberFormat.decimalPercentPattern(
          locale: localeName,
          decimalDigits: 2,
        );
    final String prtString = prtNumberFormat.format(prt);

    return 'Синхронизирую: $prtString';
  }

  @override
  String get appSync_nowTile_cancellingText => 'Отменяется...';

  @override
  String get appSync_nowTile_cancelText_noDate =>
      'Последняя синхронизация (отменена): не было';

  @override
  String appSync_nowTile_cancelText(String dateStr) {
    return 'Последняя синхронизация (отменена): $dateStr';
  }

  @override
  String get appSync_failedTile_titleText => 'Проверить журналы ошибок';

  @override
  String appSync_failedTile_errorText(String info) {
    return '[Error]: $info';
  }

  @override
  String appSync_failedTile_webdavMulti_counterText(String reason, int count) {
    return '$reason: $count';
  }

  @override
  String appSync_webdav_resultStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'success': 'Выполнено',
      'cancelled': 'Отменено',
      'failed': 'Ошибка',
      'multi': 'Несколько состояний',
      'other': 'Неизвестное состояние',
    });
    return '$_temp0';
  }

  @override
  String appSync_webdav_resultStatus_withReason(String status, String reason) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'success': 'Выполнено по причине $reason',
      'cancelled': 'Отменено по причине $reason',
      'failed': 'Провалено по причине $reason',
      'multi': 'Несколько состояний по причине $reason',
      'other': 'Неизвестное состояние',
    });
    return '$_temp0';
  }

  @override
  String appSync_webdav_resultReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'error': 'Ошибка',
      'userAction': 'Требуется действие',
      'missingHabitUuid': 'Отсутствует UUID привычки',
      'empty': 'Пустые данные',
      'other': 'Неизвестная причина',
    });
    return '$_temp0';
  }

  @override
  String get appSync_webdav_newServerConfirmDialog_titleText =>
      'Новое местоположение';

  @override
  String get appSync_webdav_newServerConfirmDialog_subtitleText =>
      'Синхронизация создаст необходимые папки и загрузит локальные привычки на сервер. Продолжать?';

  @override
  String get appSync_webdav_newServerConfirmDialog_confirmText =>
      'Синхронизировать сейчас!';

  @override
  String get appSync_webdav_oldServerConfirmDialog_titleText =>
      'Подтвердите синхронизацию';

  @override
  String get appSync_webdav_oldServerConfirmDialog_subtitleText =>
      'Папка не пустая. Синхронизация объединит локальные привычки с теми что со сервера. Продолжить?';

  @override
  String get appSync_webdav_oldServerConfirmDialog_confirmText =>
      'Подтверждение слияния';

  @override
  String get appSync_exportAllLogsTile_titleText =>
      'Экспорт журналов неудачной синхронизации';

  @override
  String appSync_exportAllLogsTile_subtitleText(String isEmpty) {
    String _temp0 = intl.Intl.selectLogic(isEmpty, {
      'true': 'Нет журналов',
      'false': 'Нажмите для экспорта',
      'other': 'загрузка...',
    });
    return '$_temp0';
  }

  @override
  String appSync_syncServerType_text(String name, String isCurrent) {
    String _temp0 = intl.Intl.selectLogic(isCurrent, {
      'true': 'Текущая: ',
      'other': '',
    });
    String _temp1 = intl.Intl.selectLogic(name, {
      'webdav': 'WebDAV',
      'fake': 'Фальшивая (Только для отладки)',
      'other': 'Неизвестная ($name)',
    });
    return '$_temp0$_temp1';
  }

  @override
  String appSync_networkType_text(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'mobile': 'Мобильный',
      'wifi': 'Wifi',
      'other': 'Неизвестно',
    });
    return '$_temp0';
  }

  @override
  String appSync_syncInterval_text(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'manual': 'Вручную',
      'minute5': '5 минут',
      'minute15': '15 минут',
      'minute30': '30 минут',
      'hour1': '1 Hour',
      'other': 'Неизвестно',
    });
    return '$_temp0';
  }

  @override
  String get appSync_syncIntervalTile_title => 'Интервал получения';

  @override
  String get appSync_summaryTile_title => 'Сервер синхронизации';

  @override
  String get appSync_summaryTile_subtitle_text_notConfigured => 'Не настроено';

  @override
  String get appSync_exportAllLogsTile_exportSubjectText =>
      'Все последние ошибки синхронизации';

  @override
  String get appSync_serverEditor_saveDialog_titleText =>
      'Подтвердить сохранение изменений';

  @override
  String get appSync_serverEditor_saveDialog_subtitleText =>
      'Сохранение перетрёт предыдущие настройки сервера';

  @override
  String get appSync_serverEditor_exitDialog_titleText =>
      'Несохранённые изменения';

  @override
  String get appSync_serverEditor_exitDialog_subtitleText =>
      'Выход отбросит все несохранённые изменения.';

  @override
  String get appSync_serverEditor_deleteDialog_titleText =>
      'Подтвердить удаление';

  @override
  String get appSync_serverEditor_deleteDialog_subtitleText =>
      'Удаление удаляет текущую конфигурацию сервера.';

  @override
  String get appSync_serverEditor_titleText_add => 'Новый сервер синхронизации';

  @override
  String get appSync_serverEditor_titleText_modify =>
      'Изменить сервер синхронизации';

  @override
  String get appSync_serverEditor_advance_titleText => 'Расширенные настройки';

  @override
  String get appSync_serverEditor_pathTile_titleText => 'Путь';

  @override
  String get appSync_serverEditor_pathTile_hintText =>
      'Введите правильный путь WebDAV.';

  @override
  String get appSync_serverEditor_pathTile_errorText_emptyPath =>
      'Путь не должен быть пустым!';

  @override
  String get appSync_serverEditor_usernameTile_titleText => 'Имя пользователя';

  @override
  String get appSync_serverEditor_usernameTile_hintText =>
      'Введите имя пользователя, если оно не требуется, оставьте его пустым.';

  @override
  String get appSync_serverEditor_passwordTile_titleText => 'Пароль';

  @override
  String get appSync_serverEditor_ignoreSSLTile_titleText =>
      'Игнорировать проблемы с TLS сертификатом';

  @override
  String get appSync_serverEditor_timeoutTile_titleText =>
      'Время ожидания синхронизации';

  @override
  String appSync_serverEditor_timeoutTile_hintText(int seconds, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds$unit',
      zero: 'Infinite',
    );
    return 'По умолчанию: $_temp0';
  }

  @override
  String get appSync_serverEditor_timeoutTile_unitText => 'с';

  @override
  String get appSync_serverEditor_connTimeoutTile_titleText =>
      'Тайм-аут сетевого соединения, в секундах';

  @override
  String appSync_serverEditor_connTimeoutTile_hintText(
    int seconds,
    String unit,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds$unit',
      zero: 'Infinite',
    );
    return 'По умолчанию: $_temp0';
  }

  @override
  String get appSync_serverEditor_connTimeoutTile_unitText => 'с';

  @override
  String get appSync_serverEditor_connRetryCountTile_titleText =>
      'Количество повторных попыток подключения к сети';

  @override
  String appSync_serverEditor_connRetryCountTile_hintText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      zero: 'Повторы отключены',
    );
    return 'По умолчанию: $_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_titleText =>
      'Режим сетевой синхронизации';

  @override
  String appSync_serverEditor_netTypeTile_typeTooltip(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'mobile': 'Синхронизация по мобильному интернету',
      'wifi': 'Синхронизация по Wifi',
      'other': 'Неизвестно',
    });
    return '$_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_lowDataText =>
      'Низкое потребление данных';

  @override
  String get appSync_noti_readyToSync_body => 'Подготовка к синхронизации...';

  @override
  String appSync_noti_syncing_title(String synced, String type) {
    String _temp0 = intl.Intl.selectLogic(synced, {
      'synced': 'Синхронизировано ($type)',
      'failed': 'Ошибка синхронизации ($type)',
      'other': 'Синхронизация ($type)',
    });
    return '$_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_lowDataTooltip =>
      'Синхронизация в режиме низких данных';

  @override
  String get experimentalFeatures_warnginBanner_title =>
      'Включено одну или несколько экспериментальных возможностей. Используйте с осторожностью.';

  @override
  String get experimentalFeatures_habitSyncTile_titleText =>
      'Синхронизация привычек с облаком';

  @override
  String get experimentalFeatures_habitSyncTile_subtitleText =>
      'После включения, опция синхронизации приложения появится в настройках';

  @override
  String experimentalFeatures_warnTile_titleText(String syncName) {
    return 'Экспериментальная возможность ($syncName) отключена, но она все ещё работает.';
  }

  @override
  String experimentalFeatures_warnTile_forHabitSyncText(String menuName) {
    return 'Чтобы полностью отключить долго нажмите, чтобы получить доступ к \'$menuName\' и выключите его.';
  }

  @override
  String get experimentalFeatures_habitSearchTile_titleText => 'Habit Search';

  @override
  String get experimentalFeatures_habitSearchTile_subtitleText =>
      'Once enabled, a search bar will appear at the top of the Habits screen and allowing to search habits.';

  @override
  String get appAbout_appbarTile_titleText => 'О приложении';

  @override
  String appAbout_versionTile_titleText(String appVersion) {
    return 'Версия: $appVersion';
  }

  @override
  String get appAbout_versionTile_changeLogPath => 'CHANGELOG.md';

  @override
  String get appAbout_sourceCodeTile_titleText => 'Исходный код';

  @override
  String get appAbout_issueTrackerTile_titleText => 'Баг трекер';

  @override
  String get appAbout_contactEmailTile_titleText => 'Написать мне';

  @override
  String get appAbout_contactEmailTile_emailBody =>
      'Hi, I\'m glad you reached out to me.\nIf you\'re reporting a bug, please indicate the app version and describe the steps to reproduce it.\n--------------------------------------';

  @override
  String get appAbout_licenseTile_titleText => 'Лицензия';

  @override
  String get appAbout_licenseTile_subtitleText => 'Apache License, Version 2.0';

  @override
  String get appAbout_licenseThirdPartyTile_titleText =>
      'Third Party Licensing Statement';

  @override
  String get appAbout_licenseThirdPartyTile_subtitleText => 'flutter';

  @override
  String get appAbout_privacyTile_titleText => 'Конфиденциальность';

  @override
  String get appAbout_privacyTile_subTitleText =>
      'Ознакомьтесь с политикой конфиденциальности в этом приложении';

  @override
  String get privacyNotice_summary =>
      'Habit data stays on this device unless you sync it to your server.\n\nWith your consent, the app reads device information to adapt the display and diagnose problems. Logs may include file paths and server addresses. You can still check in if you decline.';

  @override
  String get privacyNotice_policy => 'Privacy policy (Chinese)';

  @override
  String get privacyNotice_decline => 'Decline';

  @override
  String get privacyNotice_accept => 'Agree';

  @override
  String get privacyNotice_revoke => 'Withdraw consent';

  @override
  String get privacyNotice_revokeHint =>
      'The app will stop collecting diagnostic logs. You can still check in.';

  @override
  String get privacyNotice_settings =>
      'Ознакомьтесь с политикой конфиденциальности в этом приложении';

  @override
  String get privacyNotice_saveFailed =>
      'Couldn’t save your choice. Try again.';

  @override
  String get privacyNotice_linkFailed =>
      'Couldn’t load the policy. Try again or copy the link below.';

  @override
  String get appAbout_donateTile_titleText => 'Пожертвовать';

  @override
  String get appAbout_donateTile_subTitleText =>
      'Я индивидуальный разработчик. Если вам нравится это приложение, купите мне ☕.';

  @override
  String get appAbout_donateTile_ways =>
      '@paypal,@buyMeACoffee,@alipay,@wechatPay,@cryptoCurrencyAll';

  @override
  String get donateWay_paypal => 'Paypal';

  @override
  String get donateWay_buyMeACoffee => 'Купить мне кофе';

  @override
  String get donateWay_alipay => 'Alipay';

  @override
  String get donateWay_wechatPay => 'Wechat Pay';

  @override
  String get donateWay_cryptoCurrency => 'Криптовалюты';

  @override
  String get donateWay_cryptoCurrency_BTC => 'BTC';

  @override
  String get donateWay_cryptoCurrency_ETH => 'ETH';

  @override
  String get donateWay_cryptoCurrency_BNB => 'BNB';

  @override
  String get donateWay_cryptoCurrency_AVAX => 'AVAX';

  @override
  String get donateWay_cryptoCurrency_FTM => 'FTM';

  @override
  String get donateWay_firstQRGroup => 'Alipay & Wechat Pay';

  @override
  String appAbout_donateDialog_copiedCrypto_msg(String name) {
    return 'Скопирован адрес $name';
  }

  @override
  String get batchCheckin_appbar_title => 'Групповой чекин';

  @override
  String get batchCheckin_datePicker_prevButton_tooltip => 'Предыдущий день';

  @override
  String get batchCheckin_datePicker_nextButton_tooltip => 'Следующий день';

  @override
  String get batchCheckin_status_skip_text => 'Пропустить';

  @override
  String get batchCheckin_status_ok_text => 'Завершено';

  @override
  String get batchCheckin_status_double_text => 'x2 Hit!';

  @override
  String get batchCheckin_status_zero_text => 'Незавершенно';

  @override
  String batchCheckin_habits_groupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Habits',
      one: 'Habit',
    );
    return '$count $_temp0 selected';
  }

  @override
  String get batchCheckin_save_button_text => 'Сохранить';

  @override
  String get batchCheckin_reset_button_text => 'Сбросить';

  @override
  String batchCheckin_completed_snackbar_text(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'состояние $count привычек',
      one: 'состояние привычки',
    );
    return 'Изменено $_temp0';
  }

  @override
  String get batchCheckin_save_confirmDialog_title =>
      'Overwrite Existing Records';

  @override
  String get batchCheckin_save_confirmDialog_body =>
      'При сохранении отметки за выбранный день будут перезаписаны.';

  @override
  String get batchCheckin_save_confirmDialog_confirmButton_text => 'сохранить';

  @override
  String get batchCheckin_save_confirmDialog_cancelButton_text => 'отмена';

  @override
  String habitRecord_delete_buttonText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete check-ins',
      one: 'Delete check-in',
    );
    return '$_temp0';
  }

  @override
  String habitRecord_deleteConfirmDialog_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count check-ins?',
      one: 'Delete check-in?',
    );
    return '$_temp0';
  }

  @override
  String get batchCheckin_close_confirmDialog_title => 'Confirm Return';

  @override
  String get batchCheckin_close_confirmDialog_body =>
      'При выходе несохранённые изменения отметок будут потеряны.';

  @override
  String get batchCheckin_close_confirmDialog_confirmButton_text => 'выход';

  @override
  String get batchCheckin_close_confirmDialog_cancelButton_text => 'отмена';

  @override
  String get appReminder_dailyReminder_title =>
      '🏝 Вы сегодня придерживались своих привычек?';

  @override
  String get appReminder_dailyReminder_body =>
      'Нажмите чтобы войти в приложение и вписаться вовремя.';

  @override
  String get common_habitColorType_cc1 => 'Глубокий сиреневый';

  @override
  String get common_habitColorType_cc2 => 'Красный';

  @override
  String get common_habitColorType_cc3 => 'Фиолетовый';

  @override
  String get common_habitColorType_cc4 => 'Королевский синий';

  @override
  String get common_habitColorType_cc5 => 'Тёмно-голубой';

  @override
  String get common_habitColorType_cc6 => 'Зелёный';

  @override
  String get common_habitColorType_cc7 => 'Янтарный';

  @override
  String get common_habitColorType_cc8 => 'Оранжевый';

  @override
  String get common_habitColorType_cc9 => 'Зелёный лайм';

  @override
  String get common_habitColorType_cc10 => 'Тёмная орхидея';

  @override
  String get common_habitColorType_custom => 'Custom';

  @override
  String common_habitColorType_default(int index) {
    return 'Цвет $index';
  }

  @override
  String get common_appThemeColor_system => 'Системный';

  @override
  String get common_appThemeColor_primary => 'Основной';

  @override
  String get common_appThemeColor_dynamic => 'Динамический';

  @override
  String get common_customDateTimeFormatPicker_useSystemFormat_text =>
      'Использовать системный формат';

  @override
  String get common_customDateTimeFormatPicker_fmtTileText => 'Формат даты';

  @override
  String get common_customDateTimeFormatPicker_ymd_text => 'Год Месяц День';

  @override
  String get common_customDateTimeFormatPicker_mdy_text => 'Месяц День Год';

  @override
  String get common_customDateTimeFormatPicker_dmy_text => 'День Месяц Год';

  @override
  String get common_customDateTimeFormatPicker_SepTileText => 'Разделитель';

  @override
  String get common_customDateTimeFormatPicker_sepDash_text => 'Минус';

  @override
  String get common_customDateTimeFormatPicker_sepSlash_text => 'Слэш';

  @override
  String get common_customDateTimeFormatPicker_sepSpace_text => 'Пробел';

  @override
  String get common_customDateTimeFormatPicker_sepDot_text => 'Точка';

  @override
  String get common_customDateTimeFormatPicker_empty_text => 'Без разделителя';

  @override
  String common_customDateTimeFormatPicker_sep_formatter(
    String splitName,
    String splitChar,
  ) {
    return '$splitName: \"$splitChar\"';
  }

  @override
  String get common_customDateTimeFormatPicker_12Hour_text =>
      'Использовать 12ти часовой формат';

  @override
  String get common_customDateTimeFormatPicker_monthName_text =>
      'Использовать полное название';

  @override
  String get appDateFormat_leadingZero_text => 'Use leading zeros';

  @override
  String get appDateFormat_preview_text => 'Preview';

  @override
  String get common_customDateTimeFormatPicker_applyFreqChart_text =>
      'Применить для Диаграммы Частоты';

  @override
  String get common_customDateTimeFormatPicker_applyHeapmap_text =>
      'Применить для Календаря';

  @override
  String get common_customDateTimeFormatPicker_cancelButton_text => 'отмена';

  @override
  String get common_customDateTimeFormatPicker_confirmButton_text =>
      'подтвердить';

  @override
  String get common_errorPage_title => 'Упс, засбоило!';

  @override
  String get common_errorPage_copied => 'Скопирована информация о сбое';

  @override
  String get common_enable_text => 'Включено';

  @override
  String get common_dontShowAgain => 'Don\'t show again';

  @override
  String get calendarPicker_clip_today => 'Сегодня';

  @override
  String get calendarPicker_clip_tomorrow => 'Завтра';

  @override
  String calendarPicker_clip_after7Days(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.E(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Следующий $dateString';
  }

  @override
  String get exportConfirmDialog_title_exportAll =>
      'Экспортировать все привычки?';

  @override
  String exportConfirmDialog_title_exportMulti(int number) {
    String _temp0 = intl.Intl.pluralLogic(
      number,
      locale: localeName,
      other: '$number привычек',
      one: '1 привычку',
      zero: 'эту привычку',
    );
    return 'Экспортировать $_temp0?';
  }

  @override
  String get exportConfirmDialog_option_includeRecords => 'включая записи';

  @override
  String get exportConfirmDialog_option_includeGroups => 'include groups';

  @override
  String exportConfirmDialog_tile_includeRecords(int count) {
    return 'Include $count records';
  }

  @override
  String exportConfirmDialog_tile_includeGroups(int count) {
    return 'Include $count groups';
  }

  @override
  String get exportConfirmDialog_cancel_buttonText => 'отмена';

  @override
  String get exportConfirmDialog_confirm_buttonText => 'экспорт';

  @override
  String get debug_logLevelTile_title => 'Уровень журнала';

  @override
  String get debug_logLevelDialog_title => 'Изменить уровень записи журнала';

  @override
  String get debug_logLevel_debug => 'Отладка';

  @override
  String get debug_logLevel_info => 'Инфо';

  @override
  String get debug_logLevel_warn => 'Предупреждение';

  @override
  String get debug_logLevel_error => 'Ошибка';

  @override
  String get debug_logLevel_fatal => 'Критический';

  @override
  String get debug_collectLogTile_title => 'Сбор журналов';

  @override
  String get debug_collectLogTile_enable_subtitle =>
      'Нажмите, чтобы остановить сбор журнала.';

  @override
  String get debug_collectLogTile_disable_subtitle =>
      'Нажмите для начала сбора журнала.';

  @override
  String get debug_downladDebugLogs_subject => 'Скачать отладочные журналы';

  @override
  String get dbeug_clearDebugLogs_complete_snackbar => 'Журнал отладки очищен.';

  @override
  String get debug_downladDebugInfo_subject =>
      'Скачивается отладочная информация';

  @override
  String get debug_shareDebugZip_tooltip => 'Share debug bundle';

  @override
  String debug_downladDebugZip_subject(String fileName) {
    return 'Скачивается $fileName';
  }

  @override
  String get debug_missingDebugLogFile_snackbar =>
      'Журнал отладки не существует.';

  @override
  String get debug_debuggerLogCard_title => 'Отладочная информация';

  @override
  String get debug_debuggerLogCard_subtitle =>
      'Включая информацию о локальном отладочном журнале, необходимо открыть переключатель сбора журнала.';

  @override
  String get debug_debuggerLogCard_saveButton_text => 'Скачать';

  @override
  String get debug_debuggerLogCard_clearButton_text => 'Очистить';

  @override
  String get debug_debuggerInfoCard_title => 'Отладочная информация';

  @override
  String get debug_debuggerInfoCard_subtitle =>
      'Включает информацию об отладке приложения.';

  @override
  String get debug_debuggerInfoCard_openButton_text => 'Открыть';

  @override
  String get debug_debuggerInfoCard_saveButton_text => 'Сохранить';

  @override
  String get debug_debuggerInfo_notificationTitle =>
      'Сбор информации приложения...';

  @override
  String confirmDialog_confirm_text(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'save': 'Сохранить',
      'exit': 'Выйти',
      'delete': 'Убрать',
      'other': 'Подтвердить',
    });
    return '$_temp0';
  }

  @override
  String get confirmDialog_cancel_text => 'Отмена';

  @override
  String get snackbar_undoText => 'UNDO';

  @override
  String get snackbar_dismissText => 'DISMISS';

  @override
  String get contributors_tile_title => 'Авторы';

  @override
  String get userAction_tap => 'Нажатие';

  @override
  String get userAction_doubleTap => 'Двойное';

  @override
  String get userAction_longTap => 'Долгое';

  @override
  String get channelName_habitReminder => 'Напоминание о привычках';

  @override
  String get channelName_appReminder => 'Подсказка';

  @override
  String get channelName_appDebugger => 'Отладчик';

  @override
  String get channelName_appSyncing => 'Процесс синхронизации';

  @override
  String get channelDesc_appSyncing =>
      'Используется для отображения прогресса синхронизации и успешных результатов';

  @override
  String get channelName_appSyncFailed => 'Синхронизация не удалась';

  @override
  String get channelDesc_appSyncFailed =>
      'Используется для оповещения когда сихнронизация не удалась';

  @override
  String changelog_banner_title(String version) {
    return 'What\'s New in v$version';
  }

  @override
  String get changelog_banner_action => 'CLOSE';

  @override
  String get changelog_banner_view => 'VIEW';

  @override
  String get changelog_dialog_title => 'Changelog';

  @override
  String get changelog_view_full => 'View Full Changelog';

  @override
  String get habitGroup_uncategorized => 'No Group';

  @override
  String get habitDetail_groupTile_title => 'Group';

  @override
  String get habitEdit_groupTile_title => 'Group';

  @override
  String get habitEdit_groupPicker_hintText => 'Search or create group';

  @override
  String get habitEdit_groupPicker_noGroup => 'No Group';

  @override
  String habitEdit_groupPicker_createGroup(String name) {
    return 'Create \"$name\"';
  }

  @override
  String get habitEdit_groupPicker_loading => 'Loading groups…';

  @override
  String get groupManage_appbar_title => 'Manage Groups';

  @override
  String groupManage_selectionAppbar_title(int count) {
    return '$count selected';
  }

  @override
  String get groupManage_emptyState_text =>
      'No groups yet\nTap + to create your first group';

  @override
  String get groupManage_deleteDialog_title => 'Delete Group';

  @override
  String groupManage_deleteDialog_content(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Habits in these $count groups will become uncategorized.',
      one: 'Habits in this group will become uncategorized.',
    );
    return '$_temp0';
  }

  @override
  String get groupManage_deleteDialog_confirm => 'Удалить';

  @override
  String get groupManage_deleteDialog_cancel => 'Отмена';

  @override
  String get groupManage_deleted_snackbarText => 'Group deleted';

  @override
  String get groupManage_undo_snackbarAction => 'Undo';

  @override
  String get groupManage_editDialog_title => 'Edit Group';

  @override
  String get groupManage_createButton_tooltip => 'Create group';

  @override
  String get groupManage_createDialog_title => 'Create Group';

  @override
  String get groupManage_nameRequired => 'Name is required';

  @override
  String groupManage_nameTooLong(int max) {
    return 'Name must be ≤ $max characters';
  }

  @override
  String get groupManage_name_label => 'По Названию';

  @override
  String get groupManage_desc_label => 'Description';

  @override
  String groupManage_descTooLong(int max) {
    return 'Description should be ≤ $max characters';
  }

  @override
  String get groupManage_sortTile_text => 'Sort Groups';

  @override
  String get groupManage_sectionTitle_text => 'Groups';

  @override
  String get groupManage_createDateTile_title => 'Создано';

  @override
  String get groupManage_modifyDateTile_title => 'Изменено';

  @override
  String get groupManage_icon_label => 'Icon';

  @override
  String get groupManage_icon_none => 'null';

  @override
  String get groupManage_color_label => 'По Цвету';

  @override
  String get groupManage_color_none => 'null';

  @override
  String get groupManage_reorder_tooltip => 'Reorder groups';

  @override
  String get groupManage_menu_edit => 'Редактировать';

  @override
  String get groupManage_menu_delete => 'Удалить';

  @override
  String get groupManage_selectAll => 'Выбрать всё';

  @override
  String get groupHeader_menu_manage => 'Manage';

  @override
  String get groupHeader_menu_collapseAll => 'Collapse all';

  @override
  String get groupHeader_menu_expandAll => 'Expand all';

  @override
  String get appSetting_manageGroups_subtitleText =>
      'Create, edit, and delete habit groups';

  @override
  String get habitDisplay_groupType_manual => 'Свой порядок';

  @override
  String confirmDialog_confirmAndSkip_text(String action) {
    return '$action, and don\'t ask again';
  }

  @override
  String get habitDisplay_groupModifyConfirm_previewTitle => 'Preview';

  @override
  String get appSupport_title => 'Support Table Habit';

  @override
  String get appSupport_message =>
      'Your support helps improve Table Habit and reach more people.';

  @override
  String get appSupport_starOnGitHub => 'Star on GitHub';

  @override
  String get appSupport_rateOnGooglePlay => 'Rate on Google Play';

  @override
  String get appSupport_rateOnAppStore => 'Rate on the App Store';

  @override
  String get appSupport_openOnMicrosoftStore => 'Rate on Microsoft Store';

  @override
  String get appSupport_favoriteOnFlathub => 'Favorite on Flathub';

  @override
  String get appSupport_later => 'Remind me later';

  @override
  String get appSupport_never => 'Don\'t remind me again';

  @override
  String get appSupport_linkFailed =>
      'Unable to complete this action. Please try again.';

  @override
  String get appSupport_participateTitle => 'Contribute to Table Habit';

  @override
  String get appSupport_participateMessage =>
      'Explore the source code, contribute, or share issues and ideas.';

  @override
  String appSupport_page(int page, int count) {
    return 'Page $page of $count';
  }

  @override
  String get appSupport_saveFailed =>
      'The reminder could not be saved. Please try again.';

  @override
  String get appSetting_uiStyle_titleText => 'UI style';

  @override
  String get appSetting_uiStyle_automatic => 'Авто';

  @override
  String get appSetting_uiStyle_material => 'Material';

  @override
  String get appSetting_uiStyle_apple => 'Apple';

  @override
  String get appSetting_appleSidebarStyle_titleText =>
      'Apple Sidebar appearance';

  @override
  String get appSetting_appleSidebarStyle_inset => 'Inset';

  @override
  String get appSetting_appleSidebarStyle_edge => 'Edge';
}
