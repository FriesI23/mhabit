import { Habit, HabitRecord } from '../types/habit';
import { addDays, diffDays, getTodayStr, getWeekStartStr, parseDateStr } from './date';

// Sigmoid parameters from Table Habit Design:-Habit-Score.md & habit_group_curve_demo.py
const SIGMOID_K = 0.4;
const SIGMOID_X0 = 0;

function intervalTrans(x: number, a1: number, a2: number, b1: number, b2: number): number {
  if (a2 === a1) return b1;
  return ((b2 - b1) * (x - a1)) / (a2 - a1) + b1;
}

function rawSigmoid(x: number, days: number): number {
  const mappedX = intervalTrans(x, 0, days, -10, 10);
  return 1 / (1 + Math.exp(-SIGMOID_K * (mappedX - SIGMOID_X0)));
}

export function growCurve(days: number, x: number): number {
  const safeDays = Math.max(1, days);
  const clampedX = Math.max(0, Math.min(safeDays, x));
  const y0 = rawSigmoid(0, safeDays);
  const y1 = rawSigmoid(safeDays, safeDays);
  const raw = rawSigmoid(clampedX, safeDays);
  const score = intervalTrans(raw, y0, y1, 0, 100);
  return Math.max(0, Math.min(100, score));
}

export function inverseGrowCurve(days: number, score: number): number {
  const safeDays = Math.max(1, days);
  if (score <= 0) return 0;
  if (score >= 100) return safeDays;

  const y0 = rawSigmoid(0, safeDays);
  const y1 = rawSigmoid(safeDays, safeDays);
  const mappedY = intervalTrans(score, 0, 100, y0, y1);
  const clampedY = Math.max(1e-9, Math.min(1 - 1e-9, mappedY));
  const X = SIGMOID_X0 - (1 / SIGMOID_K) * Math.log(1 / clampedY - 1);
  const x = safeDays * ((X + 10) / 20);
  return Math.max(0, Math.min(safeDays, x));
}

export type DayCheckEvaluation =
  | 'completed'
  | 'overfulfilled'
  | 'partial'
  | 'incomplete'
  | 'skipped'
  | 'auto'
  | 'unknown';

export function evaluateRecord(habit: Habit, record: HabitRecord | undefined): DayCheckEvaluation {
  if (!record) return 'unknown';
  if (record.status === 'skip') return 'skipped';
  if (record.status === 'undo') return 'incomplete';

  // status === 'done'
  if (habit.type === 'positive') {
    if (record.value <= 0) return 'incomplete';
    if (record.value < habit.dailyGoal) return 'partial';
    if (
      (habit.dailyGoalExtra && record.value > habit.dailyGoal) ||
      record.value > habit.dailyGoal
    ) {
      return 'overfulfilled';
    }
    return 'completed';
  } else {
    // Negative habit: <= dailyGoal is completed (kept below threshold)
    if (record.value <= habit.dailyGoal) return 'completed';
    return 'incomplete';
  }
}

export function isRecordFulfilled(habit: Habit, record: HabitRecord | undefined): boolean {
  const evalResult = evaluateRecord(habit, record);
  return evalResult === 'completed' || evalResult === 'overfulfilled';
}

/**
 * Computes auto-completed dates for non-daily frequency habits
 * (weekly X/week, monthly X/month, custom X/Y days).
 */
