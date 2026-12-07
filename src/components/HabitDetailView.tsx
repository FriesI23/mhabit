import React, { useMemo, useState } from 'react';
import {
  Archive,
  ArchiveRestore,
  ArrowLeft,
  CalendarCheck2,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  ChevronUp,
  Copy,
  Download,
  MoreVertical,
  Pencil,
  Trash2,
} from 'lucide-react';
import { Habit, HabitGroup, HabitRecord } from '../types/habit';
import { hexWithAlpha, resolveHabitColor } from '../utils/colors';
import {
  addDays,
  formatDateTime,
  formatReadableDate,
  getTodayStr,
  getWeekStartStr,
  parseDateStr,
} from '../utils/date';
import {
  evaluateRecord,
  formatCompactNumber,
  formatFrequencyLabel,
  HabitScoreSummary,
} from '../utils/scoring';
import { CircularScoreRing } from './CircularScoreRing';

interface HabitDetailViewProps {
  habit: Habit;
  records: HabitRecord[];
  groups: HabitGroup[];
  firstDayOfWeek: 0 | 1 | 6;
  isDark: boolean;
  scoreSummary: HabitScoreSummary;
  onBack: () => void;
  onEdit: () => void;
  onClone: () => void;
  onArchiveToggle: () => void;
  onExport: () => void;
  onDelete: () => void;
  onOpenRecordDialog: (habit: Habit, dateStr: string) => void;
}

type ScoreChartPeriod = 'day' | 'week' | 'month' | 'year';
type FreqChartPeriod = 'week' | 'month' | 'year';

