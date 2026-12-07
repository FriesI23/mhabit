import React, { useState } from 'react';
import {
  AlignLeft,
  ArrowLeft,
  Bell,
  Calendar,
  Check,
  CircleDot,
  Flag,
  Folder,
  Palette,
  Plus,
  Repeat,
  Sparkles,
  Tag,
  TrendingUp,
} from 'lucide-react';
import {
  Habit,
  HabitColorType,
  HabitFrequencyType,
  HabitGroup,
  HabitType,
} from '../types/habit';
import { BUILT_IN_COLORS, resolveHabitColor } from '../utils/colors';
import { formatDateTime, getTodayStr } from '../utils/date';

interface HabitEditModalProps {
  initialHabit?: Habit;
  isClone?: boolean;
  groups: HabitGroup[];
  isDark: boolean;
  onCreateGroupInline: (name: string) => HabitGroup;
  onSave: (habitData: Omit<Habit, 'uuid' | 'createTime' | 'modifyTime' | 'sortPosition'>, existingUuid?: string) => void;
  onClose: () => void;
}

const TARGET_DAY_PRESETS = [21, 30, 66, 100, 180, 365];

export const HabitEditModal: React.FC<HabitEditModalProps> = ({
  initialHabit,
  isClone = false,
  groups,
  isDark,
  onCreateGroupInline,
  onSave,
  onClose,
}) => {
  const isEditing = Boolean(initialHabit && !isClone);

  const [name, setName] = useState(
    initialHabit ? (isClone ? `${initialHabit.name} (Copy)` : initialHabit.name) : ''
  );
  const [colorType, setColorType] = useState<HabitColorType>(
    initialHabit?.colorType ?? 'cc6'
  );
  const [customColor, setCustomColor] = useState<string>(
    initialHabit?.customColor ?? '#3b5ba9'
  );
  const [type, setType] = useState<HabitType>(initialHabit?.type ?? 'positive');
  const [dailyGoal, setDailyGoal] = useState<string>(
    String(initialHabit?.dailyGoal ?? (type === 'negative' ? 0 : 1))
  );
  const [dailyGoalUnit, setDailyGoalUnit] = useState<string>(
    initialHabit?.dailyGoalUnit ?? ''
  );
  const [dailyGoalExtra, setDailyGoalExtra] = useState<string>(
    initialHabit?.dailyGoalExtra !== undefined ? String(initialHabit.dailyGoalExtra) : ''
  );
  const [freqType, setFreqType] = useState<HabitFrequencyType>(
    initialHabit?.freqType ?? 'daily'
  );
  const [freqValue, setFreqValue] = useState<string>(
    String(initialHabit?.freqValue ?? 3)
  );
  const [freqDays, setFreqDays] = useState<string>(
    String(initialHabit?.freqDays ?? 7)
  );
  const [startDate, setStartDate] = useState<string>(
    initialHabit?.startDate ?? getTodayStr()
  );
  const [targetDays, setTargetDays] = useState<string>(
    String(initialHabit?.targetDays ?? 66)
  );
  const [groupId, setGroupId] = useState<string>(initialHabit?.groupId ?? '');
  const [newGroupName, setNewGroupName] = useState('');
  const [showNewGroupInput, setShowNewGroupInput] = useState(false);

  const [remindTime, setRemindTime] = useState<string>(initialHabit?.remindTime ?? '');
  const [remindQuestion, setRemindQuestion] = useState<string>(
    initialHabit?.remindQuestion ?? ''
  );
  const [desc, setDesc] = useState<string>(initialHabit?.desc ?? '');
  const [errorMsg, setErrorMsg] = useState<string>('');

  const activeColor = resolveHabitColor(colorType, customColor, isDark);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!name.trim()) {
      setErrorMsg('Habit name is required.');
      return;
    }
    const goalNum = Number(dailyGoal);
    if (Number.isNaN(goalNum) || (type === 'positive' && goalNum <= 0) || (type === 'negative' && goalNum < 0)) {
      setErrorMsg(
        type === 'positive'
          ? 'Daily goal must be greater than 0.'
          : 'Daily threshold must be 0 or greater.'
      );
      return;
    }
    const extraNum = dailyGoalExtra.trim() === '' ? undefined : Number(dailyGoalExtra);
    if (extraNum !== undefined && (Number.isNaN(extraNum) || extraNum < goalNum)) {
      setErrorMsg(`Maximum goal must be empty or ≥ ${goalNum}.`);
      return;
    }
    const targetNum = Math.max(1, Math.min(9999, Math.round(Number(targetDays) || 66)));
    const fVal = Math.max(1, Math.round(Number(freqValue) || 1));
    const fDays = Math.max(fVal, Math.round(Number(freqDays) || 7));

    onSave(
      {
        name: name.trim(),
        desc,
        type,
        status: initialHabit?.status === 'archived' && isEditing ? 'archived' : 'activated',
        colorType,
        customColor: colorType === 'custom' ? customColor : undefined,
        dailyGoal: goalNum,
        dailyGoalUnit: dailyGoalUnit.trim(),
        dailyGoalExtra: extraNum,
        freqType,
        freqValue: freqType === 'daily' ? 1 : fVal,
        freqDays: freqType === 'custom' ? fDays : freqType === 'weekly' ? 7 : freqType === 'monthly' ? 30 : 1,
        startDate,
        targetDays: targetNum,
        remindTime: remindTime.trim() || undefined,
        remindQuestion: remindQuestion.trim() || undefined,
        groupId: groupId || null,
      },
      isEditing ? initialHabit?.uuid : undefined
    );
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 sm:p-4">
      <form
        onSubmit={handleSubmit}
        className="w-full h-full sm:h-auto sm:max-h-[92vh] sm:max-w-xl sm:rounded-3xl bg-[var(--m3-surface)] border border-[var(--m3-outline-variant)]/40 shadow-2xl flex flex-col overflow-hidden"
      >
        {/* Top Bar matching habit-edit-01.png */}
        <div className="flex items-center justify-between px-4 py-3 border-b border-[var(--m3-outline-variant)]/30">
          <button
            type="button"
            onClick={onClose}
            className="p-2 rounded-full hover:bg-[var(--m3-surface-container)] cursor-pointer"
            style={{ color: activeColor.main }}
          >
            <ArrowLeft className="w-5 h-5" />
          </button>
          <span className="text-sm font-medium text-[var(--m3-on-surface-variant)]">
            {isEditing ? 'Edit Habit' : isClone ? 'New Habit from Template' : 'New Habit'}
          </span>
          <button
            type="submit"
            className="px-4 py-1.5 rounded-full text-sm font-semibold hover:bg-[var(--m3-surface-container)] cursor-pointer"
            style={{ color: activeColor.main }}
          >
            Save
          </button>
        </div>

        <div className="flex-1 overflow-y-auto px-5 py-4 space-y-5">
          {errorMsg && (
            <div className="px-3.5 py-2.5 rounded-xl bg-red-500/10 text-red-600 dark:text-red-400 text-xs font-medium">
              {errorMsg}
            </div>
          )}

          {/* Habit Name */}
          <div>
            <input
              type="text"
              value={name}
              onChange={(e) => {
                setName(e.target.value);
                setErrorMsg('');
              }}
              placeholder="Habit Name ..."
              className="w-full text-2xl font-medium bg-transparent border-b border-[var(--m3-outline-variant)]/40 pb-2 focus:outline-none focus:border-[var(--m3-primary)]"
              style={{ color: activeColor.main }}
              autoFocus
            />
          </div>

          {/* Color Picker */}
          <div className="flex items-start gap-4">
            <Palette className="w-5 h-5 text-[var(--m3-on-surface-variant)] mt-1 shrink-0" />
            <div className="flex-1 space-y-2.5">
              <div className="flex items-center gap-2">
                <span
                  className="inline-block w-10 h-6 rounded-full shadow-inner"
                  style={{ backgroundColor: activeColor.main }}
                />
                <span className="text-sm font-medium" style={{ color: activeColor.main }}>
                  {activeColor.label}
                </span>
              </div>
              <div className="flex flex-wrap items-center gap-2">
                {BUILT_IN_COLORS.map((c) => {
                  const clr = isDark ? c.dark : c.light;
                  const selected = colorType === c.id;
                  return (
                    <button
                      key={c.id}
                      type="button"
                      onClick={() => setColorType(c.id)}
                      className="w-7 h-7 rounded-full flex items-center justify-center transition-transform hover:scale-110 cursor-pointer"
                      style={{ backgroundColor: clr }}
                      title={c.label}
                    >
                      {selected && <Check className="w-4 h-4 text-white stroke-[3]" />}
                    </button>
                  );
                })}
                <label
                  className={`w-7 h-7 rounded-full border-2 flex items-center justify-center cursor-pointer overflow-hidden ${
                    colorType === 'custom'
                      ? 'ring-2 ring-offset-2 ring-[var(--m3-primary)]'
                      : 'border-[var(--m3-outline-variant)]'
                  }`}
                  style={{
                    background:
                      'conic-gradient(red, yellow, lime, aqua, blue, magenta, red)',
                  }}
                  title="Custom color"
                >
                  <input
                    type="color"
                    value={customColor}
                    onChange={(e) => {
                      setCustomColor(e.target.value);
                      setColorType('custom');
                    }}
                    className="opacity-0 w-0 h-0"
                  />
                </label>
              </div>
            </div>
          </div>

          {/* Group Selector */}
          <div className="flex items-start gap-4">
            <Folder className="w-5 h-5 text-[var(--m3-on-surface-variant)] mt-2 shrink-0" />
            <div className="flex-1 space-y-2">
              <div className="flex items-center gap-2">
                <select
                  value={groupId}
                  onChange={(e) => setGroupId(e.target.value)}
                  className="flex-1 px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm focus:outline-none"
                >
                  <option value="">No Group</option>
                  {groups.map((g) => (
                    <option key={g.uuid} value={g.uuid}>
                      {g.name}
                    </option>
                  ))}
                </select>
                <button
                  type="button"
                  onClick={() => setShowNewGroupInput((v) => !v)}
                  className="p-2 rounded-xl bg-[var(--m3-surface-container)] hover:bg-[var(--m3-surface-container-high)]"
                  title="Create new group"
                >
                  <Plus className="w-4 h-4" />
                </button>
              </div>
              {showNewGroupInput && (
                <div className="flex items-center gap-2">
                  <input
                    type="text"
                    value={newGroupName}
                    onChange={(e) => setNewGroupName(e.target.value)}
                    placeholder="New group name..."
                    className="flex-1 px-3 py-1.5 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm"
                  />
                  <button
                    type="button"
                    onClick={() => {
                      if (!newGroupName.trim()) return;
                      const created = onCreateGroupInline(newGroupName.trim());
                      setGroupId(created.uuid);
                      setNewGroupName('');
                      setShowNewGroupInput(false);
                    }}
                    className="px-3 py-1.5 rounded-xl text-xs font-medium bg-[var(--m3-primary)] text-white"
                  >
                    Create
                  </button>
                </div>
              )}
            </div>
          </div>

          {/* Habit Type */}
          <div className="flex items-center gap-4">
            <CircleDot className="w-5 h-5 text-[var(--m3-on-surface-variant)] shrink-0" />
            <div className="flex-1 grid grid-cols-2 gap-2">
              {(['positive', 'negative'] as HabitType[]).map((t) => (
                <button
                  key={t}
                  type="button"
                  onClick={() => {
                    setType(t);
                    if (t === 'negative' && dailyGoal === '1') setDailyGoal('0');
                    if (t === 'positive' && dailyGoal === '0') setDailyGoal('1');
                  }}
                  className={`py-2 px-3 rounded-xl text-sm font-medium border transition-colors capitalize cursor-pointer ${
                    type === t
                      ? 'border-transparent text-white shadow-sm'
                      : 'border-[var(--m3-outline-variant)]/50 text-[var(--m3-on-surface-variant)]'
                  }`}
                  style={type === t ? { backgroundColor: activeColor.main } : undefined}
                >
                  {t}
                </button>
              ))}
            </div>
          </div>

          {/* Daily Goal */}
          <div className="flex items-center gap-4">
            <TrendingUp className="w-5 h-5 text-[var(--m3-on-surface-variant)] shrink-0" />
            <div className="flex-1">
              <input
                type="number"
                step="any"
                min={type === 'negative' ? '0' : '0.01'}
                value={dailyGoal}
                onChange={(e) => setDailyGoal(e.target.value)}
                placeholder={
                  type === 'negative'
                    ? 'Minimum daily threshold, default 0'
                    : 'Daily goal, default 1'
                }
                className="w-full px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm focus:outline-none"
              />
            </div>
          </div>

          {/* Daily Goal Unit */}
          <div className="flex items-center gap-4">
            <Tag className="w-5 h-5 text-[var(--m3-on-surface-variant)] shrink-0" />
            <div className="flex-1">
              <input
                type="text"
                value={dailyGoalUnit}
                onChange={(e) => setDailyGoalUnit(e.target.value)}
                placeholder="Daily goal unit (e.g. km, min, Card)"
                className="w-full px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm focus:outline-none"
              />
            </div>
          </div>

          {/* Daily Goal Extra */}
          <div className="flex items-center gap-4">
            <Sparkles className="w-5 h-5 text-[var(--m3-on-surface-variant)] shrink-0" />
            <div className="flex-1">
              <input
                type="number"
                step="any"
                min="0"
                value={dailyGoalExtra}
                onChange={(e) => setDailyGoalExtra(e.target.value)}
                placeholder={
                  type === 'negative'
                    ? 'Maximum daily limit (optional)'
                    : 'Desired maximum daily goal (optional)'
                }
                className="w-full px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm focus:outline-none"
              />
            </div>
          </div>

          {/* Frequency */}
          <div className="flex items-start gap-4">
            <Repeat className="w-5 h-5 text-[var(--m3-on-surface-variant)] mt-2 shrink-0" />
            <div className="flex-1 space-y-2">
              <select
                value={freqType}
                onChange={(e) => setFreqType(e.target.value as HabitFrequencyType)}
                className="w-full px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm focus:outline-none"
              >
                <option value="daily">Daily</option>
                <option value="weekly">X times per week</option>
                <option value="monthly">X times per month</option>
                <option value="custom">X times in Y days</option>
              </select>

              {freqType !== 'daily' && (
                <div className="flex items-center gap-2 text-sm">
                  <input
                    type="number"
                    min="1"
                    max="99"
                    value={freqValue}
                    onChange={(e) => setFreqValue(e.target.value)}
                    className="w-20 px-3 py-1.5 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-center"
                  />
                  <span className="text-[var(--m3-on-surface-variant)]">
                    {freqType === 'weekly'
                      ? 'times per week'
                      : freqType === 'monthly'
                      ? 'times per month'
                      : 'times in'}
                  </span>
                  {freqType === 'custom' && (
                    <>
                      <input
                        type="number"
                        min="1"
                        max="365"
                        value={freqDays}
                        onChange={(e) => setFreqDays(e.target.value)}
                        className="w-20 px-3 py-1.5 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-center"
                      />
                      <span className="text-[var(--m3-on-surface-variant)]">days</span>
                    </>
                  )}
                </div>
              )}
            </div>
          </div>

          {/* Start Date */}
          <div className="flex items-center gap-4">
            <Calendar className="w-5 h-5 text-[var(--m3-on-surface-variant)] shrink-0" />
            <div className="flex-1 flex items-center justify-between gap-3">
              <span className="text-sm text-[var(--m3-on-surface-variant)]">Start Date</span>
              <input
                type="date"
                value={startDate}
                onChange={(e) => setStartDate(e.target.value)}
                className="px-3 py-1.5 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm focus:outline-none"
              />
            </div>
          </div>

          {/* Target Days */}
          <div className="flex items-start gap-4">
            <Flag className="w-5 h-5 text-[var(--m3-on-surface-variant)] mt-2 shrink-0" />
            <div className="flex-1 space-y-2">
              <div className="flex items-center gap-2">
                <input
                  type="number"
                  min="1"
                  max="9999"
                  value={targetDays}
                  onChange={(e) => setTargetDays(e.target.value)}
                  className="w-28 px-3 py-1.5 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm"
                />
                <span className="text-sm text-[var(--m3-on-surface-variant)]">days to reach 100</span>
              </div>
              <div className="flex flex-wrap gap-1.5">
                {TARGET_DAY_PRESETS.map((preset) => (
                  <button
                    key={preset}
                    type="button"
                    onClick={() => setTargetDays(String(preset))}
                    className={`px-2.5 py-1 rounded-lg text-xs border transition-colors ${
                      Number(targetDays) === preset
                        ? 'border-transparent text-white font-medium'
                        : 'border-[var(--m3-outline-variant)]/50 text-[var(--m3-on-surface-variant)]'
                    }`}
                    style={
                      Number(targetDays) === preset
                        ? { backgroundColor: activeColor.main }
                        : undefined
                    }
                  >
                    {preset}d
                  </button>
                ))}
              </div>
            </div>
          </div>

          {/* Reminder */}
          <div className="flex items-start gap-4">
            <Bell className="w-5 h-5 text-[var(--m3-on-surface-variant)] mt-2 shrink-0" />
            <div className="flex-1 grid grid-cols-1 sm:grid-cols-3 gap-2">
              <input
                type="time"
                value={remindTime}
                onChange={(e) => setRemindTime(e.target.value)}
                className="px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm"
              />
              <input
                type="text"
                value={remindQuestion}
                onChange={(e) => setRemindQuestion(e.target.value)}
                placeholder="Question, e.g. Did you exercise today?"
                className="sm:col-span-2 px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm"
              />
            </div>
          </div>

          {/* Memo */}
          <div className="flex items-start gap-4">
            <AlignLeft className="w-5 h-5 text-[var(--m3-on-surface-variant)] mt-2 shrink-0" />
            <div className="flex-1">
              <textarea
                rows={3}
                value={desc}
                onChange={(e) => setDesc(e.target.value)}
                placeholder="Memo (supports Markdown checklists like - [ ] item)"
                className="w-full px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm focus:outline-none"
              />
            </div>
          </div>

          {isEditing && initialHabit && (
            <div className="pt-2 border-t border-[var(--m3-outline-variant)]/30 text-xs text-[var(--m3-on-surface-variant)] space-y-0.5 pl-9">
              <div>Created: {formatDateTime(initialHabit.createTime)}</div>
              <div>Modified: {formatDateTime(initialHabit.modifyTime)}</div>
            </div>
          )}
        </div>
      </form>
    </div>
  );
};
