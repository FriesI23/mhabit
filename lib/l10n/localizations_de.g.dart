// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localizations.g.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class L10nDe extends L10n {
  L10nDe([String locale = 'de']) : super(locale);

  @override
  String get localeScriptName => 'Deutsch';

  @override
  String get appName => 'Table Habit';

  @override
  String get common_listSeparator => ', ';

  @override
  String get habitEdit_saveButton_text => 'Speichern';

  @override
  String get habitEdit_habitName_hintText => 'Gewohnheit ...';

  @override
  String get habitEdit_colorPicker_title => 'Farbe wählen';

  @override
  String get habitEdit_colorPicker_historySectionLabel => 'Recently used';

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
  String get habitEdit_habitTypeDialog_title => 'Gewohnheitstyp';

  @override
  String get habitEdit_habitType_positiveText => 'Positiv';

  @override
  String get habitEdit_habitType_negativeText => 'Negativ';

  @override
  String habitEdit_habitDailyGoal_hintText(num number) {
    return 'Tägliches Ziel, Standard $number';
  }

  @override
  String habitEdit_habitDailyGoal_negativeHintText(num number) {
    return 'Minimaler täglicher Schwellwert, Standard $number';
  }

  @override
  String habitEdit_habitDailyGoal_errorText01(num number) {
    return 'Tägliches Ziel muss größer als $number sein.';
  }

  @override
  String habitEdit_habitDailyGoal_errorText02(num number) {
    return 'Tägliches Ziel darf maximal $number oder kleiner sein.';
  }

  @override
  String habitEdit_habitDailyGoal_negativeErrorText01(num number) {
    return 'Tägliches Ziel muss mindestens $number oder größer sein.';
  }

  @override
  String habitEdit_habitDailyGoal_negativeErrorText02(num number) {
    return 'Tägliches Ziel darf maximal $number oder kleiner sein.';
  }

  @override
  String get habitEdit_habitDailyGoalUnit_hintText => 'Zieleinheit';

  @override
  String get habitEdit_habitDailyGoalExtra_hintText =>
      'Gefordertes maximales Ziel';

  @override
  String habitEdit_habitDailyGoalExtra_errorText(num dailyGoal) {
    return 'Ungültiger Wert, muss mindestens $dailyGoal oder größer sein.';
  }

  @override
  String get habitEdit_habitDailyGoalExtra_negativeHintText =>
      'Maximales tägliches Limit';

  @override
  String get habitEdit_frequencySelector_title => 'Häufigkeit auswählen';

  @override
  String get habitEdit_habitFreq_daily => 'Täglich';

  @override
  String get habitEdit_habitFreq_perweek_text => '%%time%% mal pro Woche';

  @override
  String get habitEdit_habitFreq_permonth_text => '%%time%% mal pro Monat';

  @override
  String get habitEdit_habitFreq_predayfreq_text =>
      '%%time%% mal in %%day%% Tagen';

  @override
  String get habitEdit_habitFreq_show_daily => 'Täglich';

  @override
  String habitEdit_habitFreq_show_perweek(int freq) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Mindestens ${freq}mal pro Woche',
      one: 'Pro Woche',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_habitFreq_show_permonth(int freq) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Mindestens ${freq}mal pro Monat',
      one: 'Pro Monat',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_habitFreq_show_perdayfreq(int freq, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Mindestens ${freq}mal pro $days Tage',
      one: 'Jede $days Tage',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_targetDays_title(int targetDays) {
    return '$targetDays Tage';
  }

  @override
  String get habitEdit_targetDays_dialogTitle => 'Zieltage auswählen';

  @override
  String get habitEdit_targetDays => 'Tage';

  @override
  String get habitEdit_scoringMode_keep => 'Keep';

  @override
  String get habitEdit_scoringMode_continue => 'Continue';

  @override
  String get habitEdit_reminder_hintText => 'Erinnerung';

  @override
  String get habitEdit_reminder_freq_weekHelpText => 'Jeden Tag der Woche';

  @override
  String habitEdit_reminder_freq_week_text(String days) {
    return '$days in jeder Woche';
  }

  @override
  String get habitEdit_reminder_freq_monthHelpText => 'Jeder Tag des Monats';

  @override
  String habitEdit_reminder_freq_month_text(String days) {
    return '$days jeden Monat';
  }

  @override
  String get habitEdit_reminderQuest_hintText =>
      'Frage, z. B. “Hast du heute schon trainiert?”';

  @override
  String get habitEdit_reminder_dialogTitle => 'Erinnerungstypen auswählen';

  @override
  String get habitEdit_reminder_dialogType_whenNeeded =>
      'Wann überprüft werden muss';

  @override
  String get habitEdit_reminder_dialogType_daily => 'Täglich';

  @override
  String get habitEdit_reminder_dialogType_week => 'Pro Woche';

  @override
  String get habitEdit_reminder_dialogType_month => 'Pro Monat';

  @override
  String get habitEdit_reminder_dialogConfirm => 'Hinzufügen';

  @override
  String get habitEdit_reminder_dialogCancel => 'Abbrechen';

  @override
  String get habitEdit_reminder_cancelDialogTitle => 'Bestätigen';

  @override
  String get habitEdit_reminder_cancelDialogSubtitle =>
      'Möchtest du diese Erinnerung wirklich entfernen?';

  @override
  String get habitEdit_reminder_cancelDialogConfirm => 'Entfernen';

  @override
  String get habitEdit_reminder_cancelDialogCancel => 'Behalten';

  @override
  String get habitEdit_reminder_weekdayText_monday => 'Mo';

  @override
  String get habitEdit_reminder_weekdayText_tuesday => 'Di';

  @override
  String get habitEdit_reminder_weekdayText_wednesday => 'Mi';

  @override
  String get habitEdit_reminder_weekdayText_thursday => 'Do';

  @override
  String get habitEdit_reminder_weekdayText_friday => 'Fr';

  @override
  String get habitEdit_reminder_weekdayText_saturday => 'Sa';

  @override
  String get habitEdit_reminder_weekdayText_sunday => 'So';

  @override
  String get habitEdit_desc_hintText => 'Memo, unterstützt Markdown';

  @override
  String get habitEdit_create_datetime_prefix => 'Erstellt: ';

  @override
  String get habitEdit_modify_datetime_prefix => 'Modifiziert: ';

  @override
  String get habitDisplay_fab_text => 'Neue Gewohnheit';

  @override
  String get habitDisplay_emptyImage_text_01 =>
      'Eine tausend-kilometer Reise beginnt mit einem einzigen Schritt';

  @override
  String get habitDisplay_notFoundImage_text_01 =>
      'Keine passenden Gewohnheiten gefunden';

  @override
  String habitDisplay_notFoundImage_text_02(String keyword) {
    return 'Keine passende Gewohnheit gefunden für \"$keyword\"';
  }

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_title =>
      'Ausgewählte Gewohnheiten archivieren?';

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_confirm => 'Archivieren';

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_cancel => 'Abbrechen';

  @override
  String habitDisplay_archiveHabitsSuccSnackbarText(int count) {
    return '$count Gewohnheiten archiviert';
  }

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_title =>
      'Ausgewählte Gewohnheiten entarchivieren?';

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_confirm => 'Bestätigen';

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_cancel => 'Abbrechen';

  @override
  String habitDisplay_unarchiveHabitsSuccSnackbarText(int count) {
    return '$count Gewohnheiten dearchiviert';
  }

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_title =>
      'Ausgewählte Gewohnheiten löschen?';

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_confirm => 'Löschen';

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_cancel => 'Abbrechen';

  @override
  String habitDisplay_deleteHabitsSuccSnackbarText(int count) {
    return '$count Gewohnheiten gelöscht';
  }

  @override
  String habitDisplay_deleteSingleHabitSuccSnackbarText(String name) {
    return 'Gewohnheit \"$name\" Löschen';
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
      'Alle Gewohnheiten exportiert';

  @override
  String get habitDisplay_editPopMenu_selectAll => 'Alle Auswählen';

  @override
  String get habitDisplay_selectButton_label => 'Auswählen';

  @override
  String get habitDisplay_doneButton_label => 'Fertig';

  @override
  String habitDisplay_selectedHabits_title(int count) {
    return 'Selected $count';
  }

  @override
  String get habitDisplay_editPopMenu_export => 'Exportieren';

  @override
  String get habitDisplay_editPopMenu_delete => 'Löschen';

  @override
  String get habitDisplay_editPopMenu_clone => 'Vorlage';

  @override
  String get habitDisplay_editButton_tooltip => 'Bearbeiten';

  @override
  String get habitDisplay_archiveButton_tooltip => 'Archivieren';

  @override
  String get habitDisplay_unarchiveButton_tooltip => 'Dearchivieren';

  @override
  String get habitDisplay_settingButton_tooltip => 'Einstellungen';

  @override
  String get habitDisplay_statsMenu_statSubgroupText => 'Aktuell';

  @override
  String get habitDisplay_statsMenu_completedTileText => 'Abgeschlossen';

  @override
  String get habitDisplay_statsMenu_inProgresTileText => 'In Bearbeitung';

  @override
  String get habitDisplay_statsMenu_archivedTileText => 'Archiviert';

  @override
  String get habitDisplay_statsMenu_popularitySubgroupText =>
      'Beste Gewohnheiten: Änderungen der letzten 30 Tage';

  @override
  String get habitDisplay_statisticsAction_label => 'Statistics';

  @override
  String get habitDisplay_displayFilterAction_label => 'Display Filter';

  @override
  String get habitDisplay_displayFilter_inProgress => 'In Bearbeitung';

  @override
  String get habitDisplay_displayFilter_archived => 'Archiviert';

  @override
  String get habitDisplay_displayFilter_completed => 'Abgeschlossen';

  @override
  String get common_appThemeMode_light => 'Hell';

  @override
  String get common_appThemeMode_dark => 'Dunkel';

  @override
  String get common_appThemeMode_followSystem => 'Automatisch';

  @override
  String get habitDisplay_mainMenu_showArchivedTileText =>
      'Archivierte anzeigen';

  @override
  String get habitDisplay_mainMenu_showCompletedTileText =>
      'Abgeschlossene anzeigen';

  @override
  String get habitDisplay_mainMenu_showActivedTileText => 'Aktive anzeigen';

  @override
  String get habitDisplay_mainMenu_settingTileText => 'Einstellungen';

  @override
  String get habitDisplay_groupType_name => 'Nach Name';

  @override
  String get habitDisplay_groupType_colorType => 'Nach Farbe';

  @override
  String get habitDisplay_groupType_createDate => 'By Creation Date';

  @override
  String get habitDisplay_groupType_habitCount => 'By Habit Count';

  @override
  String get habitDisplay_groupTypeDialog_title => 'Group Sort';

  @override
  String get habitDisplay_groupTypeDialog_confirm => 'Bestätigen';

  @override
  String get habitDisplay_groupTypeDialog_cancel => 'Abbrechen';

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
  String get habitDisplay_sort_reverseText => 'Umgekehrt';

  @override
  String get habitDisplay_sortDirection_asc => '(Asc)';

  @override
  String get habitDisplay_sortDirection_Desc => '(Desc)';

  @override
  String get habitDisplay_sortType_manual => 'Meine Reihenfolge';

  @override
  String get habitDisplay_sortType_name => 'Nach Name';

  @override
  String get habitDisplay_sortType_colorType => 'Nach Farbe';

  @override
  String get habitDisplay_sortType_progress => 'Nach Rate';

  @override
  String get habitDisplay_sortType_startT => 'Nach Start-Datum';

  @override
  String get habitDisplay_sortType_status => 'Nach Status';

  @override
  String get habitDisplay_sortTypeDialog_title => 'Sortieren';

  @override
  String get habitDisplay_sortTypeDialog_confirm => 'Bestätigen';

  @override
  String get habitDisplay_sortTypeDialog_cancel => 'Abbrechen';

  @override
  String get habitDisplay_debug_debugSubgroup_title => '🛠️Debug';

  @override
  String get habitDisplay_searchBar_hintText => 'Suche Gewohnheit';

  @override
  String get habitDisplay_searchFilter_ongoing => 'Ongoing';

  @override
  String get habitDisplay_searchFilter_ongoing_desc =>
      'Zeigt Gewohnheiten an, die derzeit aktiv und fortlaufend sind (nicht archiviert oder gelöscht).';

  @override
  String get habitDisplay_searchFilter_completed => 'Abgeschlossen';

  @override
  String get habitDisplay_searchFilter_habitType_groupTitle => 'Gewohnheitstyp';

  @override
  String get habitDisplay_searchFilter_tooltips => 'Zeige Filter';

  @override
  String get habitDisplay_searchFilter_clearFilter => 'Filter löschen';

  @override
  String get habitDisplay_tab_habits_label => 'Gewohnheiten';

  @override
  String get habitDisplay_tab_today_label => 'Heute';

  @override
  String get habitToday_appBar_title => 'Heute';

  @override
  String get habitToday_image_desc => 'Du hast es geschafft!';

  @override
  String habitToday_card_subtitle_text(int days) {
    return 'Kept it up for $days days';
  }

  @override
  String get habitToday_card_donePlusButton_label => 'Geschafft';

  @override
  String get habitToday_card_skipPlusButton_label => 'Überspringen';

  @override
  String get habitDetail_editButton_tooltip => 'Bearbeiten';

  @override
  String get habitDetail_recordCalendar_label => 'Check in';

  @override
  String get habitDetail_recordCalendar_tooltip => 'Open check-in calendar';

  @override
  String get habitDetail_editPopMenu_unarchive => 'Dearchivieren';

  @override
  String get habitDetail_editPopMenu_archive => 'Archivieren';

  @override
  String get habitDetail_editPopMenu_export => 'Exportieren';

  @override
  String get habitDetail_editPopMenu_delete => 'Löschen';

  @override
  String get habitDetail_editPopMenu_clone => 'Vorlage';

  @override
  String get habitDetail_confirmDialog_confirm => 'Bestätigen';

  @override
  String get habitDetail_confirmDialog_cancel => 'Abbrechen';

  @override
  String get habitDetail_archiveConfirmDialog_titleText =>
      'Gewohnheit archivieren?';

  @override
  String get habitDetail_unarchiveConfirmDialog_titleText =>
      'Gewohnheit entarchivieren?';

  @override
  String get habitDetail_deleteConfirmDialog_titleText => 'Gewohnheit löschen?';

  @override
  String get habitDetail_summary_title => 'Zusammenfassung';

  @override
  String habitDetail_summary_body(String score, int days) {
    return 'Deine aktuelle Note ist $score, und du hast vor $days Tage angefangen.';
  }

  @override
  String habitDetail_summary_preBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Beginnt in $days Tagen.',
      one: 'Beginnt morgen.',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_heatmap_leftHelpText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: '',
      two: 'UNTERSTANDARD',
      one: 'UNVOLLSTÄNDIG',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_heatmap_rightHelpText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: '',
      two: 'EINWANDFREI',
      one: 'ÜBERERFÜLLT',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_descDailyGoal_titleText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: 'Ziel',
      two: 'Schwellenwert',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_descDailyGoal_unitText(String unit) {
    return 'Einheit: $unit';
  }

  @override
  String get habitDetail_descDailyGoal_unitEmptyText => 'null';

  @override
  String habitDetail_descTargetDays_titleText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: 'Tage',
    );
    return '$_temp0';
  }

  @override
  String get habitDetail_descTargetDays_unitText => 'T';

  @override
  String get habitDetail_descRecordsNum_titleText => 'Aufzeichnungen';

  @override
  String get habitDetail_scoreChart_title => 'Punkte';

  @override
  String get habitDetail_scoreChartCombine_dailyText => 'Tag';

  @override
  String get habitDetail_scoreChartCombine_weeklyText => 'Woche';

  @override
  String get habitDetail_scoreChartCombine_monthlyText => 'Monat';

  @override
  String get habitDetail_scoreChartCombine_yearlyText => 'Jahr';

  @override
  String get habitDetail_freqChart_freqTitle => 'Häufigkeit';

  @override
  String get habitDetail_freqChart_historyTitle => 'Verlauf';

  @override
  String get habitDetail_freqChart_combinedTitle => 'Häufigkeit & Verlauf';

  @override
  String get habitDetail_freqChartCombine_weeklyText => 'Woche';

  @override
  String get habitDetail_freqChartCombine_monthlyText => 'Monat';

  @override
  String get habitDetail_freqChartCombine_yearlyText => 'Jahr';

  @override
  String get habitDetail_freqChartNaviBar_nowText => 'Jetzt';

  @override
  String get habitDetail_freqChart_expanded_hideTooltip =>
      'Verlaufsdiagramm verstecken';

  @override
  String get habitDetail_freqChart_expanded_showTooltip =>
      'Verlaufsdiagramm zeigen';

  @override
  String get habitDetail_descSubgroup_title => 'Memo';

  @override
  String get habitDetail_otherSubgroup_title => 'Andere';

  @override
  String get habitDetail_habitType_title => 'Typ';

  @override
  String get habitDetail_reminderTile_title => 'Erinnerung';

  @override
  String get habitDetail_freqTile_title => 'Wiederholen';

  @override
  String get habitDetail_startDateTile_title => 'Start-Datum';

  @override
  String get habitDetail_createDateTile_title => 'Erstellt';

  @override
  String get habitDetail_modifyDateTile_title => 'Modifiziert';

  @override
  String get habitDetail_editHeatmapCal_dateButtonText => 'Datum';

  @override
  String get habitDetail_editHeatmapCal_valueButtonText => 'Wert';

  @override
  String get habitDetail_editHeatmapCal_backToToday_tooltipText =>
      'Zurück nach heute';

  @override
  String get common_loadError_text => 'Failed to load';

  @override
  String get common_loadError_retryText => 'Noch einmal Versuchen';

  @override
  String get habitDetail_notFoundText => 'Laden der Gewohnheit fehlgeschlagen';

  @override
  String get habitDetail_notFoundRetryText => 'Noch einmal Versuchen';

  @override
  String get habitDetail_changeGoal_title => 'Ziel ändern';

  @override
  String habitDetail_changeGoal_currentChipText(String goal) {
    return 'Aktuell: $goal';
  }

  @override
  String habitDetail_changeGoal_doneChipText(String goal) {
    return 'Abgeschlossen: $goal';
  }

  @override
  String get habitDetail_changeGoal_undoneChipText => 'Nicht fertiggestellt';

  @override
  String habitDetail_changeGoal_extraChipText(String goal) {
    return '$goal';
  }

  @override
  String habitDetail_changeGoal_helpText(String goal) {
    return 'Tägliches Ziel, Standard: $goal';
  }

  @override
  String get habitDetail_changeGoal_cancelText => 'Abbrechen';

  @override
  String get habitDetail_changeGoal_saveText => 'Speichern';

  @override
  String get habitDetail_skipReason_title => 'Überspingungsgrund';

  @override
  String get habitDetail_skipReason_bodyHelpText => 'Schreibe hier etwas...';

  @override
  String get habitDetail_skipReason_cancelText => 'Abbrechen';

  @override
  String get habitDetail_skipReason_saveText => 'Speichern';

  @override
  String get appSetting_appbar_titleText => 'Einstellungen';

  @override
  String get appSetting_displaySubgroupText => 'Anzeige';

  @override
  String get appSetting_operationSubgroupText => 'Bedienen';

  @override
  String get appSetting_dragCalendarByPageTile_titleText =>
      'Kalender nach Seite ziehen';

  @override
  String get appSetting_dragCalendarByPageTile_subtitleText =>
      'Der Kalender des Gewohnheitsverlaufs auf der Startseite kann Seite für Seiten gezogen werden. Standardmäßig ist diese Funktion deaktiviert.';

  @override
  String get appSetting_changeRecordStatusOpTile_titleText => 'Status ändern';

  @override
  String get appSetting_changeRecordStatusOpTile_subtitleText =>
      'Einstellung zur Anpassung des Tipp-Verhaltens, um eine Gewohnheit für ein Datum als abgeschlossen zu markieren.';

  @override
  String get appSetting_openRecordStatusDialogOpTile_titleText =>
      'Detaillierte Aufzeichnung öffnen';

  @override
  String get appSetting_openRecordStatusDialogOpTile_subtitleText =>
      'Einstellung zur Anpassung des Tipp-Verhaltens, um das Pop-Up zur Modifikation eines Datenpunktes einer Gewohnheit zu öffnen.';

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
  String get appSetting_appThemeColorTile_titleText => 'Farbe Schema';

  @override
  String get appSetting_appThemeModeTile_titleText => 'Theme Mode';

  @override
  String get appSetting_appThemeColorChosenDiloag_titleText =>
      'Wähle Farbe Schema';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_android =>
      'Use wallpaper\'s main color (Android 12+)';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_linux =>
      'Benutze GTK+ theme\'s ausgewählte Hintergrund Farbe';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_macos =>
      'Benutze das System Farbeschema';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_windows =>
      'Use system accent or window/glass color';

  @override
  String get appSetting_firstDayOfWeek_titleText => 'Erster Tag der Woche';

  @override
  String get appSetting_firstDayOfWeekDialog_titleText =>
      'Ersten Tag der Woche auswählen';

  @override
  String get appSetting_firstDayOfWeekDialog_defaultText => ' (Standard)';

  @override
  String appSetting_changeLanguage_followSystem_text(String localeName) {
    return 'Follow System ($localeName)';
  }

  @override
  String get appSetting_changeLanguage_followSystem_noLocale_text =>
      'Follow System';

  @override
  String get appSetting_changeLanguageTile_titleText => 'Sprache';

  @override
  String get appSetting_changeLanguageDialog_titleText => 'Sprache auswählen';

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
    return 'Datumsformat ($formatTemplate)';
  }

  @override
  String get appSetting_dateDisplayFormat_titleTemplate_followSystemText =>
      'Systemeinstellungen folgen';

  @override
  String get appSetting_dateDisplayFormat_subTitleText =>
      'Das ausgewählte Datumsformat wird auf die Zeitstempel der Gewohnheitsseiten angewand.';

  @override
  String get appSetting_compactUISwitcher_titleText =>
      'Kompakte Benutzeroberfläche auf Gewohnheitsseiten';

  @override
  String get appSetting_compactUISwitcher_subtitleText =>
      'Es werden mehr Informationen angezeigt werden, allerdings sind einige Textelemente kleiner dargestellt.';

  @override
  String get appSetting_appleCollapsedSidebarSwitcher_titleText =>
      'Show horizontal Sidebar';

  @override
  String get appSetting_appleCollapsedSidebarSwitcher_subtitleText =>
      'Show navigation destinations in the top bar while the Sidebar is hidden.';

  @override
  String get appSetting_collapsed_calendar_bararea_titleText =>
      'Bereich der Gewohnheitslist';

  @override
  String get appSetting_collapsed_calendar_bararea_subtitleText =>
      'Zeige mehrere oder wenigere Gewohnheiten auf der Startseite.';

  @override
  String get appSetting_collapsed_calendar_bararea_defaultText => 'Standard';

  @override
  String get appSetting_reminderSubgroupText => 'Erinnerung';

  @override
  String get appSetting_dailyReminder_titleText => 'Tägliche Erinnerung';

  @override
  String get appSetting_backupAndRestoreSubgroupText =>
      'Sichern & Wiederherstellen';

  @override
  String get appSetting_export_titleText => 'Exportieren';

  @override
  String get appSetting_export_subtitleText =>
      'Gewohnheiten als JSON Datei exportieren. Diese kann zum wiederherstellen genutzt werden.';

  @override
  String get appSetting_import_titleText => 'Importieren';

  @override
  String get appSetting_import_subtitleText =>
      'Gewohnheits JSON Datei impotieren.';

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
    return 'Wirklich $count Gewohnheiten importieren?';
  }

  @override
  String get appSetting_importDialog_confirmSubtitle =>
      'Hinweis: Der Import löscht keine existierende Gewohnheiten.';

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
  String get appSetting_importDialog_confirm_confirmText => 'Bestätigen';

  @override
  String get appSetting_importDialog_confirm_cancelText => 'Abbrechen';

  @override
  String appSetting_importDialog_importingTitle(
    int completeCount,
    int totalCount,
  ) {
    return 'Importiert: $completeCount/$totalCount';
  }

  @override
  String appSetting_importDialog_completeTitle(int count) {
    return 'Import abgeschlossen: $count';
  }

  @override
  String appSetting_importDialog_completeTitleGroups(int count) {
    return 'Groups imported: $count';
  }

  @override
  String get appSetting_importDialog_complete_closeLabel => 'Schließen';

  @override
  String get appSetting_resetConfig_titleText => 'Einstellungen zurücksetzen';

  @override
  String get appSetting_resetConfig_subtitleText =>
      'Alle Einstellungen zurücksetzen.';

  @override
  String get appSetting_resetConfigDialog_titleText =>
      'Einstellungen zurücksetzen?';

  @override
  String get appSetting_resetConfigDialog_subtitleText =>
      'Alle Einstellungen werden zurückgesetzt. Die Anwendung muss neu gestartet werden, um die Änderungen anzuwenden.';

  @override
  String get appSetting_resetConfigDialog_cancelText => 'Abbrechen';

  @override
  String get appSetting_resetConfigDialog_confirmText => 'Bestätigen';

  @override
  String get appSetting_resetConfigSuccess_snackbarText =>
      'Zurücksetzen erfolgreich';

  @override
  String get appSetting_otherSubgroupText => 'Andere';

  @override
  String get appSetting_developMode_titleText => 'Entwicklermodus';

  @override
  String get appSetting_clearCache_titleText => 'Cache leeren';

  @override
  String get appSetting_clearCacheDialog_titleText => 'Cache leeren';

  @override
  String get appSetting_clearCacheDialog_subtitleText =>
      'Nachdem der Cache geleert wurde, werden einige Wert wieder auf ihren Standard gestellt sein.';

  @override
  String get appSetting_clearCacheDialog_cancelText => 'Abbrechen';

  @override
  String get appSetting_clearCacheDialog_confirmText => 'Bestätigen';

  @override
  String get appSetting_clearCache_snackBar_partSuccText =>
      'Partielles Leeren des Cache fehlgeschlagen';

  @override
  String get appSetting_clearCache_snackBar_succText =>
      'Cache erfolgreich geleert';

  @override
  String get appSetting_clearCache_snackBar_failText =>
      'Cache konnte nicht geleert werden';

  @override
  String get appSetting_debugger_titleText => 'Debug Info';

  @override
  String get appSetting_about_titleText => 'Über diese App';

  @override
  String get appSetting_experimentalFeatureTile_titleText =>
      'Experimentelle Funktionen';

  @override
  String get appSetting_synSubgroupText => 'Synchronisieren';

  @override
  String get appSetting_syncOption_titleText => 'Synchronisations Optionen';

  @override
  String get appSetting_notify_titleTile => 'Benachrichtigungen';

  @override
  String get appSetting_notify_subtitleTile =>
      'Manage notification preferences';

  @override
  String get appSetting_notify_subtitleTile_android =>
      'Tap to open system notification settings';

  @override
  String get appSync_nowTile_titleText => 'Sync Now';

  @override
  String get appSync_nowTile_titleText_syncing => 'Syncing';

  @override
  String appSync_nowTile_dateFormat(DateTime ymd, DateTime jms) {
    final intl.DateFormat ymdDateFormat = intl.DateFormat.yMd(localeName);
    final String ymdString = ymdDateFormat.format(ymd);
    final intl.DateFormat jmsDateFormat = intl.DateFormat.jms(localeName);
    final String jmsString = jmsDateFormat.format(jms);

    return '$ymdString $jmsString';
  }

  @override
  String get appSync_nowTile_text_noDate => 'Last Sync: N/A';

  @override
  String appSync_nowTile_text(String dateStr) {
    return 'Last Sync: $dateStr';
  }

  @override
  String get appSync_nowTile_errorText_noDate => 'Last Sync (Error): N/A';

  @override
  String appSync_nowTile_errorText(String dateStr) {
    return 'Last Sync (Error): $dateStr';
  }

  @override
  String get appSync_nowTile_syncingText => 'Syncing...';

  @override
  String appSync_nowTile_syncingText_withPrt(num prt) {
    final intl.NumberFormat prtNumberFormat =
        intl.NumberFormat.decimalPercentPattern(
          locale: localeName,
          decimalDigits: 2,
        );
    final String prtString = prtNumberFormat.format(prt);

    return 'Syncing: $prtString';
  }

  @override
  String get appSync_nowTile_cancellingText => 'Canceling...';

  @override
  String get appSync_nowTile_cancelText_noDate => 'Last Sync (Cancelled): N/A';

  @override
  String appSync_nowTile_cancelText(String dateStr) {
    return 'Last Sync (Cancelled): $dateStr';
  }

  @override
  String get appSync_failedTile_titleText => 'Check Failure Logs';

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
      'success': 'Completed',
      'cancelled': 'Canceled',
      'failed': 'Failed',
      'multi': 'Multiple statuses',
      'other': 'Unknown status',
    });
    return '$_temp0';
  }

  @override
  String appSync_webdav_resultStatus_withReason(String status, String reason) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'success': 'Completed due to $reason',
      'cancelled': 'Canceled due to $reason',
      'failed': 'Failed due to $reason',
      'multi': 'Multiple statuses due to $reason',
      'other': 'Unknown status',
    });
    return '$_temp0';
  }

  @override
  String appSync_webdav_resultReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'error': 'Error',
      'userAction': 'User action required',
      'missingHabitUuid': 'Missing habit UUID',
      'empty': 'Empty data',
      'other': 'Unknown reason',
    });
    return '$_temp0';
  }

  @override
  String get appSync_webdav_newServerConfirmDialog_titleText => 'New Location';

  @override
  String get appSync_webdav_newServerConfirmDialog_subtitleText =>
      'Syncing will create necessary directories and upload local habits to the server. Continue?';

  @override
  String get appSync_webdav_newServerConfirmDialog_confirmText => 'Sync Now!';

  @override
  String get appSync_webdav_oldServerConfirmDialog_titleText => 'Confirm Sync';

  @override
  String get appSync_webdav_oldServerConfirmDialog_subtitleText =>
      'Directory isn\'t empty. Syncing will merge server and local habits. Continue?';

  @override
  String get appSync_webdav_oldServerConfirmDialog_confirmText =>
      'Confirm Merge';

  @override
  String get appSync_exportAllLogsTile_titleText => 'Export Failed Sync Logs';

  @override
  String appSync_exportAllLogsTile_subtitleText(String isEmpty) {
    String _temp0 = intl.Intl.selectLogic(isEmpty, {
      'true': 'No logs found',
      'false': 'Tap to export',
      'other': 'loading...',
    });
    return '$_temp0';
  }

  @override
  String appSync_syncServerType_text(String name, String isCurrent) {
    String _temp0 = intl.Intl.selectLogic(isCurrent, {
      'true': 'Current: ',
      'other': '',
    });
    String _temp1 = intl.Intl.selectLogic(name, {
      'webdav': 'WebDAV',
      'fake': 'Fake (Only For Debugger)',
      'other': 'Unknown ($name)',
    });
    return '$_temp0$_temp1';
  }

  @override
  String appSync_networkType_text(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'mobile': 'Mobile',
      'wifi': 'Wifi',
      'other': 'Unknown',
    });
    return '$_temp0';
  }

  @override
  String appSync_syncInterval_text(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'manual': 'Manual',
      'minute5': '5 Minutes',
      'minute15': '15 Minutes',
      'minute30': '30 Minutes',
      'hour1': '1 Hour',
      'other': 'Unknown',
    });
    return '$_temp0';
  }

  @override
  String get appSync_syncIntervalTile_title => 'Fetch Interval';

  @override
  String get appSync_summaryTile_title => 'Sync Server';

  @override
  String get appSync_summaryTile_subtitle_text_notConfigured =>
      'Not Configured';

  @override
  String get appSync_exportAllLogsTile_exportSubjectText =>
      'All recent failed sync logs';

  @override
  String get appSync_serverEditor_saveDialog_titleText =>
      'Confirm Save Changes';

  @override
  String get appSync_serverEditor_saveDialog_subtitleText =>
      'Saving will overwrite previous server configuration.';

  @override
  String get appSync_serverEditor_exitDialog_titleText => 'Unsaved Changes';

  @override
  String get appSync_serverEditor_exitDialog_subtitleText =>
      'Exiting will discard all unsaved changes.';

  @override
  String get appSync_serverEditor_deleteDialog_titleText => 'Confirm Delete';

  @override
  String get appSync_serverEditor_deleteDialog_subtitleText =>
      'Deleting will remove current server config.';

  @override
  String get appSync_serverEditor_titleText_add => 'New Sync Server';

  @override
  String get appSync_serverEditor_titleText_modify => 'Modify Sync Server';

  @override
  String get appSync_serverEditor_advance_titleText => 'Advanced Configs';

  @override
  String get appSync_serverEditor_pathTile_titleText => 'Path';

  @override
  String get appSync_serverEditor_pathTile_hintText =>
      'Enter a valid WebDAV path here.';

  @override
  String get appSync_serverEditor_pathTile_errorText_emptyPath =>
      'Path shouldn\'t be empty!';

  @override
  String get appSync_serverEditor_usernameTile_titleText => 'Username';

  @override
  String get appSync_serverEditor_usernameTile_hintText =>
      'Enter username here, leave empty if not required.';

  @override
  String get appSync_serverEditor_passwordTile_titleText => 'Password';

  @override
  String get appSync_serverEditor_ignoreSSLTile_titleText =>
      'Ignore SSL Certificate';

  @override
  String get appSync_serverEditor_timeoutTile_titleText =>
      'Sync Timeout Seconds';

  @override
  String appSync_serverEditor_timeoutTile_hintText(int seconds, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds$unit',
      zero: 'Infinite',
    );
    return 'Default: $_temp0';
  }

  @override
  String get appSync_serverEditor_timeoutTile_unitText => 's';

  @override
  String get appSync_serverEditor_connTimeoutTile_titleText =>
      'Network Connection Timeout Seconds';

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
    return 'Default: $_temp0';
  }

  @override
  String get appSync_serverEditor_connTimeoutTile_unitText => 's';

  @override
  String get appSync_serverEditor_connRetryCountTile_titleText =>
      'Network Connection Retry Count';

  @override
  String appSync_serverEditor_connRetryCountTile_hintText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      zero: 'Retry disabled',
    );
    return 'Default: $_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_titleText => 'Network Sync Mode';

  @override
  String appSync_serverEditor_netTypeTile_typeTooltip(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'mobile': 'Sync on Cellular Network',
      'wifi': 'Sync on Wifi',
      'other': 'Unknown',
    });
    return '$_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_lowDataText => 'LowData';

  @override
  String get appSync_noti_readyToSync_body => 'Preparing to sync...';

  @override
  String appSync_noti_syncing_title(String synced, String type) {
    String _temp0 = intl.Intl.selectLogic(synced, {
      'synced': 'Synced ($type)',
      'failed': 'Sync Failed ($type)',
      'other': 'Syncing ($type)',
    });
    return '$_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_lowDataTooltip =>
      'Sync in Low Data Mode';

  @override
  String get experimentalFeatures_warnginBanner_title =>
      'One or more experimental features are enabled, Use with caution.';

  @override
  String get experimentalFeatures_habitSyncTile_titleText => 'Habit Cloud Sync';

  @override
  String get experimentalFeatures_habitSyncTile_subtitleText =>
      'Once enabled, the app\'s sync option will appear in settings';

  @override
  String experimentalFeatures_warnTile_titleText(String syncName) {
    return 'Experimental feature ($syncName) is disabled, but the function is still running.';
  }

  @override
  String experimentalFeatures_warnTile_forHabitSyncText(String menuName) {
    return 'To completely disable, long press to access \'$menuName\' and turn it off.';
  }

  @override
  String get experimentalFeatures_habitSearchTile_titleText => 'Habit Search';

  @override
  String get experimentalFeatures_habitSearchTile_subtitleText =>
      'Once enabled, a search bar will appear at the top of the Habits screen and allowing to search habits.';

  @override
  String get appAbout_appbarTile_titleText => 'Über diese App';

  @override
  String appAbout_versionTile_titleText(String appVersion) {
    return 'Version: $appVersion';
  }

  @override
  String get appAbout_versionTile_changeLogPath => 'CHANGELOG.md';

  @override
  String get appAbout_sourceCodeTile_titleText => 'Quellcode';

  @override
  String get appAbout_issueTrackerTile_titleText => 'Fehlerverfolgung';

  @override
  String get appAbout_contactEmailTile_titleText => 'Kontaktiere den Author';

  @override
  String get appAbout_contactEmailTile_emailBody =>
      'Hi, I\'m glad you reached out to me.\nIf you\'re reporting a bug, please indicate the app version and describe the steps to reproduce it.\n--------------------------------------';

  @override
  String get appAbout_licenseTile_titleText => 'Lizens';

  @override
  String get appAbout_licenseTile_subtitleText => 'Apache License, Version 2.0';

  @override
  String get appAbout_licenseThirdPartyTile_titleText =>
      'Drittanbierterlizensen';

  @override
  String get appAbout_licenseThirdPartyTile_subtitleText => 'Flutter';

  @override
  String get appAbout_privacyTile_titleText => 'Privacy';

  @override
  String get appAbout_privacyTile_subTitleText =>
      'Access the privacy policy in this app';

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
  String get privacyNotice_settings => 'Privacy policy and consent';

  @override
  String get privacyNotice_saveFailed =>
      'Couldn’t save your choice. Try again.';

  @override
  String get privacyNotice_linkFailed =>
      'Couldn’t load the policy. Try again or copy the link below.';

  @override
  String get appAbout_donateTile_titleText => 'Spenden';

  @override
  String get appAbout_donateTile_subTitleText =>
      'Ich entwickle diese App als Hobby. Bitte kaufe mir doch einen ☕.';

  @override
  String get appAbout_donateTile_ways =>
      '@paypal,@buyMeACoffee,@alipay,@wechatPay,@cryptoCurrencyAll';

  @override
  String get donateWay_paypal => 'Paypal';

  @override
  String get donateWay_buyMeACoffee => 'Buy me a coffee';

  @override
  String get donateWay_alipay => 'Alipay';

  @override
  String get donateWay_wechatPay => 'Wechat Pay';

  @override
  String get donateWay_cryptoCurrency => 'Crypto Currencies';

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
    return '${name}s Adresse kopiert';
  }

  @override
  String get batchCheckin_appbar_title => 'Stapel-Check-in';

  @override
  String get batchCheckin_datePicker_prevButton_tooltip => 'Vorheriger Tag';

  @override
  String get batchCheckin_datePicker_nextButton_tooltip => 'Nächster Tag';

  @override
  String get batchCheckin_status_skip_text => 'Überspringen';

  @override
  String get batchCheckin_status_ok_text => 'Abgeschlossen';

  @override
  String get batchCheckin_status_double_text => 'Doppelter Erfolg!';

  @override
  String get batchCheckin_status_zero_text => 'Unvollständig';

  @override
  String batchCheckin_habits_groupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gewohnheiten',
      one: 'Gewohnheit',
    );
    return '$_temp0 ausgewählt';
  }

  @override
  String get batchCheckin_save_button_text => 'Speichern';

  @override
  String get batchCheckin_reset_button_text => 'Zurücksetzen';

  @override
  String batchCheckin_completed_snackbar_text(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'status of $count habits',
      one: 'habit\'s status',
    );
    return 'Modified $_temp0';
  }

  @override
  String get batchCheckin_save_confirmDialog_title =>
      'Bestehende Einträge überschreiben';

  @override
  String get batchCheckin_save_confirmDialog_body =>
      'Bestehende Einträge werden überschrieben. Nach dem Speichern gehen frühere Einträge verloren.';

  @override
  String get batchCheckin_save_confirmDialog_confirmButton_text => 'Speichern';

  @override
  String get batchCheckin_save_confirmDialog_cancelButton_text => 'Abbrechen';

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
  String get batchCheckin_close_confirmDialog_title => 'Rückkehr bestätigen';

  @override
  String get batchCheckin_close_confirmDialog_body =>
      'Änderungen am Eincheckstatus werden erst nach dem Speichern angewendet.';

  @override
  String get batchCheckin_close_confirmDialog_confirmButton_text => 'Beenden';

  @override
  String get batchCheckin_close_confirmDialog_cancelButton_text => 'Abbrechen';

  @override
  String get appReminder_dailyReminder_title =>
      '🏝 Bist du heute bei deinen Gewohnheiten geblieben?';

  @override
  String get appReminder_dailyReminder_body =>
      'Tippe, um die App zu öffnen und deine Gewohnheiten zu erfassen.';

  @override
  String get common_habitColorType_cc1 => 'Flieder';

  @override
  String get common_habitColorType_cc2 => 'Rot';

  @override
  String get common_habitColorType_cc3 => 'Violett';

  @override
  String get common_habitColorType_cc4 => 'Königsblau';

  @override
  String get common_habitColorType_cc5 => 'Dunkles Türkis';

  @override
  String get common_habitColorType_cc6 => 'Grün';

  @override
  String get common_habitColorType_cc7 => 'Bernstein';

  @override
  String get common_habitColorType_cc8 => 'Orange';

  @override
  String get common_habitColorType_cc9 => 'Limette';

  @override
  String get common_habitColorType_cc10 => 'Dunkle Orchidee';

  @override
  String get common_habitColorType_custom => 'Custom';

  @override
  String common_habitColorType_default(int index) {
    return 'Farbe $index';
  }

  @override
  String get common_appThemeColor_system => 'System';

  @override
  String get common_appThemeColor_primary => 'Primary';

  @override
  String get common_appThemeColor_dynamic => 'Dynamic';

  @override
  String get common_customDateTimeFormatPicker_useSystemFormat_text =>
      'Systemeinstellungen nutzen';

  @override
  String get common_customDateTimeFormatPicker_fmtTileText => 'Datumsformat';

  @override
  String get common_customDateTimeFormatPicker_ymd_text => 'Jahr Monat Tag';

  @override
  String get common_customDateTimeFormatPicker_mdy_text => 'Monat Tag Jahr';

  @override
  String get common_customDateTimeFormatPicker_dmy_text => 'Tag Monat Jahr';

  @override
  String get common_customDateTimeFormatPicker_SepTileText => 'Trennzeichen';

  @override
  String get common_customDateTimeFormatPicker_sepDash_text => 'Strich';

  @override
  String get common_customDateTimeFormatPicker_sepSlash_text => 'Schrägstrich';

  @override
  String get common_customDateTimeFormatPicker_sepSpace_text => 'Leerzeichen';

  @override
  String get common_customDateTimeFormatPicker_sepDot_text => 'Punkt';

  @override
  String get common_customDateTimeFormatPicker_empty_text =>
      'kein Trennzeichen';

  @override
  String common_customDateTimeFormatPicker_sep_formatter(
    String splitName,
    String splitChar,
  ) {
    return '$splitName: \"$splitChar\"';
  }

  @override
  String get common_customDateTimeFormatPicker_12Hour_text =>
      'Nutze 12-Stunden Format';

  @override
  String get common_customDateTimeFormatPicker_monthName_text =>
      'Nutze vollen Namen';

  @override
  String get appDateFormat_leadingZero_text => 'Use leading zeros';

  @override
  String get appDateFormat_preview_text => 'Preview';

  @override
  String get common_customDateTimeFormatPicker_applyFreqChart_text =>
      'Auf Häufigkeitsdiagramm anwenden';

  @override
  String get common_customDateTimeFormatPicker_applyHeapmap_text =>
      'Auf Kalender anwenden';

  @override
  String get common_customDateTimeFormatPicker_cancelButton_text => 'Abbrechen';

  @override
  String get common_customDateTimeFormatPicker_confirmButton_text =>
      'Bestätigen';

  @override
  String get common_errorPage_title => 'Oops, Crashed!';

  @override
  String get common_errorPage_copied => 'Copied crash information';

  @override
  String get common_enable_text => 'Enabled';

  @override
  String get common_dontShowAgain => 'Don\'t show again';

  @override
  String get calendarPicker_clip_today => 'Heute';

  @override
  String get calendarPicker_clip_tomorrow => 'Morgen';

  @override
  String calendarPicker_clip_after7Days(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.E(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Nächstes $dateString';
  }

  @override
  String get exportConfirmDialog_title_exportAll =>
      'Alle Gewohnheiten exportieren?';

  @override
  String exportConfirmDialog_title_exportMulti(int number) {
    String _temp0 = intl.Intl.pluralLogic(
      number,
      locale: localeName,
      other: '$number Gewohnheiten',
      one: 'eine Gewohnheit',
      zero: 'aktuelle Gewohnheit',
    );
    return 'Exportiere $_temp0?';
  }

  @override
  String get exportConfirmDialog_option_includeRecords =>
      'Verlauf einschließen?';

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
  String get exportConfirmDialog_cancel_buttonText => 'Abbrechen';

  @override
  String get exportConfirmDialog_confirm_buttonText => 'Exportieren';

  @override
  String get debug_logLevelTile_title => 'Logging Level';

  @override
  String get debug_logLevelDialog_title => 'Change Logging Level';

  @override
  String get debug_logLevel_debug => 'Debug';

  @override
  String get debug_logLevel_info => 'Info';

  @override
  String get debug_logLevel_warn => 'Warning';

  @override
  String get debug_logLevel_error => 'Error';

  @override
  String get debug_logLevel_fatal => 'Fatal';

  @override
  String get debug_collectLogTile_title => 'Collecting Logs';

  @override
  String get debug_collectLogTile_enable_subtitle =>
      'Tap to stop logging collection.';

  @override
  String get debug_collectLogTile_disable_subtitle =>
      'Tap to start logging collection.';

  @override
  String get debug_downladDebugLogs_subject => 'Downloading debugging logs';

  @override
  String get dbeug_clearDebugLogs_complete_snackbar =>
      'Debugging logs Cleared.';

  @override
  String get debug_downladDebugInfo_subject =>
      'Downloading debugging information';

  @override
  String get debug_shareDebugZip_tooltip => 'Share debug bundle';

  @override
  String debug_downladDebugZip_subject(String fileName) {
    return 'Downloading $fileName';
  }

  @override
  String get debug_missingDebugLogFile_snackbar => 'Debug log doesn\'t exist.';

  @override
  String get debug_debuggerLogCard_title => 'Logging Information';

  @override
  String get debug_debuggerLogCard_subtitle =>
      'Includes local debugging log information, need to turn on the log collection switcher.';

  @override
  String get debug_debuggerLogCard_saveButton_text => 'Download';

  @override
  String get debug_debuggerLogCard_clearButton_text => 'Clear';

  @override
  String get debug_debuggerInfoCard_title => 'Debugging Information';

  @override
  String get debug_debuggerInfoCard_subtitle =>
      'Includes app\'s debugging information.';

  @override
  String get debug_debuggerInfoCard_openButton_text => 'Open';

  @override
  String get debug_debuggerInfoCard_saveButton_text => 'Save';

  @override
  String get debug_debuggerInfo_notificationTitle =>
      'Collecting App\'s Info...';

  @override
  String confirmDialog_confirm_text(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'save': 'Save',
      'exit': 'Exit',
      'delete': 'Delete',
      'other': 'Confirm',
    });
    return '$_temp0';
  }

  @override
  String get confirmDialog_cancel_text => 'Abbrechen';

  @override
  String get snackbar_undoText => 'Rückgängig';

  @override
  String get snackbar_dismissText => 'Ablehnen';

  @override
  String get contributors_tile_title => 'Mitwirkende';

  @override
  String get userAction_tap => 'Tippen';

  @override
  String get userAction_doubleTap => 'Doppel';

  @override
  String get userAction_longTap => 'Lang';

  @override
  String get channelName_habitReminder => 'Habit Reminder';

  @override
  String get channelName_appReminder => 'Prompt';

  @override
  String get channelName_appDebugger => 'Debugger';

  @override
  String get channelName_appSyncing => 'Sync Process';

  @override
  String get channelDesc_appSyncing =>
      'Used to show sync progress and non-failure results';

  @override
  String get channelName_appSyncFailed => 'Sync Failed';

  @override
  String get channelDesc_appSyncFailed => 'Used to alert when sync fails';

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
  String get groupManage_deleteDialog_confirm => 'Löschen';

  @override
  String get groupManage_deleteDialog_cancel => 'Abbrechen';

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
  String get groupManage_name_label => 'Nach Name';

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
  String get groupManage_createDateTile_title => 'Erstellt';

  @override
  String get groupManage_modifyDateTile_title => 'Modifiziert';

  @override
  String get groupManage_icon_label => 'Icon';

  @override
  String get groupManage_icon_none => 'null';

  @override
  String get groupManage_color_label => 'Nach Farbe';

  @override
  String get groupManage_color_none => 'null';

  @override
  String get groupManage_reorder_tooltip => 'Reorder groups';

  @override
  String get groupManage_menu_edit => 'Bearbeiten';

  @override
  String get groupManage_menu_delete => 'Löschen';

  @override
  String get groupManage_selectAll => 'Alle Auswählen';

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
  String get habitDisplay_groupType_manual => 'Meine Reihenfolge';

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
  String get appSetting_uiStyle_automatic => 'Automatisch';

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