export const HabitDetailView: React.FC<HabitDetailViewProps> = ({
  habit,
  records,
  groups,
  firstDayOfWeek,
  isDark,
  scoreSummary,
  onBack,
  onEdit,
  onClone,
  onArchiveToggle,
  onExport,
  onDelete,
  onOpenRecordDialog,
}) => {
  const todayStr = getTodayStr();
  const colorInfo = resolveHabitColor(habit.colorType, habit.customColor, isDark);
  const group = groups.find((g) => g.uuid === habit.groupId);

  const [showMenu, setShowMenu] = useState(false);
  const [heatmapCheckInMode, setHeatmapCheckInMode] = useState(false);
  const [heatmapHover, setHeatmapHover] = useState<{ date: string; text: string } | null>(null);
  const [scorePeriod, setScorePeriod] = useState<ScoreChartPeriod>('week');
  const [scoreHoverIdx, setScoreHoverIdx] = useState<number | null>(null);
  const [freqPeriod, setFreqPeriod] = useState<FreqChartPeriod>('month');
  const [freqPageOffset, setFreqPageOffset] = useState(0);
  const [showHistoryChart, setShowHistoryChart] = useState(true);

  const recordByDate = useMemo(() => {
    const map = new Map<string, HabitRecord>();
    for (const r of records) {
      map.set(r.recordDate, r);
    }
    return map;
  }, [records]);

  // Heatmap grid: last 20 weeks ending on today's week
  const heatmapData = useMemo(() => {
    const weeks = 20;
    const todayWeekStart = getWeekStartStr(todayStr, firstDayOfWeek);
    const gridStart = addDays(todayWeekStart, -(weeks - 1) * 7);

    const columns: {
      dates: string[];
      monthLabel?: string;
    }[] = [];

    let lastMonth = '';
    for (let w = 0; w < weeks; w++) {
      const colDates: string[] = [];
      let monthLabel: string | undefined;
      for (let d = 0; d < 7; d++) {
        const dStr = addDays(gridStart, w * 7 + d);
        colDates.push(dStr);
        if (d === 0) {
          const dt = parseDateStr(dStr);
          const m = dt.toLocaleDateString('en-US', { month: 'short' });
          if (m !== lastMonth) {
            monthLabel = m;
            lastMonth = m;
          }
        }
      }
      columns.push({ dates: colDates, monthLabel });
    }

    const weekdayLabels: string[] = [];
    for (let d = 0; d < 7; d++) {
      const dt = parseDateStr(addDays(todayWeekStart, d));
      weekdayLabels.push(dt.toLocaleDateString('en-US', { weekday: 'narrow' }));
    }

    return { columns, weekdayLabels };
  }, [todayStr, firstDayOfWeek]);

  // Score chart aggregated series
  const scoreSeries = useMemo(() => {
    const tl = scoreSummary.timeline;
    if (tl.length === 0) return [{ label: todayStr.slice(5), fullDate: todayStr, score: 0 }];

    if (scorePeriod === 'day') {
      return tl.slice(-14).map((p) => ({
        label: p.date.slice(5),
        fullDate: p.date,
        score: p.score,
      }));
    }

    const buckets = new Map<string, { label: string; fullDate: string; score: number }>();
    for (const p of tl) {
      let key = p.date;
      let label = p.date;
      if (scorePeriod === 'week') {
        key = getWeekStartStr(p.date, firstDayOfWeek);
        label = key.slice(5);
      } else if (scorePeriod === 'month') {
        key = p.date.slice(0, 7);
        const dt = parseDateStr(`${key}-01`);
        label = dt.toLocaleDateString('en-US', { month: 'short', year: '2-digit' });
      } else if (scorePeriod === 'year') {
        key = p.date.slice(0, 4);
        label = key;
      }
      buckets.set(key, { label, fullDate: p.date, score: p.score });
    }
    return Array.from(buckets.values()).slice(-10);
  }, [scoreSummary.timeline, scorePeriod, firstDayOfWeek, todayStr]);

  // Frequency & History bar chart buckets
  const freqBuckets = useMemo(() => {
    const bucketCount = 6;
    const result: {
      key: string;
      label: string;
      subLabel?: string;
      completed: number;
      overfulfilled: number;
      partial: number;
      skipped: number;
      totalValue: number;
    }[] = [];

    const now = parseDateStr(todayStr);

    if (freqPeriod === 'week') {
      const currentWeekStart = getWeekStartStr(todayStr, firstDayOfWeek);
      for (let i = bucketCount - 1; i >= 0; i--) {
        const offsetWeeks = i - freqPageOffset * bucketCount;
        const wkStart = addDays(currentWeekStart, -offsetWeeks * 7);
        const wkEnd = addDays(wkStart, 6);
        let completed = 0;
        let overfulfilled = 0;
        let partial = 0;
        let skipped = 0;
        let totalValue = 0;

        for (let d = 0; d < 7; d++) {
          const dStr = addDays(wkStart, d);
          const rec = recordByDate.get(dStr);
          if (!rec) continue;
          const ev = evaluateRecord(habit, rec);
          if (ev === 'completed') completed++;
          else if (ev === 'overfulfilled') overfulfilled++;
          else if (ev === 'partial') partial++;
          else if (ev === 'skipped') skipped++;
          if (rec.status === 'done') totalValue += rec.value;
        }
        result.push({
          key: wkStart,
          label: wkStart.slice(5),
          subLabel: wkEnd.slice(5),
          completed,
          overfulfilled,
          partial,
          skipped,
          totalValue,
        });
      }
    } else if (freqPeriod === 'month') {
      for (let i = bucketCount - 1; i >= 0; i--) {
        const dt = new Date(now.getFullYear(), now.getMonth() - i + freqPageOffset * bucketCount, 1);
        const ym = `${dt.getFullYear()}-${String(dt.getMonth() + 1).padStart(2, '0')}`;
        let completed = 0;
        let overfulfilled = 0;
        let partial = 0;
        let skipped = 0;
        let totalValue = 0;

        for (const r of records) {
          if (!r.recordDate.startsWith(ym)) continue;
          const ev = evaluateRecord(habit, r);
          if (ev === 'completed') completed++;
          else if (ev === 'overfulfilled') overfulfilled++;
          else if (ev === 'partial') partial++;
          else if (ev === 'skipped') skipped++;
          if (r.status === 'done') totalValue += r.value;
        }
        result.push({
          key: ym,
          label: dt.toLocaleDateString('en-US', { month: 'short' }),
          subLabel: i === bucketCount - 1 || dt.getMonth() === 0 ? String(dt.getFullYear()) : undefined,
          completed,
          overfulfilled,
          partial,
          skipped,
          totalValue,
        });
      }
    } else {
      for (let i = bucketCount - 1; i >= 0; i--) {
        const yr = String(now.getFullYear() - i + freqPageOffset * bucketCount);
        let completed = 0;
        let overfulfilled = 0;
        let partial = 0;
        let skipped = 0;
        let totalValue = 0;

        for (const r of records) {
          if (!r.recordDate.startsWith(yr)) continue;
          const ev = evaluateRecord(habit, r);
          if (ev === 'completed') completed++;
          else if (ev === 'overfulfilled') overfulfilled++;
          else if (ev === 'partial') partial++;
          else if (ev === 'skipped') skipped++;
          if (r.status === 'done') totalValue += r.value;
        }
        result.push({
          key: yr,
          label: yr,
          completed,
          overfulfilled,
          partial,
          skipped,
          totalValue,
        });
      }
    }

    return result;
  }, [freqPeriod, freqPageOffset, todayStr, firstDayOfWeek, recordByDate, habit, records]);

  const maxFreqBar = Math.max(
    1,
    ...freqBuckets.flatMap((b) => [b.completed, b.overfulfilled, b.partial, b.skipped])
  );
  const maxHistoryBar = Math.max(1, ...freqBuckets.map((b) => b.totalValue));

  const getHeatmapCellColor = (dStr: string): string => {
    if (dStr > todayStr) return 'transparent';
    const rec = recordByDate.get(dStr);
    const isAuto = scoreSummary.autoDates.has(dStr);

    if (!rec) {
      if (isAuto) return hexWithAlpha(colorInfo.main, 0.28);
      return isDark ? 'rgba(255,255,255,0.06)' : 'rgba(0,0,0,0.06)';
    }

    const ev = evaluateRecord(habit, rec);
    if (ev === 'overfulfilled') return colorInfo.main;
    if (ev === 'completed') return hexWithAlpha(colorInfo.main, 0.78);
    if (ev === 'partial') return hexWithAlpha(colorInfo.main, 0.45);
    if (ev === 'skipped') return hexWithAlpha(colorInfo.main, 0.22);
    return isDark ? 'rgba(255,255,255,0.08)' : 'rgba(0,0,0,0.08)';
  };

  const renderMemoLines = (text: string) => {
    if (!text.trim()) {
      return (
        <p className="text-sm text-[var(--m3-on-surface-variant)] italic">
          No memo added.
        </p>
      );
    }
    return text.split('\n').map((line, i) => {
      const checkedMatch = line.match(/^\s*-\s*\[x\]\s*(.*)$/i);
      const uncheckedMatch = line.match(/^\s*-\s*\[\s?\]\s*(.*)$/);
      if (checkedMatch) {
        return (
          <div key={i} className="flex items-center gap-2 text-sm py-0.5">
            <span
              className="w-4 h-4 rounded flex items-center justify-center text-white text-[11px]"
              style={{ backgroundColor: colorInfo.main }}
            >
              ✓
            </span>
            <span className="line-through opacity-75">{checkedMatch[1]}</span>
          </div>
        );
      }
      if (uncheckedMatch) {
        return (
          <div key={i} className="flex items-center gap-2 text-sm py-0.5">
            <span
              className="w-4 h-4 rounded border-2 inline-block"
              style={{ borderColor: colorInfo.main }}
            />
            <span>{uncheckedMatch[1]}</span>
          </div>
        );
      }
      return (
        <p key={i} className="text-sm leading-relaxed">
          {line}
        </p>
      );
    });
  };

  return (
    <div className="flex flex-col h-full">
      {/* Top AppBar */}
      <header className="sticky top-0 z-30 bg-[var(--m3-surface)]/95 backdrop-blur border-b border-[var(--m3-outline-variant)]/30">
        <div className="max-w-4xl mx-auto px-3 sm:px-5 py-3 flex items-center justify-between gap-3">
          <div className="flex items-center gap-2 min-w-0">
            <button
              type="button"
              onClick={onBack}
              className="p-2 rounded-full hover:bg-[var(--m3-surface-container)] cursor-pointer"
              style={{ color: colorInfo.main }}
              title="Back"
            >
              <ArrowLeft className="w-5 h-5" />
            </button>
            <h1
              className="text-xl font-semibold truncate"
              style={{ color: colorInfo.main }}
            >
              {habit.name}
            </h1>
          </div>

          <div className="flex items-center gap-1 shrink-0">
            <button
              type="button"
              onClick={onEdit}
              className="p-2 rounded-full hover:bg-[var(--m3-surface-container)] cursor-pointer"
              style={{ color: colorInfo.main }}
              title="Edit"
            >
              <Pencil className="w-5 h-5" />
            </button>

            <div className="relative">
              <button
                type="button"
                onClick={() => setShowMenu((v) => !v)}
                className="p-2 rounded-full hover:bg-[var(--m3-surface-container)] cursor-pointer"
                style={{ color: colorInfo.main }}
                title="More actions"
              >
                <MoreVertical className="w-5 h-5" />
              </button>
              {showMenu && (
                <>
                  <div className="fixed inset-0 z-40" onClick={() => setShowMenu(false)} />
                  <div className="absolute right-0 mt-1 w-48 rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/40 shadow-xl py-1.5 z-50 text-sm">
                    <button
                      type="button"
                      onClick={() => {
                        setShowMenu(false);
                        onArchiveToggle();
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-[var(--m3-surface-container)] flex items-center gap-3"
                    >
                      {habit.status === 'archived' ? (
                        <>
                          <ArchiveRestore className="w-4 h-4" />
                          <span>Unarchive</span>
                        </>
                      ) : (
                        <>
                          <Archive className="w-4 h-4" />
                          <span>Archive</span>
                        </>
                      )}
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        setShowMenu(false);
                        onClone();
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-[var(--m3-surface-container)] flex items-center gap-3"
                    >
                      <Copy className="w-4 h-4" />
                      <span>Template</span>
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        setShowMenu(false);
                        onExport();
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-[var(--m3-surface-container)] flex items-center gap-3"
                    >
                      <Download className="w-4 h-4" />
                      <span>Export</span>
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        setShowMenu(false);
                        onDelete();
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-red-500/10 text-red-500 flex items-center gap-3"
                    >
                      <Trash2 className="w-4 h-4" />
                      <span>Delete</span>
                    </button>
                  </div>
                </>
              )}
            </div>
          </div>
        </div>
      </header>

      <div className="flex-1 overflow-y-auto">
        <div className="max-w-4xl mx-auto px-4 sm:px-6 py-5 pb-28 space-y-6">
          {/* Summary */}
          <section className="flex items-center gap-4">
            <CircularScoreRing
              score={scoreSummary.currentScore}
              color={colorInfo.main}
              size={54}
              strokeWidth={7}
            />
            <div>
              <h2 className="text-base font-semibold">Summary</h2>
              <p className="text-sm text-[var(--m3-on-surface-variant)]">
                {scoreSummary.daysSinceStart > 0
                  ? `Current grade is ${scoreSummary.currentScore.toFixed(
                      2
                    )}, and it has been ${scoreSummary.daysSinceStart} days since the start.`
                  : scoreSummary.daysSinceStart === 0
                  ? 'Starts today.'
                  : `Starts in ${Math.abs(scoreSummary.daysSinceStart)} days.`}
              </p>
            </div>
          </section>

          {/* Heatmap Calendar */}
          <section className="rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/30 p-4 space-y-3">
            <div className="flex flex-wrap items-center justify-between gap-2 text-[11px] text-[var(--m3-on-surface-variant)]">
              <div className="font-medium">
                {heatmapCheckInMode ? (
                  <span style={{ color: colorInfo.main }}>
                    Check-in mode active — click any day square to record
                  </span>
                ) : (
                  heatmapHover ? (
                    <span>
                      {heatmapHover.date}: <strong>{heatmapHover.text}</strong>
                    </span>
                  ) : (
                    <span>Click any square to check in</span>
                  )
                )}
              </div>
              <div className="flex items-center gap-1">
                <span>{habit.type === 'negative' ? 'SUBSTANDARD' : 'INCOMPLETE'}</span>
                {[0.12, 0.35, 0.6, 0.8, 1].map((op, i) => (
                  <span
                    key={i}
                    className="w-3 h-3 rounded-[3px]"
                    style={{ backgroundColor: hexWithAlpha(colorInfo.main, op) }}
                  />
                ))}
                <span>{habit.type === 'negative' ? 'IMPECCABLE' : 'OVERFULFILLED'}</span>
              </div>
            </div>

            <div className="overflow-x-auto pb-1">
              <div className="inline-flex items-start gap-1.5 min-w-full justify-between">
                <div className="flex gap-1">
                  {heatmapData.columns.map((col, wIdx) => (
                    <div key={wIdx} className="flex flex-col gap-1">
                      {col.dates.map((dStr) => {
                        const isFuture = dStr > todayStr;
                        const rec = recordByDate.get(dStr);
                        const ev = evaluateRecord(habit, rec);
                        const statusText = rec
                          ? rec.status === 'skip'
                            ? `Skipped${rec.reason ? ` (${rec.reason})` : ''}`
                            : `${rec.value} ${habit.dailyGoalUnit} (${ev})`
                          : scoreSummary.autoDates.has(dStr)
                          ? 'Auto-completed'
                          : 'No record';

                        return (
                          <button
                            key={dStr}
                            type="button"
                            disabled={isFuture}
                            onClick={() => !isFuture && onOpenRecordDialog(habit, dStr)}
                            onMouseEnter={() =>
                              !isFuture && setHeatmapHover({ date: dStr, text: statusText })
                            }
                            onMouseLeave={() => setHeatmapHover(null)}
                            className={`w-4 h-4 sm:w-[18px] sm:h-[18px] rounded-[4px] transition-transform ${
                              isFuture
                                ? 'cursor-default'
                                : 'hover:scale-110 hover:ring-2 hover:ring-offset-1 cursor-pointer'
                            } ${dStr === todayStr ? 'ring-1 ring-[var(--m3-primary)]' : ''}`}
                            style={{
                              backgroundColor: getHeatmapCellColor(dStr),
                            }}
                            title={`${dStr}: ${statusText}`}
                          />
                        );
                      })}
                      <span className="h-4 text-[10px] text-[var(--m3-on-surface-variant)] leading-4">
                        {col.monthLabel ?? ''}
                      </span>
                    </div>
                  ))}
                </div>

                {/* Weekday labels on right */}
                <div className="flex flex-col gap-1 pl-1 text-[10px] text-[var(--m3-on-surface-variant)] select-none">
                  {heatmapData.weekdayLabels.map((lbl, idx) => (
                    <span
                      key={idx}
                      className="h-4 sm:h-[18px] flex items-center justify-center"
                    >
                      {lbl}
                    </span>
                  ))}
                </div>
              </div>
            </div>

            {/* 3 Quick Stats */}
            <div className="grid grid-cols-3 gap-2 pt-3 border-t border-[var(--m3-outline-variant)]/25 text-center">
              <div>
                <div className="text-xs text-[var(--m3-on-surface-variant)]">
                  {habit.type === 'negative' ? 'Threshold' : 'Goal'}
                </div>
                <div className="text-lg font-semibold mt-0.5">
                  {habit.dailyGoal}{' '}
                  <span className="text-xs font-normal text-[var(--m3-on-surface-variant)]">
                    {habit.dailyGoalUnit}
                  </span>
                </div>
              </div>
              <div>
                <div className="text-xs text-[var(--m3-on-surface-variant)]">Days</div>
                <div className="text-lg font-semibold mt-0.5">{habit.targetDays}d</div>
              </div>
              <div>
                <div className="text-xs text-[var(--m3-on-surface-variant)]">Records</div>
                <div className="text-lg font-semibold mt-0.5">{scoreSummary.recordsCount}</div>
              </div>
            </div>
          </section>

          {/* Score Growth Chart */}
          <section className="rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/30 p-4 space-y-3">
            <div className="flex items-center justify-between">
              <h3 className="text-base font-semibold">Score</h3>
              <div className="flex items-center gap-1 bg-[var(--m3-surface-container)] rounded-full p-0.5 text-xs">
                {(['day', 'week', 'month', 'year'] as ScoreChartPeriod[]).map((p) => (
                  <button
                    key={p}
                    type="button"
                    onClick={() => setScorePeriod(p)}
                    className={`px-2.5 py-1 rounded-full capitalize transition-colors ${
                      scorePeriod === p
                        ? 'bg-[var(--m3-surface)] shadow-sm font-medium'
                        : 'text-[var(--m3-on-surface-variant)]'
                    }`}
                  >
                    {p}
                  </button>
                ))}
              </div>
            </div>

            <div className="relative h-48 w-full">
              <svg viewBox="0 0 600 180" className="w-full h-full overflow-visible">
                {[0, 20, 40, 60, 80, 100].map((val) => {
                  const y = 150 - (val / 100) * 130;
                  return (
                    <g key={val}>
                      <line
                        x1="36"
                        y1={y}
                        x2="585"
                        y2={y}
                        stroke="currentColor"
                        strokeDasharray="4 4"
                        className="text-neutral-300 dark:text-neutral-700"
                      />
                      <text
                        x="28"
                        y={y + 4}
                        textAnchor="end"
                        className="fill-[var(--m3-on-surface-variant)] text-[10px]"
                      >
                        {val}
                      </text>
                    </g>
                  );
                })}

                {scoreSeries.length > 1 && (
                  <polyline
                    fill="none"
                    stroke={colorInfo.main}
                    strokeWidth="2.5"
                    strokeLinejoin="round"
                    strokeLinecap="round"
                    points={scoreSeries
                      .map((pt, idx) => {
                        const x =
                          48 + (idx / (scoreSeries.length - 1)) * (575 - 48);
                        const y = 150 - (pt.score / 100) * 130;
                        return `${x},${y}`;
                      })
                      .join(' ')}
                  />
                )}

                {scoreSeries.map((pt, idx) => {
                  const x =
                    scoreSeries.length === 1
                      ? 300
                      : 48 + (idx / (scoreSeries.length - 1)) * (575 - 48);
                  const y = 150 - (pt.score / 100) * 130;
                  const isHovered = scoreHoverIdx === idx;
                  return (
                    <g
                      key={idx}
                      onMouseEnter={() => setScoreHoverIdx(idx)}
                      onMouseLeave={() => setScoreHoverIdx(null)}
                      className="cursor-pointer"
                    >
                      <circle
                        cx={x}
                        cy={y}
                        r={isHovered ? 6 : 4.5}
                        fill="var(--m3-surface)"
                        stroke={colorInfo.main}
                        strokeWidth="2.5"
                      />
                      <text
                        x={x}
                        y="170"
                        textAnchor="middle"
                        className="fill-[var(--m3-on-surface-variant)] text-[10px]"
                      >
                        {pt.label}
                      </text>
                      {isHovered && (
                        <g>
                          <rect
                            x={Math.min(510, Math.max(40, x - 38))}
                            y={Math.max(0, y - 32)}
                            width="76"
                            height="22"
                            rx="6"
                            fill={colorInfo.main}
                          />
                          <text
                            x={Math.min(548, Math.max(78, x))}
                            y={Math.max(15, y - 17)}
                            textAnchor="middle"
                            fill="#fff"
                            className="text-[11px] font-semibold"
                          >
                            {pt.score.toFixed(1)}
                          </text>
                        </g>
                      )}
                    </g>
                  );
                })}
              </svg>
            </div>
          </section>

          {/* Frequency & History Bar Charts */}
          <section className="rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/30 p-4 space-y-4">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <h3 className="text-base font-semibold">Frequency</h3>
              <div className="flex items-center gap-2">
                <div className="flex items-center gap-1 text-xs text-[var(--m3-on-surface-variant)]">
                  <button
                    type="button"
                    onClick={() => setFreqPageOffset((p) => p - 1)}
                    className="p-1 rounded-full hover:bg-[var(--m3-surface-container)]"
                  >
                    <ChevronLeft className="w-4 h-4" />
                  </button>
                  <span className="font-medium min-w-[110px] text-center">
                    {freqBuckets[0]?.label} ~{' '}
                    {freqPageOffset === 0 ? 'Now' : freqBuckets[freqBuckets.length - 1]?.label}
                  </span>
                  <button
                    type="button"
                    disabled={freqPageOffset >= 0}
                    onClick={() => setFreqPageOffset((p) => Math.min(0, p + 1))}
                    className="p-1 rounded-full hover:bg-[var(--m3-surface-container)] disabled:opacity-30"
                  >
                    <ChevronRight className="w-4 h-4" />
                  </button>
                </div>

                <div className="flex items-center gap-1 bg-[var(--m3-surface-container)] rounded-full p-0.5 text-xs">
                  {(['week', 'month', 'year'] as FreqChartPeriod[]).map((p) => (
                    <button
                      key={p}
                      type="button"
                      onClick={() => {
                        setFreqPeriod(p);
                        setFreqPageOffset(0);
                      }}
                      className={`px-2.5 py-1 rounded-full capitalize transition-colors ${
                        freqPeriod === p
                          ? 'bg-[var(--m3-surface)] shadow-sm font-medium'
                          : 'text-[var(--m3-on-surface-variant)]'
                      }`}
                    >
                      {p}
                    </button>
                  ))}
                </div>
              </div>
            </div>

            {/* Frequency Bars */}
            <div className="grid grid-cols-6 gap-2 items-end h-40 pt-5 px-2">
              {freqBuckets.map((b) => {
                const bars = [
                  { count: b.overfulfilled, opacity: 1, title: 'Overfulfilled' },
                  { count: b.completed, opacity: 0.72, title: 'Completed' },
                  { count: b.partial, opacity: 0.42, title: 'Partial' },
                  { count: b.skipped, opacity: 0.22, title: 'Skipped' },
                ].filter((x) => x.count > 0);

                return (
                  <div key={b.key} className="flex flex-col items-center h-full justify-end">
                    <div className="flex items-end justify-center gap-1 h-28 w-full">
                      {bars.length === 0 ? (
                        <div className="w-2.5 h-1 rounded-full bg-neutral-200 dark:bg-neutral-700" />
                      ) : (
                        bars.map((bar, idx) => (
                          <div
                            key={idx}
                            className="flex flex-col items-center justify-end h-full"
                            title={`${bar.title}: ${bar.count}`}
                          >
                            <span
                              className="text-[10px] font-semibold mb-0.5"
                              style={{ color: colorInfo.main }}
                            >
                              {bar.count}
                            </span>
                            <div
                              className="w-2.5 sm:w-3 rounded-t-md transition-all"
                              style={{
                                height: `${Math.max(10, (bar.count / maxFreqBar) * 85)}%`,
                                backgroundColor: hexWithAlpha(colorInfo.main, bar.opacity),
                              }}
                            />
                          </div>
                        ))
                      )}
                    </div>
                    <div className="mt-2 text-center leading-tight">
                      <div className="text-[11px] text-[var(--m3-on-surface-variant)]">
                        {b.label}
                      </div>
                      {b.subLabel && (
                        <div className="text-[10px] text-[var(--m3-on-surface-variant)]/70">
                          {b.subLabel}
                        </div>
                      )}
                    </div>
                  </div>
                );
              })}
            </div>

            {/* History Toggle & Bars */}
            <div className="pt-2 border-t border-[var(--m3-outline-variant)]/25">
              <button
                type="button"
                onClick={() => setShowHistoryChart((v) => !v)}
                className="w-full flex items-center justify-between py-1 text-sm font-semibold text-left cursor-pointer"
              >
                <span>History</span>
                {showHistoryChart ? (
                  <ChevronUp className="w-4 h-4 text-[var(--m3-on-surface-variant)]" />
                ) : (
                  <ChevronDown className="w-4 h-4 text-[var(--m3-on-surface-variant)]" />
                )}
              </button>

              {showHistoryChart && (
                <div className="grid grid-cols-6 gap-2 items-end h-36 pt-5 px-2">
                  {freqBuckets.map((b) => (
                    <div key={b.key} className="flex flex-col items-center h-full justify-end">
                      <div className="flex flex-col items-center justify-end h-24 w-full">
                        {b.totalValue > 0 && (
                          <span
                            className="text-[10px] font-semibold mb-0.5"
                            style={{ color: colorInfo.main }}
                          >
                            {formatCompactNumber(b.totalValue)}
                          </span>
                        )}
                        <div
                          className="w-4 sm:w-5 rounded-t-md transition-all"
                          style={{
                            height:
                              b.totalValue > 0
                                ? `${Math.max(8, (b.totalValue / maxHistoryBar) * 85)}%`
                                : '3px',
                            backgroundColor:
                              b.totalValue > 0
                                ? colorInfo.main
                                : isDark
                                ? 'rgba(255,255,255,0.1)'
                                : 'rgba(0,0,0,0.1)',
                          }}
                        />
                      </div>
                      <div className="mt-1.5 text-[11px] text-[var(--m3-on-surface-variant)]">
                        {b.label}
                      </div>
                    </div>
                  ))}
                </div>
              )}
            </div>
          </section>

          {/* Memo */}
          <section className="rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/30 p-4 space-y-2">
            <h3 className="text-sm font-semibold text-[var(--m3-on-surface-variant)]">Memo</h3>
            <div className="space-y-1">{renderMemoLines(habit.desc)}</div>
          </section>

          {/* Other Metadata */}
          <section className="rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/30 p-4 space-y-2.5 text-sm">
            <h3 className="text-sm font-semibold text-[var(--m3-on-surface-variant)]">Other</h3>
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
              <div className="flex justify-between py-1 border-b border-[var(--m3-outline-variant)]/20">
                <span className="text-[var(--m3-on-surface-variant)]">Type</span>
                <span className="font-medium capitalize">{habit.type}</span>
              </div>
              <div className="flex justify-between py-1 border-b border-[var(--m3-outline-variant)]/20">
                <span className="text-[var(--m3-on-surface-variant)]">Group</span>
                <span className="font-medium">{group ? group.name : 'No Group'}</span>
              </div>
              <div className="flex justify-between py-1 border-b border-[var(--m3-outline-variant)]/20">
                <span className="text-[var(--m3-on-surface-variant)]">Repeat</span>
                <span className="font-medium">{formatFrequencyLabel(habit)}</span>
              </div>
              <div className="flex justify-between py-1 border-b border-[var(--m3-outline-variant)]/20">
                <span className="text-[var(--m3-on-surface-variant)]">Start Date</span>
                <span className="font-medium">{formatReadableDate(habit.startDate)}</span>
              </div>
              <div className="flex justify-between py-1 border-b border-[var(--m3-outline-variant)]/20">
                <span className="text-[var(--m3-on-surface-variant)]">Reminder</span>
                <span className="font-medium">
                  {habit.remindTime || habit.remindQuestion
                    ? `${habit.remindTime || ''} ${habit.remindQuestion || ''}`.trim()
                    : 'Off'}
                </span>
              </div>
              <div className="flex justify-between py-1 border-b border-[var(--m3-outline-variant)]/20">
                <span className="text-[var(--m3-on-surface-variant)]">Created</span>
                <span className="font-medium text-xs">{formatDateTime(habit.createTime)}</span>
              </div>
            </div>
          </section>
        </div>
      </div>

      {/* Heatmap Check-in FAB */}
      <button
        type="button"
        onClick={() => {
          setHeatmapCheckInMode((v) => !v);
          onOpenRecordDialog(habit, todayStr);
        }}
        className="fixed bottom-6 right-5 sm:right-8 z-30 flex items-center gap-2 px-4 py-3.5 rounded-2xl shadow-lg hover:shadow-xl transition-all active:scale-95 text-white font-medium text-sm cursor-pointer"
        style={{ backgroundColor: colorInfo.main }}
        title="Open check-in calendar"
      >
        <CalendarCheck2 className="w-5 h-5" />
        <span>Check in</span>
      </button>
    </div>
  );
};