export function computeAutoCompletedDates(
  habit: Habit,
  recordsByDate: Map<string, HabitRecord>,
  endDateStr: string,
  firstDayOfWeek: 0 | 1 | 6
): Set<string> {
  const autoDates = new Set<string>();
  if (habit.freqType === 'daily') return autoDates;

  const totalDays = diffDays(habit.startDate, endDateStr);
  if (totalDays < 0) return autoDates;

  if (habit.freqType === 'weekly') {
    const weekGroups = new Map<string, string[]>();
    for (let i = 0; i <= totalDays; i++) {
      const dStr = addDays(habit.startDate, i);
      const wk = getWeekStartStr(dStr, firstDayOfWeek);
      const arr = weekGroups.get(wk) ?? [];
      arr.push(dStr);
      weekGroups.set(wk, arr);
    }
    for (const dates of weekGroups.values()) {
      let fulfilled = 0;
      for (const d of dates) {
        if (isRecordFulfilled(habit, recordsByDate.get(d))) fulfilled++;
      }
      if (fulfilled >= habit.freqValue) {
        for (const d of dates) {
          if (!recordsByDate.has(d)) autoDates.add(d);
        }
      }
    }
  } else if (habit.freqType === 'monthly') {
    const monthGroups = new Map<string, string[]>();
    for (let i = 0; i <= totalDays; i++) {
      const dStr = addDays(habit.startDate, i);
      const mk = dStr.slice(0, 7);
      const arr = monthGroups.get(mk) ?? [];
      arr.push(dStr);
      monthGroups.set(mk, arr);
    }
    for (const dates of monthGroups.values()) {
      let fulfilled = 0;
      for (const d of dates) {
        if (isRecordFulfilled(habit, recordsByDate.get(d))) fulfilled++;
      }
      if (fulfilled >= habit.freqValue) {
        for (const d of dates) {
          if (!recordsByDate.has(d)) autoDates.add(d);
        }
      }
    }
  } else if (habit.freqType === 'custom') {
    const windowSize = Math.max(1, habit.freqDays);
    const reqFreq = Math.max(1, habit.freqValue);
    // Sliding window check: if any window containing date d has >= reqFreq fulfilled records
    const allDates: string[] = [];
    for (let i = 0; i <= totalDays; i++) {
      allDates.push(addDays(habit.startDate, i));
    }
    const fulfilledFlags = allDates.map((d) =>
      isRecordFulfilled(habit, recordsByDate.get(d)) ? 1 : 0
    );
    const prefix = new Array(fulfilledFlags.length + 1).fill(0);
    for (let i = 0; i < fulfilledFlags.length; i++) {
      prefix[i + 1] = prefix[i] + fulfilledFlags[i];
    }

    const covered = new Array(allDates.length).fill(false);
    for (let start = 0; start < allDates.length; start++) {
      const end = Math.min(allDates.length - 1, start + windowSize - 1);
      const count = prefix[end + 1] - prefix[start];
      if (count >= reqFreq) {
        for (let k = start; k <= end; k++) {
          covered[k] = true;
        }
      }
    }
    for (let i = 0; i < allDates.length; i++) {
      if (covered[i] && !recordsByDate.has(allDates[i])) {
        autoDates.add(allDates[i]);
      }
    }
  }

  return autoDates;
}

export interface ScorePoint {
  date: string;
  score: number;
}

export interface HabitScoreSummary {
  currentScore: number;
  timeline: ScorePoint[];
  autoDates: Set<string>;
  daysSinceStart: number;
  recordsCount: number;
  streakDays: number;
}

