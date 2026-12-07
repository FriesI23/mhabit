import React, { useMemo, useState } from 'react';
import { Check, CheckCheck, Eye, EyeOff, Minus, Settings } from 'lucide-react';
import { Habit, HabitRecord } from '../types/habit';
import { resolveHabitColor } from '../utils/colors';
import { getTodayStr } from '../utils/date';
import { evaluateRecord, HabitScoreSummary } from '../utils/scoring';

interface TodayViewProps {
  habits: Habit[];
  records: HabitRecord[];
  isDark: boolean;
  scoreMap: Map<string, HabitScoreSummary>;
  onQuickCheckIn: (habit: Habit, dateStr: string) => void;
  onOpenRecordDialog: (habit: Habit, dateStr: string) => void;
  onOpenHabitDetail: (habit: Habit) => void;
  onOpenSettings: () => void;
}

export const TodayView: React.FC<TodayViewProps> = ({
  habits,
  records,
  isDark,
  scoreMap,
  onQuickCheckIn,
  onOpenRecordDialog,
  onOpenHabitDetail,
  onOpenSettings,
}) => {
  const todayStr = getTodayStr();
  const [showAllToday, setShowAllToday] = useState(true);

  const todayRecordsMap = useMemo(() => {
    const map = new Map<string, HabitRecord>();
    for (const r of records) {
      if (r.recordDate === todayStr) {
        map.set(r.parentUuid, r);
      }
    }
    return map;
  }, [records, todayStr]);

  const activeHabits = useMemo(
    () => habits.filter((h) => h.status === 'activated'),
    [habits]
  );

  const pendingHabits = useMemo(
    () =>
      activeHabits.filter((h) => {
        const rec = todayRecordsMap.get(h.uuid);
        const evalState = evaluateRecord(h, rec);
        const isAuto = scoreMap.get(h.uuid)?.autoDates.has(todayStr) ?? false;
        return !isAuto && (evalState === 'unknown' || evalState === 'incomplete' || evalState === 'partial');
      }),
    [activeHabits, todayRecordsMap, scoreMap, todayStr]
  );

  const displayHabits = showAllToday ? activeHabits : pendingHabits;
  const allDone = activeHabits.length > 0 && pendingHabits.length === 0;

  return (
    <div className="flex flex-col h-full">
      <header className="sticky top-0 z-20 bg-[var(--m3-surface)]/95 backdrop-blur border-b border-[var(--m3-outline-variant)]/30">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 py-3 flex items-center justify-between">
          <div>
            <h1 className="text-xl font-semibold">Today</h1>
            <p className="text-xs text-[var(--m3-on-surface-variant)]">
              {pendingHabits.length === 0 && activeHabits.length > 0
                ? 'All habits completed for today!'
                : `${pendingHabits.length} remaining of ${activeHabits.length} active habits`}
            </p>
          </div>
          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setShowAllToday((v) => !v)}
              className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full text-xs font-medium bg-[var(--m3-surface-container)] hover:bg-[var(--m3-surface-container-high)]"
              title={showAllToday ? 'Show pending only' : 'Show all active habits'}
            >
              {showAllToday ? <Eye className="w-3.5 h-3.5" /> : <EyeOff className="w-3.5 h-3.5" />}
              {showAllToday ? 'All' : 'Pending'}
            </button>
            <button
              type="button"
              onClick={onOpenSettings}
              className="p-2 rounded-full hover:bg-[var(--m3-surface-container)] text-[var(--m3-on-surface-variant)]"
              title="Settings"
            >
              <Settings className="w-5 h-5" />
            </button>
          </div>
        </div>
      </header>

      <div className="flex-1 overflow-y-auto">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 py-5 pb-24 space-y-6">
          {allDone && !showAllToday ? (
            <div className="flex flex-col items-center justify-center py-16 text-center">
              <img
                src="/assets/today-done.svg"
                alt="You made it"
                className="w-56 h-56 object-contain mb-4"
              />
              <h2 className="text-xl font-bold tracking-wide text-[var(--m3-primary)]">
                YOU MADE IT
              </h2>
              <p className="text-sm text-[var(--m3-on-surface-variant)] mt-1">
                Every active habit for today has been checked in.
              </p>
            </div>
          ) : (
            <>
              {allDone && (
                <div className="rounded-2xl bg-[var(--m3-primary-container)]/45 px-4 py-3 flex items-center gap-3">
                  <CheckCheck className="w-5 h-5 text-[var(--m3-primary)] shrink-0" />
                  <span className="text-sm font-medium text-[var(--m3-on-primary-container)]">
                    YOU MADE IT — all habits checked in for today!
                  </span>
                </div>
              )}

              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                {displayHabits.map((habit) => {
                  const colorInfo = resolveHabitColor(
                    habit.colorType,
                    habit.customColor,
                    isDark
                  );
                  const summary = scoreMap.get(habit.uuid);
                  const score = summary?.currentScore ?? 0;
                  const daysSinceStart = Math.max(0, summary?.daysSinceStart ?? 0);
                  const rec = todayRecordsMap.get(habit.uuid);
                  const evalState = evaluateRecord(habit, rec);
                  const isDone = evalState === 'completed' || evalState === 'overfulfilled';
                  const isSkipped = evalState === 'skipped';

                  return (
                    <div
                      key={habit.uuid}
                      className="rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/35 p-4 flex flex-col justify-between gap-3 hover:shadow-md transition-shadow"
                    >
                      <div>
                        <div className="flex items-start justify-between gap-2">
                          <button
                            type="button"
                            onClick={() => onOpenHabitDetail(habit)}
                            className="text-left group flex-1 min-w-0 cursor-pointer"
                          >
                            <h3 className="text-base font-semibold truncate group-hover:underline">
                              {habit.name}
                            </h3>
                            <div className="text-lg font-medium mt-0.5 tabular-nums">
                              {score.toFixed(2)}
                            </div>
                          </button>

                          <button
                            type="button"
                            onClick={() => onQuickCheckIn(habit, todayStr)}
                            className="w-8 h-8 rounded-lg border-2 flex items-center justify-center transition-all cursor-pointer shrink-0"
                            style={{
                              borderColor: colorInfo.main,
                              backgroundColor: isDone ? colorInfo.container : 'transparent',
                              color: colorInfo.main,
                            }}
                            title={isDone ? 'Checked in (click to toggle)' : 'Check in today'}
                          >
                            {isDone ? (
                              <Check className="w-4 h-4 stroke-[2.8]" />
                            ) : isSkipped ? (
                              <Minus className="w-4 h-4 stroke-[2.8]" />
                            ) : null}
                          </button>
                        </div>

                        {/* Horizontal progress bar matching hero screenshot */}
                        <div className="w-full h-1.5 rounded-full bg-neutral-200 dark:bg-neutral-700/80 overflow-hidden mt-2">
                          <div
                            className="h-full rounded-full transition-all duration-300"
                            style={{
                              width: `${Math.min(100, Math.max(2, score))}%`,
                              backgroundColor: colorInfo.main,
                            }}
                          />
                        </div>

                        <p className="text-xs text-[var(--m3-on-surface-variant)] mt-2">
                          Kept it up for {daysSinceStart} days
                        </p>
                      </div>

                      {habit.desc && (
                        <p className="text-xs text-[var(--m3-on-surface)]/80 line-clamp-2 border-t border-[var(--m3-outline-variant)]/25 pt-2.5">
                          {habit.desc.replace(/^- \[[ x]\]\s*/gm, '• ')}
                        </p>
                      )}

                      <div className="flex items-center justify-between pt-1">
                        <span className="text-[11px] text-[var(--m3-on-surface-variant)]">
                          Goal: {habit.dailyGoal} {habit.dailyGoalUnit}
                        </span>
                        <div className="flex items-center gap-1.5">
                          <button
                            type="button"
                            onClick={() => onOpenRecordDialog(habit, todayStr)}
                            className="px-2.5 py-1 rounded-lg text-xs font-medium bg-[var(--m3-surface-container)] hover:bg-[var(--m3-surface-container-high)] cursor-pointer"
                            style={{ color: colorInfo.main }}
                          >
                            Done+
                          </button>
                          <button
                            type="button"
                            onClick={() => onOpenRecordDialog(habit, todayStr)}
                            className="px-2.5 py-1 rounded-lg text-xs font-medium bg-[var(--m3-surface-container)] hover:bg-[var(--m3-surface-container-high)] text-[var(--m3-on-surface-variant)] cursor-pointer"
                          >
                            Skip+
                          </button>
                        </div>
                      </div>
                    </div>
                  );
                })}
              </div>
            </>
          )}
        </div>
      </div>
    </div>
  );
};
