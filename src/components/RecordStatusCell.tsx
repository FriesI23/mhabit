import React from 'react';
import { Check, HelpCircle, Minus, X } from 'lucide-react';
import { Habit, HabitRecord } from '../types/habit';
import { evaluateRecord, formatCompactNumber } from '../utils/scoring';

interface RecordStatusCellProps {
  habit: Habit;
  record: HabitRecord | undefined;
  isAutoCompleted: boolean;
  habitColor: string;
  compact?: boolean;
  isFuture?: boolean;
  onClick: (e: React.MouseEvent) => void;
  onContextMenu: (e: React.MouseEvent) => void;
}

export const RecordStatusCell: React.FC<RecordStatusCellProps> = ({
  habit,
  record,
  isAutoCompleted,
  habitColor,
  compact = false,
  isFuture = false,
  onClick,
  onContextMenu,
}) => {
  const evalState = evaluateRecord(habit, record);
  const cellSize = compact ? 'h-9' : 'h-11';

  const renderContent = () => {
    if (isFuture) {
      return <span className="text-neutral-300 dark:text-neutral-700 text-xs">·</span>;
    }

    if (!record) {
      if (isAutoCompleted) {
        return (
          <span
            className="inline-flex items-center justify-center w-6 h-6 rounded-full opacity-55"
            style={{ color: habitColor }}
            title="Auto-completed by frequency goal"
          >
            <Check className="w-4 h-4 stroke-[2.5]" />
          </span>
        );
      }
      return (
        <HelpCircle className="w-4 h-4 text-neutral-400 dark:text-neutral-500 stroke-[2]" />
      );
    }

    if (evalState === 'skipped') {
      return (
        <Minus
          className="w-4 h-4 stroke-[2.5]"
          style={{ color: habitColor }}
        />
      );
    }

    if (evalState === 'incomplete') {
      if (record.status === 'done' && record.value > 0) {
        return (
          <span className="text-xs font-medium text-neutral-500 dark:text-neutral-400">
            {formatCompactNumber(record.value)}
          </span>
        );
      }
      return <X className="w-4 h-4 text-neutral-400 dark:text-neutral-500 stroke-[2.2]" />;
    }

    if (evalState === 'partial') {
      return (
        <span className="text-xs font-semibold text-neutral-500 dark:text-neutral-400">
          {formatCompactNumber(record.value)}
        </span>
      );
    }

    if (evalState === 'overfulfilled') {
      return (
        <span
          className="text-xs font-bold tracking-tight"
          style={{ color: habitColor }}
          title={`${record.value} ${habit.dailyGoalUnit}`.trim()}
        >
          {formatCompactNumber(record.value)}
        </span>
      );
    }

    // Completed (exact daily goal or <= dailyGoal for negative)
    if (
      habit.type === 'positive' &&
      habit.dailyGoal > 1 &&
      record.value !== habit.dailyGoal
    ) {
      return (
        <span className="text-xs font-semibold" style={{ color: habitColor }}>
          {formatCompactNumber(record.value)}
        </span>
      );
    }

    return <Check className="w-[18px] h-[18px] stroke-[2.5]" style={{ color: habitColor }} />;
  };

  return (
    <button
      type="button"
      disabled={isFuture}
      onClick={onClick}
      onContextMenu={onContextMenu}
      className={`w-full ${cellSize} flex items-center justify-center rounded-lg transition-colors ${
        isFuture
          ? 'cursor-default'
          : 'hover:bg-neutral-200/60 dark:hover:bg-neutral-700/50 active:scale-95 cursor-pointer'
      }`}
      title={
        record?.reason
          ? `Note: ${record.reason}`
          : isFuture
          ? 'Future date'
          : 'Click to check in · Right-click for value / skip reason'
      }
    >
      {renderContent()}
    </button>
  );
};
