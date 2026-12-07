import React, { useState } from 'react';
import { X } from 'lucide-react';
import { Habit, HabitRecord, HabitRecordStatus } from '../types/habit';
import { formatLongDate } from '../utils/date';

interface RecordDialogProps {
  habit: Habit;
  dateStr: string;
  existingRecord?: HabitRecord;
  habitColor: string;
  onSave: (status: HabitRecordStatus | 'clear', value: number, reason: string) => void;
  onClose: () => void;
}

const SKIP_EMOJI_CHIPS = ['☕', '🛌', '🍔', '💤', '📱', '🍹', '🌧️', '✈️'];

export const RecordDialog: React.FC<RecordDialogProps> = ({
  habit,
  dateStr,
  existingRecord,
  habitColor,
  onSave,
  onClose,
}) => {
  const [mode, setMode] = useState<'goal' | 'skip'>(
    existingRecord?.status === 'skip' ? 'skip' : 'goal'
  );
  const [valueInput, setValueInput] = useState<string>(
    existingRecord
      ? String(existingRecord.value)
      : String(habit.dailyGoal)
  );
  const [reason, setReason] = useState<string>(existingRecord?.reason ?? '');

  const handleChipClick = (val: number) => {
    setValueInput(String(val));
  };

  const handleSaveGoal = (e: React.FormEvent) => {
    e.preventDefault();
    const num = Number(valueInput);
    if (Number.isNaN(num) || num < 0) return;
    if (habit.type === 'positive' && num === 0) {
      onSave('undo', 0, '');
    } else {
      onSave('done', num, '');
    }
  };

  const handleSaveSkip = (e: React.FormEvent) => {
    e.preventDefault();
    onSave('skip', 0, reason.trim());
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-black/45 p-4"
      onClick={onClose}
    >
      <div
        className="w-full max-w-sm rounded-3xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/40 shadow-2xl overflow-hidden"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="flex items-center justify-between px-5 pt-5 pb-3">
          <div>
            <h3 className="text-lg font-semibold" style={{ color: habitColor }}>
              {mode === 'goal' ? 'Change goal' : 'Skip reason'}
            </h3>
            <p className="text-xs text-[var(--m3-on-surface-variant)]">
              {habit.name} · {formatLongDate(dateStr)}
            </p>
          </div>
          <button
            type="button"
            onClick={onClose}
            className="p-1.5 rounded-full hover:bg-neutral-200/70 dark:hover:bg-neutral-700/60"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Mode switch */}
        <div className="px-5 pb-3">
          <div className="grid grid-cols-2 rounded-full bg-[var(--m3-surface-container)] p-1 text-xs font-medium">
            <button
              type="button"
              onClick={() => setMode('goal')}
              className={`py-1.5 rounded-full transition-colors ${
                mode === 'goal'
                  ? 'bg-[var(--m3-surface)] shadow-sm text-[var(--m3-on-surface)]'
                  : 'text-[var(--m3-on-surface-variant)]'
              }`}
            >
              Record Value
            </button>
            <button
              type="button"
              onClick={() => setMode('skip')}
              className={`py-1.5 rounded-full transition-colors ${
                mode === 'skip'
                  ? 'bg-[var(--m3-surface)] shadow-sm text-[var(--m3-on-surface)]'
                  : 'text-[var(--m3-on-surface-variant)]'
              }`}
            >
              Skip Day (—)
            </button>
          </div>
        </div>

        {mode === 'goal' ? (
          <form onSubmit={handleSaveGoal} className="px-5 pb-5 space-y-4">
            <div className="flex flex-wrap gap-2">
              {existingRecord && (
                <button
                  type="button"
                  onClick={() => handleChipClick(existingRecord.value)}
                  className="px-3 py-1 rounded-lg text-xs font-medium border border-[var(--m3-outline-variant)] hover:bg-[var(--m3-surface-container)]"
                >
                  current: {existingRecord.value}
                </button>
              )}
              <button
                type="button"
                onClick={() => handleChipClick(habit.dailyGoal)}
                className="px-3 py-1 rounded-lg text-xs font-medium border border-[var(--m3-outline-variant)] hover:bg-[var(--m3-surface-container)]"
                style={{ borderColor: habitColor, color: habitColor }}
              >
                done: {habit.dailyGoal}
              </button>
              {habit.dailyGoalExtra !== undefined && habit.dailyGoalExtra > habit.dailyGoal && (
                <button
                  type="button"
                  onClick={() => handleChipClick(habit.dailyGoalExtra!)}
                  className="px-3 py-1 rounded-lg text-xs font-medium border border-[var(--m3-outline-variant)] hover:bg-[var(--m3-surface-container)]"
                >
                  extra: {habit.dailyGoalExtra}
                </button>
              )}
              <button
                type="button"
                onClick={() => {
                  onSave('undo', 0, '');
                }}
                className="px-3 py-1 rounded-lg text-xs font-medium border border-[var(--m3-outline-variant)] text-neutral-500 hover:bg-[var(--m3-surface-container)]"
              >
                undone
              </button>
            </div>

            <div>
              <div className="relative">
                <input
                  type="number"
                  step="any"
                  min="0"
                  value={valueInput}
                  onChange={(e) => setValueInput(e.target.value)}
                  className="w-full px-3.5 py-2.5 rounded-xl bg-[var(--m3-surface)] border border-[var(--m3-outline-variant)] focus:outline-none focus:border-[var(--m3-primary)] text-sm"
                  autoFocus
                />
                {habit.dailyGoalUnit && (
                  <span className="absolute right-3.5 top-1/2 -translate-y-1/2 text-xs text-[var(--m3-on-surface-variant)]">
                    {habit.dailyGoalUnit}
                  </span>
                )}
              </div>
              <p className="mt-1.5 text-[11px] text-[var(--m3-on-surface-variant)]">
                Daily {habit.type === 'negative' ? 'threshold' : 'goal'}, default: {habit.dailyGoal}
                {habit.dailyGoalUnit ? ` ${habit.dailyGoalUnit}` : ''}
              </p>
            </div>

            <div className="flex items-center justify-between pt-1">
              {existingRecord ? (
                <button
                  type="button"
                  onClick={() => onSave('clear', 0, '')}
                  className="text-xs font-medium text-red-500 hover:underline"
                >
                  Clear (?)
                </button>
              ) : (
                <span />
              )}
              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={onClose}
                  className="px-4 py-2 rounded-full text-sm font-medium text-[var(--m3-on-surface-variant)] hover:bg-[var(--m3-surface-container)]"
                >
                  cancel
                </button>
                <button
                  type="submit"
                  className="px-5 py-2 rounded-full text-sm font-medium text-white shadow-sm hover:opacity-90"
                  style={{ backgroundColor: habitColor }}
                >
                  save
                </button>
              </div>
            </div>
          </form>
        ) : (
          <form onSubmit={handleSaveSkip} className="px-5 pb-5 space-y-4">
            <div className="flex flex-wrap gap-1.5">
              {SKIP_EMOJI_CHIPS.map((emoji) => (
                <button
                  key={emoji}
                  type="button"
                  onClick={() => setReason((prev) => (prev ? `${prev} ${emoji}` : emoji))}
                  className="px-2.5 py-1 rounded-lg border border-[var(--m3-outline-variant)] bg-[var(--m3-surface)] hover:bg-[var(--m3-surface-container)] text-base"
                >
                  {emoji}
                </button>
              ))}
            </div>

            <div>
              <input
                type="text"
                maxLength={100}
                value={reason}
                onChange={(e) => setReason(e.target.value)}
                placeholder="Write something here..."
                className="w-full px-3.5 py-2.5 rounded-xl bg-[var(--m3-surface)] border border-[var(--m3-outline-variant)] focus:outline-none focus:border-[var(--m3-primary)] text-sm"
              />
              <div className="text-right text-[11px] text-[var(--m3-on-surface-variant)] mt-1">
                {reason.length}/100
              </div>
            </div>

            <div className="flex items-center justify-end gap-2">
              <button
                type="button"
                onClick={onClose}
                className="px-4 py-2 rounded-full text-sm font-medium text-[var(--m3-on-surface-variant)] hover:bg-[var(--m3-surface-container)]"
              >
                cancel
              </button>
              <button
                type="submit"
                className="px-5 py-2 rounded-full text-sm font-medium text-white shadow-sm hover:opacity-90"
                style={{ backgroundColor: habitColor }}
              >
                save
              </button>
            </div>
          </form>
        )}
      </div>
    </div>
  );
};