export function calculateHabitScoreSummary(
  habit: Habit,
  habitRecords: HabitRecord[],
  firstDayOfWeek: 0 | 1 | 6 = 1,
  untilDateStr?: string
): HabitScoreSummary {
  const todayStr = untilDateStr || getTodayStr();
  const recordsByDate = new Map<string, HabitRecord>();
  for (const r of habitRecords) {
    recordsByDate.set(r.recordDate, r);
  }

  const autoDates = computeAutoCompletedDates(habit, recordsByDate, todayStr, firstDayOfWeek);
  const totalDays = diffDays(habit.startDate, todayStr);

  if (totalDays < 0) {
    return {
      currentScore: 0,
      timeline: [],
      autoDates,
      daysSinceStart: totalDays,
      recordsCount: habitRecords.length,
      streakDays: 0,
    };
  }

  const targetDays = Math.max(1, habit.targetDays);
  const timeline: ScorePoint[] = [];
  let daysProgress = 0;
  let score = 0;
  let streakDays = 0;

  for (let i = 0; i <= totalDays; i++) {
    const dStr = addDays(habit.startDate, i);
    const rec = recordsByDate.get(dStr);
    const isToday = dStr === todayStr;

    if (!rec) {
      if (autoDates.has(dStr)) {
        // Excused by frequency rule — preserve score
        streakDays++;
      } else if (!isToday) {
        // Past unlogged day = incomplete deduction
        const maxPenalty = 100 / targetDays;
        score = Math.max(0, score - maxPenalty);
        daysProgress = inverseGrowCurve(targetDays, score);
        streakDays = 0;
      }
      // If it's today and unlogged yet, don't penalize until day ends or user logs
    } else if (rec.status === 'skip') {
      // Skipped — no deduction, streak preserved
    } else if (rec.status === 'undo') {
      const maxPenalty = 100 / targetDays;
      score = Math.max(0, score - maxPenalty);
      daysProgress = inverseGrowCurve(targetDays, score);
      streakDays = 0;
    } else if (rec.status === 'done') {
      if (habit.type === 'positive') {
        if (rec.value >= habit.dailyGoal) {
          let step = 1;
          if (habit.dailyGoalExtra && habit.dailyGoalExtra > habit.dailyGoal) {
            const extraRatio = Math.min(
              1,
              Math.max(0, (rec.value - habit.dailyGoal) / (habit.dailyGoalExtra - habit.dailyGoal))
            );
            step = 1 + 0.5 * extraRatio;
          } else if (rec.value > habit.dailyGoal) {
            step = 1.25;
          }
          daysProgress = Math.min(targetDays, daysProgress + step);
          score = growCurve(targetDays, daysProgress);
          streakDays++;
        } else if (rec.value > 0) {
          // Partial completion: reduction between 50% and 100% of daily penalty
          const ratio = Math.max(0, Math.min(1, rec.value / habit.dailyGoal));
          const penalty = (100 / targetDays) * (1 - 0.5 * ratio);
          score = Math.max(0, score - penalty);
          daysProgress = inverseGrowCurve(targetDays, score);
          streakDays = 0;
        } else {
          const maxPenalty = 100 / targetDays;
          score = Math.max(0, score - maxPenalty);
          daysProgress = inverseGrowCurve(targetDays, score);
          streakDays = 0;
        }
      } else {
        // Negative habit
        if (rec.value <= habit.dailyGoal) {
          daysProgress = Math.min(targetDays, daysProgress + 1);
          score = growCurve(targetDays, daysProgress);
          streakDays++;
        } else {
          const maxLimit =
            habit.dailyGoalExtra && habit.dailyGoalExtra > habit.dailyGoal
              ? habit.dailyGoalExtra
              : habit.dailyGoal + Math.max(1, habit.dailyGoal || 1);
          const ratio = Math.min(
            1,
            Math.max(0, (rec.value - habit.dailyGoal) / (maxLimit - habit.dailyGoal))
          );
          const penalty = (100 / targetDays) * (0.5 + 0.5 * ratio);
          score = Math.max(0, score - penalty);
          daysProgress = inverseGrowCurve(targetDays, score);
          streakDays = 0;
        }
      }
    }

    timeline.push({ date: dStr, score: Number(score.toFixed(2)) });
  }

  return {
    currentScore: Number(score.toFixed(2)),
    timeline,
    autoDates,
    daysSinceStart: totalDays + 1,
    recordsCount: habitRecords.length,
    streakDays,
  };
}

export function formatFrequencyLabel(habit: Habit): string {
  switch (habit.freqType) {
    case 'daily':
      return 'Daily';
    case 'weekly':
      return habit.freqValue === 1 ? 'Per week' : `At least ${habit.freqValue} times per week`;
    case 'monthly':
      return habit.freqValue === 1 ? 'Per month' : `At least ${habit.freqValue} times per month`;
    case 'custom':
      return habit.freqValue === 1
        ? `In every ${habit.freqDays} days`
        : `At least ${habit.freqValue} times in every ${habit.freqDays} days`;
  }
}

export function formatCompactNumber(val: number): string {
  if (Math.abs(val) >= 100000) {
    return `${(val / 1000).toFixed(0)}K`;
  }
  if (Math.abs(val) >= 1000) {
    return `${(val / 1000).toFixed(2).replace(/\.?0+$/, '')}K`;
  }
  if (Number.isInteger(val)) return String(val);
  return Number(val.toFixed(2)).toString();
}
