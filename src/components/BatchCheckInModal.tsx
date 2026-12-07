import React, { useMemo, useState } from 'react';
import {
  Check,
  CheckCheck,
  ChevronLeft,
  ChevronRight,
  Minus,
  X,
} from 'lucide-react';
import { Habit, HabitRecord } from '../types/habit';
import { resolveHabitColor } from '../utils/colors';
import { addDays, formatLongDate, getTodayStr } from '../utils/date';
import { HabitScoreSummary } from '../utils/scoring';
import { CircularScoreRing } from './CircularScoreRing';
import { RecordStatusCell } from './RecordStatusCell';

export type BatchActionType = 'skip' | 'done' | 'extra' | 'undo';

interface BatchCheckInModalProps {
  selectedHabits: Habit[];
  records: HabitRecord[];
  isDark: boolean;
  scoreMap: Map<string, HabitScoreSummary>;
  onApply: (
    habitIds: string[],
    dateStr: string,
    action: BatchActionType,
    reason: string
  ) => void;
  onClose: () => void;
}

const QUICK_CHIPS = ['☕', '🛌', '🍔', '💤', '📱', '🍹'];

export const BatchCheckInModal: React.FC<BatchCheckInModalProps> = ({
  selectedHabits,
  records,
  isDark,
  scoreMap,
  onApply,
  onClose,
}) => {
  const todayStr = getTodayStr();
  const [dateStr, setDateStr] = useState(todayStr);
  const [action, setAction] = useState<BatchActionType>('done');
  const [reason, setReason] = useState('');
  const [confirmOverwrite, setConfirmOverwrite] = useState(false);

  const recordByHabit = useMemo(() => {
    const map = new Map<string, HabitRecord>();
    for (const r of records) {
      if (r.recordDate === dateStr) {
        map.set(r.parentUuid, r);
      }
    }
    return map;
  }, [records, dateStr]);

  const overwriteCount = useMemo(
    () => selectedHabits.filter((h) => recordByHabit.has(h.uuid)).length,
    [selectedHabits, recordByHabit]
  );

  const handleSave = () => {
    if (overwriteCount > 0 && !confirmOverwrite) {
      setConfirmOverwrite(true);
      return;
    }
    onApply(
      selectedHabits.map((h) => h.uuid),
      dateStr,
      action,
      reason.trim()
    );
    onClose();
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 sm:p-4">
      <div className="w-full h-full sm:h-auto sm:max-h-[92vh] sm:max-w-lg sm:rounded-3xl bg-[var(--m3-surface)] border border-[var(--m3-outline-variant)]/40 shadow-2xl flex flex-col overflow-hidden">
        <div className="flex items-center gap-3 px-4 py-3.5 border-b border-[var(--m3-outline-variant)]/30">
          <button
            type="button"
            onClick={onClose}
            className="p-2 rounded-full hover:bg-[var(--m3-surface-container)]"
          >
            <X className="w-5 h-5" />
          </button>
          <h2 className="text-lg font-semibold">Batch Check-in</h2>
        </div>

        <div className="p-5 space-y-4 border-b border-[var(--m3-outline-variant)]/25">
          {/* Date Stepper */}
          <div className="flex items-center justify-between">
            <button
              type="button"
              onClick={() => {
                setDateStr((d) => addDays(d, -1));
                setConfirmOverwrite(false);
              }}
              className="w-9 h-9 rounded-full border border-[var(--m3-outline-variant)]/60 flex items-center justify-center hover:bg-[var(--m3-surface-container)]"
            >
              <ChevronLeft className="w-4 h-4" />
            </button>
            <span className="text-base font-medium">{formatLongDate(dateStr)}</span>
            <button
              type="button"
              disabled={dateStr >= todayStr}
              onClick={() => {
                setDateStr((d) => addDays(d, 1));
                setConfirmOverwrite(false);
              }}
              className="w-9 h-9 rounded-full border border-[var(--m3-outline-variant)]/60 flex items-center justify-center hover:bg-[var(--m3-surface-container)] disabled:opacity-30"
            >
              <ChevronRight className="w-4 h-4" />
            </button>
          </div>

          {/* Action Segmented Bar matching batch-checkin-01.png */}
          <div className="grid grid-cols-4 rounded-full border border-[var(--m3-outline-variant)] overflow-hidden">
            {(
              [
                ['skip', <Minus className="w-4 h-4" />, 'Skip'],
                ['done', <Check className="w-4 h-4" />, 'Completed'],
                ['extra', <CheckCheck className="w-4 h-4" />, 'Overfulfilled'],
                ['undo', <X className="w-4 h-4" />, 'Not completed'],
              ] as [BatchActionType, React.ReactNode, string][]
            ).map(([key, icon, title]) => (
              <button
                key={key}
                type="button"
                onClick={() => {
                  setAction(key);
                  setConfirmOverwrite(false);
                }}
                title={title}
                className={`py-2.5 flex items-center justify-center transition-colors border-r last:border-r-0 border-[var(--m3-outline-variant)]/40 cursor-pointer ${
                  action === key
                    ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] font-semibold'
                    : 'hover:bg-[var(--m3-surface-container)]'
                }`}
              >
                {icon}
              </button>
            ))}
          </div>

          {/* Emoji chips & optional note */}
          {action === 'skip' && (
            <div className="space-y-2.5">
              <div className="flex flex-wrap gap-2">
                {QUICK_CHIPS.map((emoji) => (
                  <button
                    key={emoji}
                    type="button"
                    onClick={() => setReason((p) => (p ? `${p} ${emoji}` : emoji))}
                    className="px-3 py-1 rounded-lg border border-[var(--m3-outline-variant)]/60 bg-[var(--m3-surface-container-low)] hover:bg-[var(--m3-surface-container)] text-base"
                  >
                    {emoji}
                  </button>
                ))}
              </div>
              <input
                type="text"
                maxLength={100}
                value={reason}
                onChange={(e) => setReason(e.target.value)}
                placeholder="Write something here..."
                className="w-full px-3 py-2 border-b border-[var(--m3-outline-variant)] bg-transparent text-sm focus:outline-none focus:border-[var(--m3-primary)]"
              />
            </div>
          )}

          {confirmOverwrite && (
            <div className="px-3.5 py-2.5 rounded-xl bg-amber-500/15 text-amber-700 dark:text-amber-300 text-xs font-medium">
              {overwriteCount} selected habit(s) already have a record on {dateStr}. Click Confirm Overwrite to replace them.
            </div>
          )}

          <div className="space-y-2">
            <button
              type="button"
              onClick={handleSave}
              className="w-full py-2.5 rounded-full bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] font-semibold text-sm hover:opacity-90 cursor-pointer"
            >
              {confirmOverwrite ? 'Confirm Overwrite & Save' : 'Save'}
            </button>
            <button
              type="button"
              onClick={() => {
                setAction('done');
                setReason('');
                setConfirmOverwrite(false);
              }}
              className="w-full py-1.5 text-xs font-medium text-[var(--m3-primary)] hover:underline cursor-pointer"
            >
              Reset
            </button>
          </div>
        </div>

        {/* Selected Habits Preview */}
        <div className="flex-1 overflow-y-auto px-5 py-3 space-y-2">
          <div className="text-xs font-medium text-[var(--m3-primary)] mb-2">
            {selectedHabits.length} Habits selected
          </div>
          {selectedHabits.map((h) => {
            const colorInfo = resolveHabitColor(h.colorType, h.customColor, isDark);
            const score = scoreMap.get(h.uuid)?.currentScore ?? 0;
            const rec = recordByHabit.get(h.uuid);

            return (
              <div
                key={h.uuid}
                className="flex items-center justify-between py-2 border-b border-[var(--m3-outline-variant)]/20"
              >
                <div className="flex items-center gap-3 min-w-0">
                  <CircularScoreRing score={score} color={colorInfo.main} size={32} strokeWidth={4} />
                  <span className="text-sm font-medium truncate" style={{ color: colorInfo.main }}>
                    {h.name}
                  </span>
                </div>
                <div className="w-16 shrink-0">
                  <RecordStatusCell
                    habit={h}
                    record={rec}
                    isAutoCompleted={false}
                    habitColor={colorInfo.main}
                    compact
                    onClick={() => {}}
                    onContextMenu={(e) => e.preventDefault()}
                  />
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
};
