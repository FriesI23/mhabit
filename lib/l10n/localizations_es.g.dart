// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localizations.g.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class L10nEs extends L10n {
  L10nEs([String locale = 'es']) : super(locale);

  @override
  String get localeScriptName => 'Español';

  @override
  String get appName => 'Table Habit';

  @override
  String get common_listSeparator => ', ';

  @override
  String get habitEdit_saveButton_text => 'Guardar';

  @override
  String get habitEdit_habitName_hintText => 'Nombre del hábito';

  @override
  String get habitEdit_colorPicker_title => 'Escoge un color';

  @override
  String get habitEdit_colorPicker_historySectionLabel => 'Usado recientemente';

  @override
  String habitEdit_colorPicker_customSectionLabel(String tinted) {
    String _temp0 = intl.Intl.selectLogic(tinted, {
      'true': 'Personalizado (tintado)',
      'false': 'Personalizado',
      'other': 'Personalizado',
    });
    return '$_temp0';
  }

  @override
  String get habitEdit_colorPicker_cancel => 'Cancelar';

  @override
  String get habitEdit_colorPicker_tintToggleLabel => 'Teñir según el tema';

  @override
  String get habitEdit_colorPicker_tintedLabel => 'Con tinte';

  @override
  String get habitEdit_colorPicker_untintedLabel => 'Sin tinte';

  @override
  String get habitEdit_colorPicker_tintToggleOnHint =>
      'El tinte puede hacer que el color final difiera del que seleccionaste.';

  @override
  String get habitEdit_colorPicker_tintToggleOffHint =>
      'Algunos colores pueden dificultar la lectura del texto en los temas claro u oscuro';

  @override
  String get habitEdit_habitTypeDialog_title => 'Tipo de hábito';

  @override
  String get habitEdit_habitType_positiveText => 'Positivo';

  @override
  String get habitEdit_habitType_negativeText => 'Negativo';

  @override
  String habitEdit_habitDailyGoal_hintText(num number) {
    return 'Meta diaria (por defecto: $number)';
  }

  @override
  String habitEdit_habitDailyGoal_negativeHintText(num number) {
    return 'Mínimo diario (por defecto: $number)';
  }

  @override
  String habitEdit_habitDailyGoal_errorText01(num number) {
    return 'La meta diaria debe ser > $number';
  }

  @override
  String habitEdit_habitDailyGoal_errorText02(num number) {
    return 'La meta diaria debe ser ≤ $number';
  }

  @override
  String habitEdit_habitDailyGoal_negativeErrorText01(num number) {
    return 'La meta diaria debe ser ≥ $number';
  }

  @override
  String habitEdit_habitDailyGoal_negativeErrorText02(num number) {
    return 'La meta diaria debe ser ≤ $number';
  }

  @override
  String get habitEdit_habitDailyGoalUnit_hintText => 'Unidad de meta diaria';

  @override
  String get habitEdit_habitDailyGoalExtra_hintText =>
      'Meta diaria máxima deseada';

  @override
  String habitEdit_habitDailyGoalExtra_errorText(num dailyGoal) {
    return 'Valor no válido, debe permanecer vacío o ser mayor o igual que $dailyGoal';
  }

  @override
  String get habitEdit_habitDailyGoalExtra_negativeHintText =>
      'Límite máximo diario';

  @override
  String get habitEdit_frequencySelector_title => 'Seleccionar frecuencia';

  @override
  String get habitEdit_habitFreq_daily => 'Diariamente';

  @override
  String get habitEdit_habitFreq_perweek_text => '%%time%% veces por semana';

  @override
  String get habitEdit_habitFreq_permonth_text => '%%time%% veces al mes';

  @override
  String get habitEdit_habitFreq_predayfreq_text =>
      '%%time%% veces en %%day%% días';

  @override
  String get habitEdit_habitFreq_show_daily => 'Diariamente';

  @override
  String habitEdit_habitFreq_show_perweek(int freq) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Al menos $freq veces por semana',
      one: 'Por semana',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_habitFreq_show_permonth(int freq) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Al menos $freq veces al mes',
      one: 'Al mes',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_habitFreq_show_perdayfreq(int freq, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      freq,
      locale: localeName,
      other: 'Al menos $freq veces cada $days días',
      one: 'Cada $days días',
    );
    return '$_temp0';
  }

  @override
  String habitEdit_targetDays_title(int targetDays) {
    return '$targetDays días';
  }

  @override
  String get habitEdit_targetDays_dialogTitle => 'Seleccionar días';

  @override
  String get habitEdit_targetDays => 'días';

  @override
  String get habitEdit_scoringMode_keep => 'Keep';

  @override
  String get habitEdit_scoringMode_continue => 'Continue';

  @override
  String get habitEdit_reminder_hintText => 'Recordatorio';

  @override
  String get habitEdit_reminder_freq_weekHelpText =>
      'Cualquier día de la semana';

  @override
  String habitEdit_reminder_freq_week_text(String days) {
    return '$days cada semana';
  }

  @override
  String get habitEdit_reminder_freq_monthHelpText => 'Cualquier día del mes';

  @override
  String habitEdit_reminder_freq_month_text(String days) {
    return '$days cada mes';
  }

  @override
  String get habitEdit_reminderQuest_hintText =>
      'Pregunta, p. ej., ¿Has hecho ejercicio hoy?';

  @override
  String get habitEdit_reminder_dialogTitle => 'Escoge el tipo de recordatorio';

  @override
  String get habitEdit_reminder_dialogType_whenNeeded =>
      'Cuándo hay que registrar';

  @override
  String get habitEdit_reminder_dialogType_daily => 'Diariamente';

  @override
  String get habitEdit_reminder_dialogType_week => 'Semanalmente';

  @override
  String get habitEdit_reminder_dialogType_month => 'Mensualmente';

  @override
  String get habitEdit_reminder_dialogConfirm => 'confirmar';

  @override
  String get habitEdit_reminder_dialogCancel => 'cancelar';

  @override
  String get habitEdit_reminder_cancelDialogTitle => 'Confirmar';

  @override
  String get habitEdit_reminder_cancelDialogSubtitle =>
      '¿Quitar este recordatorio?';

  @override
  String get habitEdit_reminder_cancelDialogConfirm => 'confirmar';

  @override
  String get habitEdit_reminder_cancelDialogCancel => 'cancelar';

  @override
  String get habitEdit_reminder_weekdayText_monday => 'Lun';

  @override
  String get habitEdit_reminder_weekdayText_tuesday => 'Mar';

  @override
  String get habitEdit_reminder_weekdayText_wednesday => 'Mié';

  @override
  String get habitEdit_reminder_weekdayText_thursday => 'Jue';

  @override
  String get habitEdit_reminder_weekdayText_friday => 'Vie';

  @override
  String get habitEdit_reminder_weekdayText_saturday => 'Sáb';

  @override
  String get habitEdit_reminder_weekdayText_sunday => 'Dom';

  @override
  String get habitEdit_desc_hintText => 'Nota (admite Markdown)';

  @override
  String get habitEdit_create_datetime_prefix => 'Creado: ';

  @override
  String get habitEdit_modify_datetime_prefix => 'Modificado: ';

  @override
  String get habitDisplay_fab_text => 'Nuevo hábito';

  @override
  String get habitDisplay_emptyImage_text_01 =>
      'Un viaje de mil millas comienza con un solo paso';

  @override
  String get habitDisplay_notFoundImage_text_01 =>
      'No se encontraron hábitos que coincidan';

  @override
  String habitDisplay_notFoundImage_text_02(String keyword) {
    return 'No se encontraron hábitos que coincidan con \"$keyword\"';
  }

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_title =>
      '¿Quieres archivar los hábitos seleccionados?';

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_confirm => 'confirmar';

  @override
  String get habitDisplay_archiveHabitsConfirmDialog_cancel => 'cancelar';

  @override
  String habitDisplay_archiveHabitsSuccSnackbarText(int count) {
    return '$count hábitos archivados';
  }

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_title =>
      '¿Quieres desarchivar los hábitos seleccionados?';

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_confirm => 'confirmar';

  @override
  String get habitDisplay_unarchiveHabitsConfirmDialog_cancel => 'cancelar';

  @override
  String habitDisplay_unarchiveHabitsSuccSnackbarText(int count) {
    return '$count hábitos desarchivados';
  }

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_title =>
      '¿Quieres borrar los hábitos seleccionados?';

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_confirm => 'confirmar';

  @override
  String get habitDisplay_deleteHabitsConfirmDialog_cancel => 'cancelar';

  @override
  String habitDisplay_deleteHabitsSuccSnackbarText(int count) {
    return '$count hábitos borrados';
  }

  @override
  String habitDisplay_deleteSingleHabitSuccSnackbarText(String name) {
    return 'Hábito eliminado: \"$name\"';
  }

  @override
  String habitDisplay_exportHabitsSuccSnackbarText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hábitos exportados.',
      one: 'Hábito exportado.',
    );
    return '$_temp0';
  }

  @override
  String get habitDisplay_exportAllHabitsSuccSnackbarText =>
      'Todos los hábitos exportados';

  @override
  String get habitDisplay_editPopMenu_selectAll => 'Seleccionar todo';

  @override
  String get habitDisplay_selectButton_label => 'Seleccionar';

  @override
  String get habitDisplay_doneButton_label => 'OK';

  @override
  String habitDisplay_selectedHabits_title(int count) {
    return 'Seleccionados: $count';
  }

  @override
  String get habitDisplay_editPopMenu_export => 'Exportar';

  @override
  String get habitDisplay_editPopMenu_delete => 'Borrar';

  @override
  String get habitDisplay_editPopMenu_clone => 'Plantilla';

  @override
  String get habitDisplay_editButton_tooltip => 'Editar';

  @override
  String get habitDisplay_archiveButton_tooltip => 'Archivar';

  @override
  String get habitDisplay_unarchiveButton_tooltip => 'Desarchivar';

  @override
  String get habitDisplay_settingButton_tooltip => 'Ajustes';

  @override
  String get habitDisplay_statsMenu_statSubgroupText => 'Actual';

  @override
  String get habitDisplay_statsMenu_completedTileText => 'Completados';

  @override
  String get habitDisplay_statsMenu_inProgresTileText => 'En curso';

  @override
  String get habitDisplay_statsMenu_archivedTileText => 'Archivados';

  @override
  String get habitDisplay_statsMenu_popularitySubgroupText =>
      'Hábitos principales: cambios en los últimos 30 días';

  @override
  String get habitDisplay_statisticsAction_label => 'Estadísticas';

  @override
  String get habitDisplay_displayFilterAction_label =>
      'Filtro de visualización';

  @override
  String get habitDisplay_displayFilter_inProgress => 'En curso';

  @override
  String get habitDisplay_displayFilter_archived => 'Archivados';

  @override
  String get habitDisplay_displayFilter_completed => 'Completados';

  @override
  String get common_appThemeMode_light => 'Claro';

  @override
  String get common_appThemeMode_dark => 'Oscuro';

  @override
  String get common_appThemeMode_followSystem => 'Automático';

  @override
  String get habitDisplay_mainMenu_showArchivedTileText => 'Mostrar archivados';

  @override
  String get habitDisplay_mainMenu_showCompletedTileText =>
      'Mostrar completados';

  @override
  String get habitDisplay_mainMenu_showActivedTileText => 'Mostrar en curso';

  @override
  String get habitDisplay_mainMenu_settingTileText => 'Ajustes';

  @override
  String get habitDisplay_groupType_name => 'Por nombre';

  @override
  String get habitDisplay_groupType_colorType => 'Por color';

  @override
  String get habitDisplay_groupType_createDate => 'Por fecha de creación';

  @override
  String get habitDisplay_groupType_habitCount => 'Por número de hábitos';

  @override
  String get habitDisplay_groupTypeDialog_title => 'Ordenar grupos';

  @override
  String get habitDisplay_groupTypeDialog_confirm => 'confirmar';

  @override
  String get habitDisplay_groupTypeDialog_cancel => 'cancelar';

  @override
  String get habitDisplay_groupTypeDialog_none => 'Sin agrupar';

  @override
  String get habitDisplay_editPopMenu_groupModify => 'Modificar grupo';

  @override
  String get habitDisplay_groupModifyDialog_title => 'Modificar grupo';

  @override
  String get habitDisplay_groupModifyDialog_removeGroup => 'Quitar del grupo';

  @override
  String get habitDisplay_groupModifyDialog_emptyGroups =>
      'No hay grupos disponibles';

  @override
  String get habitDisplay_groupModifyDialog_alreadyInGroup =>
      'Los hábitos seleccionados ya están en este grupo';

  @override
  String get habitDisplay_groupModifyDialog_createGroup => 'Crear grupo';

  @override
  String get habitDisplay_groupModifyDialog_saveAndApply => 'Guardar y aplicar';

  @override
  String get habitDisplay_groupModifyConfirm_titleNew => 'Mover al grupo';

  @override
  String get habitDisplay_groupModifyConfirm_titleMixed =>
      'Confirmar cambio de grupo';

  @override
  String habitDisplay_groupModifyConfirm_bodyNewGroup(String groupName) {
    return 'Los hábitos de $groupName se moverán a este grupo';
  }

  @override
  String get habitDisplay_groupModifyConfirm_bodyRemoveGroup =>
      'Se quitará el grupo de los hábitos';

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
          ' y $remainingGroupCount grupos más ($totalGroupCount grupos en total)',
      one: ' y 1 grupo más ($totalGroupCount grupos en total)',
      zero: '',
    );
    String _temp1 = intl.Intl.pluralLogic(
      remainingGroupCount,
      locale: localeName,
      other:
          ' y $remainingGroupCount grupos más ($totalGroupCount grupos en total)',
      one: ' y 1 grupo más ($totalGroupCount grupos en total)',
      zero: '',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hábitos cambiarán de \"$fromGroup\"$_temp0 a \"$toGroup\"',
      one: '$count hábito cambiará de \"$fromGroup\"$_temp1 a \"$toGroup\"',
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
      other: '$count hábitos sin categoría se agregarán a \"$toGroup\"',
      one: '$count hábito sin categoría se agregará a \"$toGroup\"',
    );
    return '$_temp0';
  }

  @override
  String habitDisplay_groupModifyConfirm_bodyRemoveStat(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hábitos tendrán su grupo eliminado',
      one: '$count hábito tendrá su grupo eliminado',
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
      other: '$count hábitos movidos a \"$groupName\"',
      one: 'Hábito movido a \"$groupName\"',
    );
    return '$_temp0';
  }

  @override
  String habitDisplay_groupModify_snackbarTextRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Grupos eliminados de $count hábitos',
      one: 'Grupo eliminado de hábito',
    );
    return '$_temp0';
  }

  @override
  String get habitDisplay_groupModify_undoFailed =>
      'El grupo ha sido modificado en otro lugar, no se puede deshacer';

  @override
  String get habitDisplay_sort_reverseText => 'Invertir';

  @override
  String get habitDisplay_sortDirection_asc => '(Asc.)';

  @override
  String get habitDisplay_sortDirection_Desc => '(Desc.)';

  @override
  String get habitDisplay_sortType_manual => 'Orden propio';

  @override
  String get habitDisplay_sortType_name => 'Por nombre';

  @override
  String get habitDisplay_sortType_colorType => 'Por color';

  @override
  String get habitDisplay_sortType_progress => 'Por tasa de éxito';

  @override
  String get habitDisplay_sortType_startT => 'Por fecha de inicio';

  @override
  String get habitDisplay_sortType_status => 'Por estado';

  @override
  String get habitDisplay_sortTypeDialog_title => 'Ordenar';

  @override
  String get habitDisplay_sortTypeDialog_confirm => 'confirmar';

  @override
  String get habitDisplay_sortTypeDialog_cancel => 'cancelar';

  @override
  String get habitDisplay_debug_debugSubgroup_title => '🛠️Depuración';

  @override
  String get habitDisplay_searchBar_hintText => 'Buscar hábitos';

  @override
  String get habitDisplay_searchFilter_ongoing => 'En curso';

  @override
  String get habitDisplay_searchFilter_ongoing_desc =>
      'Muestra hábitos que están activos actualmente y en curso (no archivados ni borrados).';

  @override
  String get habitDisplay_searchFilter_completed => 'Completados';

  @override
  String get habitDisplay_searchFilter_habitType_groupTitle => 'Tipo de hábito';

  @override
  String get habitDisplay_searchFilter_tooltips => 'Mostrar filtros';

  @override
  String get habitDisplay_searchFilter_clearFilter => 'Limpiar filtros';

  @override
  String get habitDisplay_tab_habits_label => 'Hábitos';

  @override
  String get habitDisplay_tab_today_label => 'Hoy';

  @override
  String get habitToday_appBar_title => 'Hoy';

  @override
  String get habitToday_image_desc => '¡LO HAS CONSEGUIDO!';

  @override
  String habitToday_card_subtitle_text(int days) {
    return 'Lo has mantenido durante $days días';
  }

  @override
  String get habitToday_card_donePlusButton_label => 'Hecho+';

  @override
  String get habitToday_card_skipPlusButton_label => 'Saltar+';

  @override
  String get habitDetail_editButton_tooltip => 'Editar';

  @override
  String get habitDetail_recordCalendar_label => 'Registrar';

  @override
  String get habitDetail_recordCalendar_tooltip =>
      'Abrir calendario de registros';

  @override
  String get habitDetail_editPopMenu_unarchive => 'Desarchivar';

  @override
  String get habitDetail_editPopMenu_archive => 'Archivar';

  @override
  String get habitDetail_editPopMenu_export => 'Exportar';

  @override
  String get habitDetail_editPopMenu_delete => 'Borrar';

  @override
  String get habitDetail_editPopMenu_clone => 'Plantilla';

  @override
  String get habitDetail_confirmDialog_confirm => 'confirmar';

  @override
  String get habitDetail_confirmDialog_cancel => 'cancelar';

  @override
  String get habitDetail_archiveConfirmDialog_titleText =>
      '¿Quieres archivar este hábito?';

  @override
  String get habitDetail_unarchiveConfirmDialog_titleText =>
      '¿Quieres desarchivar este hábito?';

  @override
  String get habitDetail_deleteConfirmDialog_titleText =>
      '¿Quieres borrar este hábito?';

  @override
  String get habitDetail_summary_title => 'Resumen';

  @override
  String habitDetail_summary_body(String score, int days) {
    return 'La puntuación actual es $score, y han pasado $days días desde el inicio.';
  }

  @override
  String habitDetail_summary_preBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Empieza en $days días.',
      one: 'Empieza mañana.',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_heatmap_leftHelpText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: '',
      two: 'DEBAJO DEL OBJETIVO',
      one: 'NO COMPLETADO',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_heatmap_rightHelpText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: '',
      two: 'PERFECTO',
      one: 'SUPERADO',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_descDailyGoal_titleText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: 'Meta',
      two: 'Umbral',
    );
    return '$_temp0';
  }

  @override
  String habitDetail_descDailyGoal_unitText(String unit) {
    return 'Unidad: $unit';
  }

  @override
  String get habitDetail_descDailyGoal_unitEmptyText => 'null';

  @override
  String habitDetail_descTargetDays_titleText(int habitType) {
    String _temp0 = intl.Intl.pluralLogic(
      habitType,
      locale: localeName,
      other: 'Días',
    );
    return '$_temp0';
  }

  @override
  String get habitDetail_descTargetDays_unitText => 'd';

  @override
  String get habitDetail_descRecordsNum_titleText => 'Registros';

  @override
  String get habitDetail_scoreChart_title => 'Puntuación';

  @override
  String get habitDetail_scoreChartCombine_dailyText => 'Día';

  @override
  String get habitDetail_scoreChartCombine_weeklyText => 'Semana';

  @override
  String get habitDetail_scoreChartCombine_monthlyText => 'Mes';

  @override
  String get habitDetail_scoreChartCombine_yearlyText => 'Año';

  @override
  String get habitDetail_freqChart_freqTitle => 'Frecuencia';

  @override
  String get habitDetail_freqChart_historyTitle => 'Historial';

  @override
  String get habitDetail_freqChart_combinedTitle => 'Frecuencia e historial';

  @override
  String get habitDetail_freqChartCombine_weeklyText => 'Semana';

  @override
  String get habitDetail_freqChartCombine_monthlyText => 'Mes';

  @override
  String get habitDetail_freqChartCombine_yearlyText => 'Año';

  @override
  String get habitDetail_freqChartNaviBar_nowText => 'Ahora';

  @override
  String get habitDetail_freqChart_expanded_hideTooltip =>
      'Esconder gráfico de historial';

  @override
  String get habitDetail_freqChart_expanded_showTooltip =>
      'Mostrar gráfico de historial';

  @override
  String get habitDetail_descSubgroup_title => 'Nota';

  @override
  String get habitDetail_otherSubgroup_title => 'Otros';

  @override
  String get habitDetail_habitType_title => 'Tipo';

  @override
  String get habitDetail_reminderTile_title => 'Recordatorio';

  @override
  String get habitDetail_freqTile_title => 'Repetición';

  @override
  String get habitDetail_startDateTile_title => 'Fecha de inicio';

  @override
  String get habitDetail_createDateTile_title => 'Creado';

  @override
  String get habitDetail_modifyDateTile_title => 'Modificado';

  @override
  String get habitDetail_editHeatmapCal_dateButtonText => 'fecha';

  @override
  String get habitDetail_editHeatmapCal_valueButtonText => 'valor';

  @override
  String get habitDetail_editHeatmapCal_backToToday_tooltipText =>
      'Volver a hoy';

  @override
  String get common_loadError_text => 'No se pudo cargar';

  @override
  String get common_loadError_retryText => 'Volver a intentar';

  @override
  String get habitDetail_notFoundText => 'Error al cargar el hábito';

  @override
  String get habitDetail_notFoundRetryText => 'Volver a intentar';

  @override
  String get habitDetail_changeGoal_title => 'Cambiar meta';

  @override
  String habitDetail_changeGoal_currentChipText(String goal) {
    return 'actual: $goal';
  }

  @override
  String habitDetail_changeGoal_doneChipText(String goal) {
    return 'realizado: $goal';
  }

  @override
  String get habitDetail_changeGoal_undoneChipText => 'no realizado';

  @override
  String habitDetail_changeGoal_extraChipText(String goal) {
    return '$goal';
  }

  @override
  String habitDetail_changeGoal_helpText(String goal) {
    return 'Meta diaria, predeterminado: $goal';
  }

  @override
  String get habitDetail_changeGoal_cancelText => 'cancelar';

  @override
  String get habitDetail_changeGoal_saveText => 'guardar';

  @override
  String get habitDetail_skipReason_title => 'Motivo para omitir';

  @override
  String get habitDetail_skipReason_bodyHelpText => 'Escribe algo aquí...';

  @override
  String get habitDetail_skipReason_cancelText => 'cancelar';

  @override
  String get habitDetail_skipReason_saveText => 'guardar';

  @override
  String get appSetting_appbar_titleText => 'Ajustes';

  @override
  String get appSetting_displaySubgroupText => 'Visualización';

  @override
  String get appSetting_operationSubgroupText => 'Operación';

  @override
  String get appSetting_dragCalendarByPageTile_titleText =>
      'Arrastrar calendario por página';

  @override
  String get appSetting_dragCalendarByPageTile_subtitleText =>
      'Si está activado, el calendario de la barra superior de la página de inicio se arrastrará página a página. De forma predeterminada, está desactivado.';

  @override
  String get appSetting_changeRecordStatusOpTile_titleText =>
      'Cambiar estado del registro';

  @override
  String get appSetting_changeRecordStatusOpTile_subtitleText =>
      'Modificar el comportamiento del clic para cambiar el estado de los registros diarios en la página principal.';

  @override
  String get appSetting_openRecordStatusDialogOpTile_titleText =>
      'Abrir registro detallado';

  @override
  String get appSetting_openRecordStatusDialogOpTile_subtitleText =>
      'Modificar el comportamiento del clic para abrir la ventana emergente detallada de los registros diarios en la página principal.';

  @override
  String get appSetting_expandTimerDelayTile_titleText =>
      'Retraso en la expansión del grupo';

  @override
  String get appSetting_expandTimerDelayTile_subtitleText =>
      'Establecer cuánto tiempo pasará el cursor sobre el encabezado de un grupo contraído antes de que se expanda automáticamente al arrastrar y soltar.';

  @override
  String get appSetting_expandTimerDelay_default => 'Predeterminado';

  @override
  String get appSetting_expandTimerDelay_fast => 'Rápido';

  @override
  String get appSetting_expandTimerDelay_slow => 'Lento';

  @override
  String get appSetting_appThemeColorTile_titleText => 'Color del tema';

  @override
  String get appSetting_appThemeModeTile_titleText => 'Modo del tema';

  @override
  String get appSetting_appThemeColorChosenDiloag_titleText =>
      'Elegir el color del tema';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_android =>
      'Usar el color principal del fondo de pantalla (Android 12+)';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_linux =>
      'Usar el color de fondo seleccionado en el tema GTK+';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_macos =>
      'Usar el color del tema del sistema';

  @override
  String get appSetting_appThemeColorChosenDialog_subTitleText_windows =>
      'Usar un acento del sistema o color de ventana/vidrio';

  @override
  String get appSetting_firstDayOfWeek_titleText => 'Primer día de la semana';

  @override
  String get appSetting_firstDayOfWeekDialog_titleText =>
      'Mostrar el primer día de la semana';

  @override
  String get appSetting_firstDayOfWeekDialog_defaultText => ' (Por defecto)';

  @override
  String appSetting_changeLanguage_followSystem_text(String localeName) {
    return 'Según el sistema ($localeName)';
  }

  @override
  String get appSetting_changeLanguage_followSystem_noLocale_text =>
      'Según el sistema';

  @override
  String get appSetting_changeLanguageTile_titleText => 'Idioma';

  @override
  String get appSetting_changeLanguageDialog_titleText =>
      'Seleccionar el idioma';

  @override
  String appSetting_changeLanguageDialog_currentLanguage_text(
    String localeName,
  ) {
    return 'Idioma actual: $localeName';
  }

  @override
  String get appSetting_languageSubgroupText => 'Idioma';

  @override
  String get appSetting_openSystemLanguageTile_titleText =>
      'Ajustes del idioma del sistema';

  @override
  String get appSetting_openSystemLanguageTile_dialogTitle =>
      'Abrir ajustes de idioma del sistema';

  @override
  String get appSetting_openSystemLanguageTile_macosDialogContent =>
      'Debido a las limitaciones de macOS, el idioma de la aplicación no se puede cambiar directamente. Para cambiar de idioma, sigue estos pasos:\n\n1. Abre **Configuración del sistema > General > Idioma y región**\n2. Añade esta aplicación a la lista **Aplicaciones** y elige un idioma';

  @override
  String appSetting_dateDisplayFormat_titleText(String formatTemplate) {
    return 'Formato de visualización de la fecha ($formatTemplate)';
  }

  @override
  String get appSetting_dateDisplayFormat_titleTemplate_followSystemText =>
      'seguir la configuración del sistema';

  @override
  String get appSetting_dateDisplayFormat_subTitleText =>
      'El formato de fecha configurado se aplicará a la visualización de la fecha en la página de detalles del hábito.';

  @override
  String get appSetting_compactUISwitcher_titleText =>
      'Habilitar la interfaz de usuario compacta en la página de hábitos';

  @override
  String get appSetting_compactUISwitcher_subtitleText =>
      'Permitir que la tabla de control de hábitos muestre más contenido, pero algunos elementos de la interfaz y texto pueden aparecer más pequeños.';

  @override
  String get appSetting_appleCollapsedSidebarSwitcher_titleText =>
      'Mostrar barra lateral horizontal';

  @override
  String get appSetting_appleCollapsedSidebarSwitcher_subtitleText =>
      'Mostrar las opciones de navegación en la barra superior cuando la barra lateral esté oculta.';

  @override
  String get appSetting_collapsed_calendar_bararea_titleText =>
      'Tamaño del área de registro';

  @override
  String get appSetting_collapsed_calendar_bararea_subtitleText =>
      'Ajusta el porcentaje para tener más o menos espacio en el área de registro de hábitos.';

  @override
  String get appSetting_collapsed_calendar_bararea_defaultText => 'Por defecto';

  @override
  String get appSetting_reminderSubgroupText =>
      'Recordatorios y notificaciones';

  @override
  String get appSetting_dailyReminder_titleText => 'Recordatorio diario';

  @override
  String get appSetting_backupAndRestoreSubgroupText =>
      'Copia de seguridad y restauración';

  @override
  String get appSetting_export_titleText => 'Exportar';

  @override
  String get appSetting_export_subtitleText =>
      'Exporta los hábitos a un archivo JSON que podrás importar más tarde.';

  @override
  String get appSetting_import_titleText => 'Importar';

  @override
  String get appSetting_import_subtitleText =>
      'Importar hábitos desde el archivo json.';

  @override
  String get appSetting_thirdPartyImport_titleText =>
      'Importar desde aplicaciones de terceros';

  @override
  String get appSetting_thirdPartyImport_subtitleText =>
      'Importar hábitos de otras aplicaciones de seguimiento de hábitos.';

  @override
  String get appSetting_thirdPartyImport_provider_loopName =>
      'Loop Habit Tracker';

  @override
  String get appSetting_thirdPartyImport_provider_versionHint =>
      'Compatible con CSV (probado hasta <ver/>)';

  @override
  String appSetting_importDialog_confirmTitle(int count) {
    return '¿Confirmar la importación de $count hábitos?';
  }

  @override
  String get appSetting_importDialog_confirmSubtitle =>
      'Nota: La importación no elimina los hábitos existentes.';

  @override
  String get appSetting_importDialog_option_includeHabits => 'Incluir hábitos';

  @override
  String get appSetting_importDialog_option_includeGroups => 'Incluir grupos';

  @override
  String appSetting_importDialog_tile_includeHabits(int count) {
    return 'Incluir $count hábitos';
  }

  @override
  String appSetting_importDialog_tile_includeGroups(int count) {
    return 'Incluir $count grupos';
  }

  @override
  String appSetting_importConfirmDialog_sourceLabel(String provider) {
    return 'Fuente: $provider';
  }

  @override
  String get appSetting_thirdPartyImport_error_fileReadError =>
      'No se pudo leer el archivo seleccionado.';

  @override
  String get appSetting_thirdPartyImport_error_noHabitsFound =>
      'No se encontraron hábitos en el archivo importado.';

  @override
  String get appSetting_thirdPartyImport_error_parseError =>
      'Error al procesar el archivo importado';

  @override
  String get appSetting_thirdPartyImport_error_unknown =>
      'Se produjo un error inesperado durante la importación.';

  @override
  String get appSetting_importDialog_confirm_confirmText => 'confirmar';

  @override
  String get appSetting_importDialog_confirm_cancelText => 'cancelar';

  @override
  String appSetting_importDialog_importingTitle(
    int completeCount,
    int totalCount,
  ) {
    return 'Importados $completeCount/$totalCount';
  }

  @override
  String appSetting_importDialog_completeTitle(int count) {
    return 'Se importaron $count hábitos';
  }

  @override
  String appSetting_importDialog_completeTitleGroups(int count) {
    return 'Se importaron $count grupos';
  }

  @override
  String get appSetting_importDialog_complete_closeLabel => 'cerrar';

  @override
  String get appSetting_resetConfig_titleText => 'Restablecer los ajustes';

  @override
  String get appSetting_resetConfig_subtitleText =>
      'Restablecer todos los ajustes a los valores predeterminados.';

  @override
  String get appSetting_resetConfigDialog_titleText =>
      '¿Restablecer los ajustes?';

  @override
  String get appSetting_resetConfigDialog_subtitleText =>
      'Restablecer todos los ajustes; debes reiniciar la aplicación para aplicarlos.';

  @override
  String get appSetting_resetConfigDialog_cancelText => 'cancelar';

  @override
  String get appSetting_resetConfigDialog_confirmText => 'confirmar';

  @override
  String get appSetting_resetConfigSuccess_snackbarText =>
      'Ajustes restablecidos';

  @override
  String get appSetting_otherSubgroupText => 'Otros';

  @override
  String get appSetting_developMode_titleText => 'Modo desarrollador';

  @override
  String get appSetting_clearCache_titleText => 'Limpiar la caché';

  @override
  String get appSetting_clearCacheDialog_titleText => 'Limpiar la caché';

  @override
  String get appSetting_clearCacheDialog_subtitleText =>
      'Después de borrar la caché, algunos valores personalizados se restaurarán a los valores predeterminados.';

  @override
  String get appSetting_clearCacheDialog_cancelText => 'cancelar';

  @override
  String get appSetting_clearCacheDialog_confirmText => 'confirmar';

  @override
  String get appSetting_clearCache_snackBar_partSuccText =>
      'No se pudo borrar toda la caché';

  @override
  String get appSetting_clearCache_snackBar_succText =>
      'Caché borrada con éxito';

  @override
  String get appSetting_clearCache_snackBar_failText =>
      'No se pudo borrar la caché';

  @override
  String get appSetting_debugger_titleText => 'Información de depuración';

  @override
  String get appSetting_about_titleText => 'Acerca de';

  @override
  String get appSetting_experimentalFeatureTile_titleText =>
      'Características experimentales';

  @override
  String get appSetting_synSubgroupText => 'Sincronizar';

  @override
  String get appSetting_syncOption_titleText => 'Opciones de sincronización';

  @override
  String get appSetting_notify_titleTile => 'Notificaciones';

  @override
  String get appSetting_notify_subtitleTile => 'Preferencias de notificaciones';

  @override
  String get appSetting_notify_subtitleTile_android =>
      'Pulsa para abrir los ajustes de notificaciones';

  @override
  String get appSync_nowTile_titleText => 'Sincronizar ahora';

  @override
  String get appSync_nowTile_titleText_syncing => 'Sincronizando';

  @override
  String appSync_nowTile_dateFormat(DateTime ymd, DateTime jms) {
    final intl.DateFormat ymdDateFormat = intl.DateFormat.yMd(localeName);
    final String ymdString = ymdDateFormat.format(ymd);
    final intl.DateFormat jmsDateFormat = intl.DateFormat.jms(localeName);
    final String jmsString = jmsDateFormat.format(jms);

    return '$ymdString $jmsString';
  }

  @override
  String get appSync_nowTile_text_noDate => 'Última sincronización: N/A';

  @override
  String appSync_nowTile_text(String dateStr) {
    return 'Última sincronización: $dateStr';
  }

  @override
  String get appSync_nowTile_errorText_noDate =>
      'Última sincronización (Error): N/A';

  @override
  String appSync_nowTile_errorText(String dateStr) {
    return 'Última sincronización (Error): $dateStr';
  }

  @override
  String get appSync_nowTile_syncingText => 'Sincronizando...';

  @override
  String appSync_nowTile_syncingText_withPrt(num prt) {
    final intl.NumberFormat prtNumberFormat =
        intl.NumberFormat.decimalPercentPattern(
          locale: localeName,
          decimalDigits: 2,
        );
    final String prtString = prtNumberFormat.format(prt);

    return 'Sincronizando: $prtString';
  }

  @override
  String get appSync_nowTile_cancellingText => 'Cancelando...';

  @override
  String get appSync_nowTile_cancelText_noDate =>
      'Última sincronización (Cancelada): N/A';

  @override
  String appSync_nowTile_cancelText(String dateStr) {
    return 'Última sincronización (Cancelada): $dateStr';
  }

  @override
  String get appSync_failedTile_titleText =>
      'Comprobar los registros de fallos';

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
      'success': 'Completado',
      'cancelled': 'Cancelado',
      'failed': 'Fallido',
      'multi': 'Múltiples estados',
      'other': 'Estado desconocido',
    });
    return '$_temp0';
  }

  @override
  String appSync_webdav_resultStatus_withReason(String status, String reason) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'success': 'Completado debido a $reason',
      'cancelled': 'Cancelado debido a $reason',
      'failed': 'Fallido debido a $reason',
      'multi': 'Múltiples estados debido a $reason',
      'other': 'Estado desconocido',
    });
    return '$_temp0';
  }

  @override
  String appSync_webdav_resultReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'error': 'Error',
      'userAction': 'Acción del usuario requerida',
      'missingHabitUuid': 'Falta el UUID del hábito',
      'empty': 'Datos vacíos',
      'other': 'Razón desconocida',
    });
    return '$_temp0';
  }

  @override
  String get appSync_webdav_newServerConfirmDialog_titleText =>
      'Ubicación nueva';

  @override
  String get appSync_webdav_newServerConfirmDialog_subtitleText =>
      'La sincronización creará los directorios necesarios y subirá los hábitos locales al servidor. ¿Continuar?';

  @override
  String get appSync_webdav_newServerConfirmDialog_confirmText =>
      '¡Sincronizar ahora!';

  @override
  String get appSync_webdav_oldServerConfirmDialog_titleText =>
      'Confirmar sincronización';

  @override
  String get appSync_webdav_oldServerConfirmDialog_subtitleText =>
      'El directorio no está vacío. La sincronización combinará los hábitos del servidor y los locales. ¿Continuar?';

  @override
  String get appSync_webdav_oldServerConfirmDialog_confirmText =>
      'Confirmar combinación';

  @override
  String get appSync_exportAllLogsTile_titleText =>
      'Exportar registros de sincronización fallida';

  @override
  String appSync_exportAllLogsTile_subtitleText(String isEmpty) {
    String _temp0 = intl.Intl.selectLogic(isEmpty, {
      'true': 'No se encontró ningún registro',
      'false': 'Toca para exportar',
      'other': 'cargando...',
    });
    return '$_temp0';
  }

  @override
  String appSync_syncServerType_text(String name, String isCurrent) {
    String _temp0 = intl.Intl.selectLogic(isCurrent, {
      'true': 'Actual: ',
      'other': '',
    });
    String _temp1 = intl.Intl.selectLogic(name, {
      'webdav': 'WebDAV',
      'fake': 'Falso (Solo para depuración)',
      'other': 'Desconocido ($name)',
    });
    return '$_temp0$_temp1';
  }

  @override
  String appSync_networkType_text(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'mobile': 'Móvil',
      'wifi': 'Wifi',
      'other': 'Desconocido',
    });
    return '$_temp0';
  }

  @override
  String appSync_syncInterval_text(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'manual': 'Manual',
      'minute5': '5 minutos',
      'minute15': '15 minutos',
      'minute30': '30 minutos',
      'hour1': '1 hora',
      'other': 'Desconocido',
    });
    return '$_temp0';
  }

  @override
  String get appSync_syncIntervalTile_title => 'Intervalo de sincronización';

  @override
  String get appSync_summaryTile_title => 'Servidor de sincronización';

  @override
  String get appSync_summaryTile_subtitle_text_notConfigured =>
      'No configurado';

  @override
  String get appSync_exportAllLogsTile_exportSubjectText =>
      'Todos los registros de sincronización fallida recientes';

  @override
  String get appSync_serverEditor_saveDialog_titleText => 'Confirmar cambios';

  @override
  String get appSync_serverEditor_saveDialog_subtitleText =>
      'Guardar sobrescribirá la configuración anterior del servidor.';

  @override
  String get appSync_serverEditor_exitDialog_titleText =>
      'Cambios no guardados';

  @override
  String get appSync_serverEditor_exitDialog_subtitleText =>
      'Salir descartará todos los cambios no guardados';

  @override
  String get appSync_serverEditor_deleteDialog_titleText =>
      'Confirmar eliminación';

  @override
  String get appSync_serverEditor_deleteDialog_subtitleText =>
      'Eliminar quitará la configuración actual del servidor.';

  @override
  String get appSync_serverEditor_titleText_add =>
      'Nuevo servidor de sincronización';

  @override
  String get appSync_serverEditor_titleText_modify =>
      'Modificar servidor de sincronización';

  @override
  String get appSync_serverEditor_advance_titleText => 'Configuración avanzada';

  @override
  String get appSync_serverEditor_pathTile_titleText => 'Ruta';

  @override
  String get appSync_serverEditor_pathTile_hintText =>
      'Introduce una ruta WebDAV válida.';

  @override
  String get appSync_serverEditor_pathTile_errorText_emptyPath =>
      '¡La ruta no puede estar vacía!';

  @override
  String get appSync_serverEditor_usernameTile_titleText => 'Usuario';

  @override
  String get appSync_serverEditor_usernameTile_hintText =>
      'Introduce aquí el nombre de usuario; déjalo vacío si no es necesario.';

  @override
  String get appSync_serverEditor_passwordTile_titleText => 'Contraseña';

  @override
  String get appSync_serverEditor_ignoreSSLTile_titleText =>
      'Ignorar certificado SSL';

  @override
  String get appSync_serverEditor_timeoutTile_titleText =>
      'Tiempo de espera de sincronización (segundos)';

  @override
  String appSync_serverEditor_timeoutTile_hintText(int seconds, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds$unit',
      zero: 'Infinito',
    );
    return 'Predeterminado: $_temp0';
  }

  @override
  String get appSync_serverEditor_timeoutTile_unitText => 's';

  @override
  String get appSync_serverEditor_connTimeoutTile_titleText =>
      'Tiempo de espera de conexión de red (segundos)';

  @override
  String appSync_serverEditor_connTimeoutTile_hintText(
    int seconds,
    String unit,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds$unit',
      zero: 'Infinito',
    );
    return 'Predeterminado: $_temp0';
  }

  @override
  String get appSync_serverEditor_connTimeoutTile_unitText => 's';

  @override
  String get appSync_serverEditor_connRetryCountTile_titleText =>
      'Número de reintentos de conexión de red';

  @override
  String appSync_serverEditor_connRetryCountTile_hintText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      zero: 'Reintentos desactivados',
    );
    return 'Valor predeterminado: $_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_titleText =>
      'Modo de sincronización de red';

  @override
  String appSync_serverEditor_netTypeTile_typeTooltip(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'mobile': 'Sincronizar con red móvil',
      'wifi': 'Sincronizar con Wifi',
      'other': 'Desconocido',
    });
    return '$_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_lowDataText => 'Ahorro de datos';

  @override
  String get appSync_noti_readyToSync_body =>
      'Preparándose para sincronizar...';

  @override
  String appSync_noti_syncing_title(String synced, String type) {
    String _temp0 = intl.Intl.selectLogic(synced, {
      'synced': 'Sincronizado ($type)',
      'failed': 'Sincronización fallida ($type)',
      'other': 'Sincronizando ($type)',
    });
    return '$_temp0';
  }

  @override
  String get appSync_serverEditor_netTypeTile_lowDataTooltip =>
      'Sincronización en modo de ahorro de datos';

  @override
  String get experimentalFeatures_warnginBanner_title =>
      'Una o más funciones experimentales están habilitadas. Úsalas con precaución.';

  @override
  String get experimentalFeatures_habitSyncTile_titleText =>
      'Sincronización de hábitos en la nube';

  @override
  String get experimentalFeatures_habitSyncTile_subtitleText =>
      'Al habilitar, la opción de sincronización de la aplicación aparecerá en la configuración.';

  @override
  String experimentalFeatures_warnTile_titleText(String syncName) {
    return 'La función experimental ($syncName) está deshabilitada, pero la función aún se está ejecutando.';
  }

  @override
  String experimentalFeatures_warnTile_forHabitSyncText(String menuName) {
    return 'Para desactivarla por completo, mantén pulsado para acceder a \'$menuName\' y desactívala.';
  }

  @override
  String get experimentalFeatures_habitSearchTile_titleText =>
      'Búsqueda de hábitos';

  @override
  String get experimentalFeatures_habitSearchTile_subtitleText =>
      'Al habilitar, aparecerá una barra de búsqueda en la parte superior de la pantalla de Hábitos que permitirá buscar hábitos.';

  @override
  String get appAbout_appbarTile_titleText => 'Acerca de';

  @override
  String appAbout_versionTile_titleText(String appVersion) {
    return 'Versión: $appVersion';
  }

  @override
  String get appAbout_versionTile_changeLogPath => 'CHANGELOG.md';

  @override
  String get appAbout_sourceCodeTile_titleText => 'Código fuente';

  @override
  String get appAbout_issueTrackerTile_titleText => 'Seguimiento de errores';

  @override
  String get appAbout_contactEmailTile_titleText => 'Contáctame';

  @override
  String get appAbout_contactEmailTile_emailBody =>
      'Hola, me alegro de que te hayas comunicado conmigo.\nSi estás informando de un error, indica la versión de la aplicación y describe los pasos para reproducirlo.\n--------------------------------------';

  @override
  String get appAbout_licenseTile_titleText => 'Licencia';

  @override
  String get appAbout_licenseTile_subtitleText => 'Licencia Apache versión 2.0';

  @override
  String get appAbout_licenseThirdPartyTile_titleText =>
      'Declaración de licencias de terceros';

  @override
  String get appAbout_licenseThirdPartyTile_subtitleText => 'flutter';

  @override
  String get appAbout_privacyTile_titleText => 'Privacidad';

  @override
  String get appAbout_privacyTile_subTitleText =>
      'Acceder a la política de privacidad';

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
  String get privacyNotice_settings => 'Acceder a la política de privacidad';

  @override
  String get privacyNotice_saveFailed =>
      'Couldn’t save your choice. Try again.';

  @override
  String get privacyNotice_linkFailed =>
      'Couldn’t load the policy. Try again or copy the link below.';

  @override
  String get appAbout_donateTile_titleText => 'Donar';

  @override
  String get appAbout_donateTile_subTitleText =>
      'Soy un desarrollador independiente. Si te gusta esta aplicación, invítame a un ☕.';

  @override
  String get appAbout_donateTile_ways =>
      '@paypal,@buyMeACoffee,@alipay,@wechatPay,@cryptoCurrencyAll';

  @override
  String get donateWay_paypal => 'Paypal';

  @override
  String get donateWay_buyMeACoffee => 'Invítame a un café';

  @override
  String get donateWay_alipay => 'Alipay';

  @override
  String get donateWay_wechatPay => 'Wechat Pay';

  @override
  String get donateWay_cryptoCurrency => 'Criptomonedas';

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
  String get donateWay_firstQRGroup => 'Alipay y Wechat Pay';

  @override
  String appAbout_donateDialog_copiedCrypto_msg(String name) {
    return 'Copiada la dirección de $name';
  }

  @override
  String get batchCheckin_appbar_title => 'Registro por lotes';

  @override
  String get batchCheckin_datePicker_prevButton_tooltip => 'El día anterior';

  @override
  String get batchCheckin_datePicker_nextButton_tooltip => 'El día siguiente';

  @override
  String get batchCheckin_status_skip_text => 'Omitir';

  @override
  String get batchCheckin_status_ok_text => 'Completado';

  @override
  String get batchCheckin_status_double_text => '¡Doble éxito!';

  @override
  String get batchCheckin_status_zero_text => 'Incompleto';

  @override
  String batchCheckin_habits_groupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hábitos seleccionados',
      one: 'hábito seleccionado',
    );
    return '$count $_temp0';
  }

  @override
  String get batchCheckin_save_button_text => 'Guardar';

  @override
  String get batchCheckin_reset_button_text => 'Restablecer';

  @override
  String batchCheckin_completed_snackbar_text(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'estado de $count hábitos',
      one: 'estado del hábito',
    );
    return 'Modificado $_temp0';
  }

  @override
  String get batchCheckin_save_confirmDialog_title =>
      'Sobrescribir registros existentes';

  @override
  String get batchCheckin_save_confirmDialog_body =>
      'Al guardar, se sobrescribirán los registros existentes del día seleccionado.';

  @override
  String get batchCheckin_save_confirmDialog_confirmButton_text => 'guardar';

  @override
  String get batchCheckin_save_confirmDialog_cancelButton_text => 'cancelar';

  @override
  String habitRecord_delete_buttonText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar registros',
      one: 'Eliminar registro',
    );
    return '$_temp0';
  }

  @override
  String habitRecord_deleteConfirmDialog_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count registros?',
      one: '¿Eliminar registro?',
    );
    return '$_temp0';
  }

  @override
  String get batchCheckin_close_confirmDialog_title => 'Confirmar salida';

  @override
  String get batchCheckin_close_confirmDialog_body =>
      'Los cambios no guardados en los registros se perderán si sales.';

  @override
  String get batchCheckin_close_confirmDialog_confirmButton_text => 'salir';

  @override
  String get batchCheckin_close_confirmDialog_cancelButton_text => 'cancelar';

  @override
  String get appReminder_dailyReminder_title =>
      '🏝 ¿Has cumplido hoy tus hábitos?';

  @override
  String get appReminder_dailyReminder_body =>
      'Toca para abrir la aplicación y registrar.';

  @override
  String get common_habitColorType_cc1 => 'Lila oscuro';

  @override
  String get common_habitColorType_cc2 => 'Rojo';

  @override
  String get common_habitColorType_cc3 => 'Morado';

  @override
  String get common_habitColorType_cc4 => 'Azul real';

  @override
  String get common_habitColorType_cc5 => 'Cian oscuro';

  @override
  String get common_habitColorType_cc6 => 'Verde';

  @override
  String get common_habitColorType_cc7 => 'Ámbar';

  @override
  String get common_habitColorType_cc8 => 'Naranja';

  @override
  String get common_habitColorType_cc9 => 'Lima';

  @override
  String get common_habitColorType_cc10 => 'Orquídea oscura';

  @override
  String get common_habitColorType_custom => 'Personalizado';

  @override
  String common_habitColorType_default(int index) {
    return 'Color $index';
  }

  @override
  String get common_appThemeColor_system => 'Sistema';

  @override
  String get common_appThemeColor_primary => 'Principal';

  @override
  String get common_appThemeColor_dynamic => 'Dinámico';

  @override
  String get common_customDateTimeFormatPicker_useSystemFormat_text =>
      'Usar el del sistema';

  @override
  String get common_customDateTimeFormatPicker_fmtTileText =>
      'Formato de fecha';

  @override
  String get common_customDateTimeFormatPicker_ymd_text => 'Año mes día';

  @override
  String get common_customDateTimeFormatPicker_mdy_text => 'Mes día año';

  @override
  String get common_customDateTimeFormatPicker_dmy_text => 'Día mes año';

  @override
  String get common_customDateTimeFormatPicker_SepTileText => 'Separador';

  @override
  String get common_customDateTimeFormatPicker_sepDash_text => 'Guion';

  @override
  String get common_customDateTimeFormatPicker_sepSlash_text => 'Barra oblicua';

  @override
  String get common_customDateTimeFormatPicker_sepSpace_text => 'Espacio';

  @override
  String get common_customDateTimeFormatPicker_sepDot_text => 'Punto';

  @override
  String get common_customDateTimeFormatPicker_empty_text => 'Sin separador';

  @override
  String common_customDateTimeFormatPicker_sep_formatter(
    String splitName,
    String splitChar,
  ) {
    return '$splitName: \"$splitChar\"';
  }

  @override
  String get common_customDateTimeFormatPicker_12Hour_text =>
      'Utilizar el formato de 12 horas';

  @override
  String get common_customDateTimeFormatPicker_monthName_text =>
      'Usar nombre completo';

  @override
  String get appDateFormat_leadingZero_text => 'Usar ceros a la izquierda';

  @override
  String get appDateFormat_preview_text => 'Vista previa';

  @override
  String get common_customDateTimeFormatPicker_applyFreqChart_text =>
      'Aplicar al gráfico de frecuencia';

  @override
  String get common_customDateTimeFormatPicker_applyHeapmap_text =>
      'Aplicar al calendario';

  @override
  String get common_customDateTimeFormatPicker_cancelButton_text => 'cancelar';

  @override
  String get common_customDateTimeFormatPicker_confirmButton_text =>
      'confirmar';

  @override
  String get common_errorPage_title => '¡Vaya, se ha producido un error!';

  @override
  String get common_errorPage_copied => 'Información del error copiada';

  @override
  String get common_enable_text => 'Habilitado';

  @override
  String get common_dontShowAgain => 'No volver a mostrar';

  @override
  String get calendarPicker_clip_today => 'Hoy';

  @override
  String get calendarPicker_clip_tomorrow => 'Mañana';

  @override
  String calendarPicker_clip_after7Days(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.E(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Próximo $dateString';
  }

  @override
  String get exportConfirmDialog_title_exportAll =>
      '¿Exportar todos los hábitos?';

  @override
  String exportConfirmDialog_title_exportMulti(int number) {
    String _temp0 = intl.Intl.pluralLogic(
      number,
      locale: localeName,
      other: '$number hábitos',
      one: '1 hábito',
      zero: 'el hábito actual',
    );
    return '¿Exportar $_temp0?';
  }

  @override
  String get exportConfirmDialog_option_includeRecords => 'incluir registros';

  @override
  String get exportConfirmDialog_option_includeGroups => 'Incluir grupos';

  @override
  String exportConfirmDialog_tile_includeRecords(int count) {
    return 'Incluir $count registros';
  }

  @override
  String exportConfirmDialog_tile_includeGroups(int count) {
    return 'Incluir $count grupos';
  }

  @override
  String get exportConfirmDialog_cancel_buttonText => 'cancelar';

  @override
  String get exportConfirmDialog_confirm_buttonText => 'exportar';

  @override
  String get debug_logLevelTile_title => 'Nivel del registro';

  @override
  String get debug_logLevelDialog_title => 'Cambiar el nivel del registro';

  @override
  String get debug_logLevel_debug => 'Depurar';

  @override
  String get debug_logLevel_info => 'Información';

  @override
  String get debug_logLevel_warn => 'Advertencia';

  @override
  String get debug_logLevel_error => 'Error';

  @override
  String get debug_logLevel_fatal => 'Error grave';

  @override
  String get debug_collectLogTile_title => 'Recopilando los registros';

  @override
  String get debug_collectLogTile_enable_subtitle =>
      'Toca para detener la recopilación de registros.';

  @override
  String get debug_collectLogTile_disable_subtitle =>
      'Toca para iniciar la recopilación de registros.';

  @override
  String get debug_downladDebugLogs_subject =>
      'Descargando registros de depuración';

  @override
  String get dbeug_clearDebugLogs_complete_snackbar =>
      'Registros de depuración borrados.';

  @override
  String get debug_downladDebugInfo_subject =>
      'Descargando la información de depuración';

  @override
  String get debug_shareDebugZip_tooltip => 'Compartir paquete de depuración';

  @override
  String debug_downladDebugZip_subject(String fileName) {
    return 'Descargando $fileName';
  }

  @override
  String get debug_missingDebugLogFile_snackbar =>
      'El registro de depuración no existe.';

  @override
  String get debug_debuggerLogCard_title => 'Información del registro';

  @override
  String get debug_debuggerLogCard_subtitle =>
      'Incluye información del registro de depuración local; hay que activar la recopilación de registros.';

  @override
  String get debug_debuggerLogCard_saveButton_text => 'Descargar';

  @override
  String get debug_debuggerLogCard_clearButton_text => 'Limpiar';

  @override
  String get debug_debuggerInfoCard_title => 'Información de depuración';

  @override
  String get debug_debuggerInfoCard_subtitle =>
      'Incluye información de depuración de la aplicación.';

  @override
  String get debug_debuggerInfoCard_openButton_text => 'Abrir';

  @override
  String get debug_debuggerInfoCard_saveButton_text => 'Guardar';

  @override
  String get debug_debuggerInfo_notificationTitle =>
      'Recopilando información de la aplicación...';

  @override
  String confirmDialog_confirm_text(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'save': 'Guardar',
      'exit': 'Salir',
      'delete': 'Eliminar',
      'other': 'Confirmar',
    });
    return '$_temp0';
  }

  @override
  String get confirmDialog_cancel_text => 'Cancelar';

  @override
  String get snackbar_undoText => 'DESHACER';

  @override
  String get snackbar_dismissText => 'CERRAR';

  @override
  String get contributors_tile_title => 'Colaboradores';

  @override
  String get userAction_tap => 'Pulsar';

  @override
  String get userAction_doubleTap => 'Doble';

  @override
  String get userAction_longTap => 'Larga';

  @override
  String get channelName_habitReminder => 'Recordatorio de hábito';

  @override
  String get channelName_appReminder => 'Aviso';

  @override
  String get channelName_appDebugger => 'Depurador';

  @override
  String get channelName_appSyncing => 'Proceso de sincronización';

  @override
  String get channelDesc_appSyncing =>
      'Se utiliza para mostrar el progreso de la sincronización y los resultados sin errores';

  @override
  String get channelName_appSyncFailed => 'Sincronización fallida';

  @override
  String get channelDesc_appSyncFailed =>
      'Se utiliza para alertar cuando falla la sincronización';

  @override
  String changelog_banner_title(String version) {
    return 'Novedades de la v$version';
  }

  @override
  String get changelog_banner_action => 'CERRAR';

  @override
  String get changelog_banner_view => 'VER';

  @override
  String get changelog_dialog_title => 'Registro de cambios';

  @override
  String get changelog_view_full => 'Ver registro de cambios completo';

  @override
  String get habitGroup_uncategorized => 'Sin grupo';

  @override
  String get habitDetail_groupTile_title => 'Grupo';

  @override
  String get habitEdit_groupTile_title => 'Grupo';

  @override
  String get habitEdit_groupPicker_hintText => 'Buscar o crear grupo';

  @override
  String get habitEdit_groupPicker_noGroup => 'Sin grupo';

  @override
  String habitEdit_groupPicker_createGroup(String name) {
    return 'Crear \"$name\"';
  }

  @override
  String get habitEdit_groupPicker_loading => 'Cargando grupos…';

  @override
  String get groupManage_appbar_title => 'Gestionar grupos';

  @override
  String groupManage_selectionAppbar_title(int count) {
    return '$count seleccionado(s)';
  }

  @override
  String get groupManage_emptyState_text =>
      'Aún no hay grupos\nToca + para crear tu primer grupo';

  @override
  String get groupManage_deleteDialog_title => 'Eliminar grupo';

  @override
  String groupManage_deleteDialog_content(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los hábitos de estos $count grupos pasarán a no tener categoría.',
      one: 'Los hábitos de este grupo pasarán a no tener categoría.',
    );
    return '$_temp0';
  }

  @override
  String get groupManage_deleteDialog_confirm => 'Borrar';

  @override
  String get groupManage_deleteDialog_cancel => 'Cancelar';

  @override
  String get groupManage_deleted_snackbarText => 'Grupo eliminado';

  @override
  String get groupManage_undo_snackbarAction => 'Deshacer';

  @override
  String get groupManage_editDialog_title => 'Editar grupo';

  @override
  String get groupManage_createButton_tooltip => 'Crear grupo';

  @override
  String get groupManage_createDialog_title => 'Crear grupo';

  @override
  String get groupManage_nameRequired => 'El nombre es obligatorio';

  @override
  String groupManage_nameTooLong(int max) {
    return 'El nombre debe tener un máximo de $max caracteres';
  }

  @override
  String get groupManage_name_label => 'Nombre';

  @override
  String get groupManage_desc_label => 'Descripción';

  @override
  String groupManage_descTooLong(int max) {
    return 'La descripción debe tener un máximo de $max caracteres';
  }

  @override
  String get groupManage_sortTile_text => 'Ordenar grupos';

  @override
  String get groupManage_sectionTitle_text => 'Grupos';

  @override
  String get groupManage_createDateTile_title => 'Creado';

  @override
  String get groupManage_modifyDateTile_title => 'Modificado';

  @override
  String get groupManage_icon_label => 'Icono';

  @override
  String get groupManage_icon_none => 'Ninguno';

  @override
  String get groupManage_color_label => 'Color';

  @override
  String get groupManage_color_none => 'Ninguno';

  @override
  String get groupManage_reorder_tooltip => 'Reordenar grupos';

  @override
  String get groupManage_menu_edit => 'Editar';

  @override
  String get groupManage_menu_delete => 'Borrar';

  @override
  String get groupManage_selectAll => 'Seleccionar todo';

  @override
  String get groupHeader_menu_manage => 'Gestionar';

  @override
  String get groupHeader_menu_collapseAll => 'Contraer todo';

  @override
  String get groupHeader_menu_expandAll => 'Expandir todo';

  @override
  String get appSetting_manageGroups_subtitleText =>
      'Crear, editar y eliminar grupos de hábitos';

  @override
  String get habitDisplay_groupType_manual => 'Orden propio';

  @override
  String confirmDialog_confirmAndSkip_text(String action) {
    return '$action y no volver a preguntar';
  }

  @override
  String get habitDisplay_groupModifyConfirm_previewTitle => 'Vista previa';

  @override
  String get appSupport_title => 'Apoya a Table Habit';

  @override
  String get appSupport_message =>
      'Tu apoyo ayuda a mejorar Table Habit y a llegar a más personas.';

  @override
  String get appSupport_starOnGitHub => 'Marcar con una estrella en GitHub';

  @override
  String get appSupport_rateOnGooglePlay => 'Valorar en Google Play';

  @override
  String get appSupport_rateOnAppStore => 'Valorar en la App Store';

  @override
  String get appSupport_openOnMicrosoftStore => 'Valorar en Microsoft Store';

  @override
  String get appSupport_favoriteOnFlathub => 'Marcar como favorito en Flathub';

  @override
  String get appSupport_later => 'Recordármelo más tarde';

  @override
  String get appSupport_never => 'No volver a recordármelo';

  @override
  String get appSupport_linkFailed =>
      'No se ha podido completar esta acción. Por favor, inténtalo de nuevo.';

  @override
  String get appSupport_participateTitle => 'Contribuye a Table Habit';

  @override
  String get appSupport_participateMessage =>
      'Explora el código fuente, colabora o comparte problemas e ideas.';

  @override
  String appSupport_page(int page, int count) {
    return 'Página $page de $count';
  }

  @override
  String get appSupport_saveFailed =>
      'No se ha podido guardar el recordatorio. Por favor, inténtalo de nuevo.';

  @override
  String get appSetting_uiStyle_titleText => 'Estilo de interfaz';

  @override
  String get appSetting_uiStyle_automatic => 'Automático';

  @override
  String get appSetting_uiStyle_material => 'Material';

  @override
  String get appSetting_uiStyle_apple => 'Apple';

  @override
  String get appSetting_appleSidebarStyle_titleText =>
      'Apariencia de la barra lateral de Apple';

  @override
  String get appSetting_appleSidebarStyle_inset => 'Con margen';

  @override
  String get appSetting_appleSidebarStyle_edge => 'Al borde';
}
