import React, { useMemo, useState } from 'react';
import {
  Archive,
  ArchiveRestore,
  ArrowDown,
  ArrowUp,
  BarChart3,
  Check,
  CheckSquare,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  ChevronUp,
  Download,
  Filter,
  FolderInput,
  ListChecks,
  Maximize2,
  Minimize2,
  MoreVertical,
  Plus,
  Search,
  Settings,
  Trash2,
  X,
} from 'lucide-react';
import {
  AppSettings,
  GroupSortType,
  Habit,
  HabitGroup,
  HabitRecord,
  HabitType,
  SortType,
} from '../types/habit';
import {
  addDays,
  getMonthDayStr,
  getTodayStr,
  getWeekdayShort,
} from '../utils/date';
import { resolveHabitColor } from '../utils/colors';
import { HabitScoreSummary } from '../utils/scoring';
import { CircularScoreRing } from './CircularScoreRing';
import { GroupIcon } from './GroupIcon';
import { RecordStatusCell } from './RecordStatusCell';

interface HabitsTableViewProps {
  habits: Habit[];
  records: HabitRecord[];
  groups: HabitGroup[];
  settings: AppSettings;
  isDark: boolean;
  scoreMap: Map<string, HabitScoreSummary>;
  onUpdateSettings: (patch: Partial<AppSettings>) => void;
  onQuickCheckIn: (habit: Habit, dateStr: string) => void;
  onOpenRecordDialog: (habit: Habit, dateStr: string) => void;
  onOpenHabitDetail: (habit: Habit) => void;
  onOpenNewHabit: () => void;
  onOpenSettings: () => void;
  onOpenBatchCheckIn: (selectedIds: string[]) => void;
  onOpenMoveGroup: (selectedIds: string[]) => void;
  onArchiveHabits: (ids: string[], archive: boolean) => void;
  onDeleteHabits: (ids: string[]) => void;
  onExportHabits: (ids: string[]) => void;
  onReorderHabit: (habitUuid: string, direction: 'up' | 'down') => void;
}

export const HabitsTableView: React.FC<HabitsTableViewProps> = ({
  habits,
  records,
  groups,
  settings,
  isDark,
  scoreMap,
  onUpdateSettings,
  onQuickCheckIn,
  onOpenRecordDialog,
  onOpenHabitDetail,
  onOpenNewHabit,
  onOpenSettings,
  onOpenBatchCheckIn,
  onOpenMoveGroup,
  onArchiveHabits,
  onDeleteHabits,
  onExportHabits,
  onReorderHabit,
}) => {
  const todayStr = getTodayStr();
  const [dateOffset, setDateOffset] = useState(0); // 0 = ends at today
  const [searchQuery, setSearchQuery] = useState('');
  const [showFilters, setShowFilters] = useState(false);
  const [filterType, setFilterType] = useState<'all' | HabitType>('all');
  const [filterStatus, setFilterStatus] = useState<'ongoing' | 'completed' | 'archived'>('ongoing');

  const [selectionMode, setSelectionMode] = useState(false);
  const [selectedIds, setSelectedIds] = useState<Set<string>>(new Set());

  const [showMenu, setShowMenu] = useState(false);
  const [showStatsModal, setShowStatsModal] = useState(false);
  const [showSortModal, setShowSortModal] = useState(false);
  const [showGroupSortModal, setShowGroupSortModal] = useState(false);

  const visibleColCount = settings.tableExpanded ? 7 : 4;
  const visibleDates = useMemo(() => {
    const arr: string[] = [];
    for (let i = 0; i < visibleColCount; i++) {
      arr.push(addDays(todayStr, dateOffset - i));
    }
    return arr;
  }, [todayStr, dateOffset, visibleColCount]);

  // Map records by `${parentUuid}:${date}`
  const recordLookup = useMemo(() => {
    const map = new Map<string, HabitRecord>();
    for (const r of records) {
      map.set(`${r.parentUuid}:${r.recordDate}`, r);
    }
    return map;
  }, [records]);

  // Filter habits
  const filteredHabits = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    return habits.filter((h) => {
      if (h.status === 'deleted') return false;

      if (showFilters) {
        if (filterStatus === 'archived' && h.status !== 'archived') return false;
        if (filterStatus === 'ongoing' && h.status !== 'activated') return false;
        if (filterStatus === 'completed') {
          const score = scoreMap.get(h.uuid)?.currentScore ?? 0;
          if (h.status !== 'activated' || score < 99.5) return false;
        }
        if (filterType !== 'all' && h.type !== filterType) return false;
      } else {
        if (!settings.showArchived && h.status === 'archived') return false;
        if (!settings.showCompleted) {
          const score = scoreMap.get(h.uuid)?.currentScore ?? 0;
          if (score >= 99.5) return false;
        }
      }

      if (q) {
        const matchName = h.name.toLowerCase().includes(q);
        const matchDesc = h.desc.toLowerCase().includes(q);
        if (!matchName && !matchDesc) return false;
      }
      return true;
    });
  }, [habits, searchQuery, showFilters, filterStatus, filterType, settings.showArchived, settings.showCompleted, scoreMap]);

  // Sort habits
  const sortedHabits = useMemo(() => {
    const list = [...filteredHabits];
    list.sort((a, b) => {
      let cmp = 0;
      switch (settings.sortType) {
        case 'name':
          cmp = a.name.localeCompare(b.name);
          break;
        case 'color':
          cmp = a.colorType.localeCompare(b.colorType);
          break;
        case 'rate': {
          const sa = scoreMap.get(a.uuid)?.currentScore ?? 0;
          const sb = scoreMap.get(b.uuid)?.currentScore ?? 0;
          cmp = sb - sa;
          break;
        }
        case 'startDate':
          cmp = a.startDate.localeCompare(b.startDate);
          break;
        case 'status':
          cmp = a.status.localeCompare(b.status);
          break;
        case 'manual':
        default:
          cmp = a.sortPosition - b.sortPosition;
          break;
      }
      return settings.sortReverse ? -cmp : cmp;
    });
    return list;
  }, [filteredHabits, settings.sortType, settings.sortReverse, scoreMap]);

  // Group habits
  const groupedSections = useMemo(() => {
    if (settings.groupSortType === 'none' || groups.length === 0) {
      return [{ group: null as HabitGroup | null, items: sortedHabits }];
    }

    const groupMap = new Map<string, Habit[]>();
    const uncategorized: Habit[] = [];
    const validGroupIds = new Set(groups.map((g) => g.uuid));

    for (const h of sortedHabits) {
      if (h.groupId && validGroupIds.has(h.groupId)) {
        const arr = groupMap.get(h.groupId) ?? [];
        arr.push(h);
        groupMap.set(h.groupId, arr);
      } else {
        uncategorized.push(h);
      }
    }

    const sortedGroups = [...groups].sort((a, b) => {
      switch (settings.groupSortType) {
        case 'name':
          return a.name.localeCompare(b.name);
        case 'color':
          return a.colorType.localeCompare(b.colorType);
        case 'createDate':
          return a.createTime - b.createTime;
        case 'habitCount':
          return (groupMap.get(b.uuid)?.length ?? 0) - (groupMap.get(a.uuid)?.length ?? 0);
        case 'manual':
        default:
          return a.sortPosition - b.sortPosition;
      }
    });

    const sections: { group: HabitGroup | null; items: Habit[] }[] = [];
    for (const g of sortedGroups) {
      const items = groupMap.get(g.uuid) ?? [];
      if (items.length > 0) {
        sections.push({ group: g, items });
      }
    }
    if (uncategorized.length > 0) {
      sections.push({ group: null, items: uncategorized });
    }
    return sections;
  }, [sortedHabits, groups, settings.groupSortType]);

  // Stats for stats modal
  const statsSummary = useMemo(() => {
    const active = habits.filter((h) => h.status === 'activated');
    const completed = active.filter((h) => (scoreMap.get(h.uuid)?.currentScore ?? 0) >= 99.5);
    const inProgress = active.filter((h) => (scoreMap.get(h.uuid)?.currentScore ?? 0) < 99.5);
    const archived = habits.filter((h) => h.status === 'archived');

    const topHabits = active
      .map((h) => {
        const summary = scoreMap.get(h.uuid);
        const tl = summary?.timeline ?? [];
        const latest = tl.length > 0 ? tl[tl.length - 1].score : 0;
        const past30Idx = Math.max(0, tl.length - 31);
        const past30 = tl.length > 0 ? tl[past30Idx].score : 0;
        return {
          habit: h,
          score: latest,
          delta30: Number((latest - past30).toFixed(2)),
        };
      })
      .sort((a, b) => b.delta30 - a.delta30)
      .slice(0, 5);

    return {
      completed: completed.length,
      inProgress: inProgress.length,
      archived: archived.length,
      topHabits,
    };
  }, [habits, scoreMap]);

  const toggleGroupCollapse = (groupId: string) => {
    const set = new Set(settings.collapsedGroups);
    if (set.has(groupId)) set.delete(groupId);
    else set.add(groupId);
    onUpdateSettings({ collapsedGroups: Array.from(set) });
  };

  const toggleSelectHabit = (uuid: string) => {
    setSelectedIds((prev) => {
      const next = new Set(prev);
      if (next.has(uuid)) next.delete(uuid);
      else next.add(uuid);
      return next;
    });
  };

  const handleSelectAll = () => {
    if (selectedIds.size === sortedHabits.length) {
      setSelectedIds(new Set());
    } else {
      setSelectedIds(new Set(sortedHabits.map((h) => h.uuid)));
    }
  };

  const exitSelection = () => {
    setSelectionMode(false);
    setSelectedIds(new Set());
  };

  const selectedArray = Array.from(selectedIds);
  const allSelectedArchived =
    selectedArray.length > 0 &&
    selectedArray.every((id) => habits.find((h) => h.uuid === id)?.status === 'archived');

  return (
    <div className="flex flex-col h-full">
      {/* Top AppBar */}
      {selectionMode ? (
        <header className="sticky top-0 z-30 bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] px-4 py-2.5 flex items-center justify-between shadow-sm">
          <div className="flex items-center gap-3">
            <button
              type="button"
              onClick={exitSelection}
              className="p-2 rounded-full hover:bg-black/10 dark:hover:bg-white/10"
              title="Done"
            >
              <X className="w-5 h-5" />
            </button>
            <span className="font-semibold text-base">
              Selected {selectedIds.size}
            </span>
          </div>
          <div className="flex items-center gap-1 flex-wrap">
            <button
              type="button"
              onClick={handleSelectAll}
              className="p-2 rounded-full hover:bg-black/10 dark:hover:bg-white/10"
              title="Select All"
            >
              <CheckSquare className="w-5 h-5" />
            </button>
            {selectedIds.size > 0 && (
              <>
                <button
                  type="button"
                  onClick={() => onOpenBatchCheckIn(selectedArray)}
                  className="px-3 py-1.5 rounded-full text-xs font-semibold bg-[var(--m3-primary)] text-white hover:opacity-90 flex items-center gap-1.5"
                >
                  <ListChecks className="w-4 h-4" />
                  Batch Check-in
                </button>
                <button
                  type="button"
                  onClick={() => onOpenMoveGroup(selectedArray)}
                  className="p-2 rounded-full hover:bg-black/10 dark:hover:bg-white/10"
                  title="Modify Group"
                >
                  <FolderInput className="w-5 h-5" />
                </button>
                <button
                  type="button"
                  onClick={() => {
                    onArchiveHabits(selectedArray, !allSelectedArchived);
                    exitSelection();
                  }}
                  className="p-2 rounded-full hover:bg-black/10 dark:hover:bg-white/10"
                  title={allSelectedArchived ? 'Unarchive' : 'Archive'}
                >
                  {allSelectedArchived ? (
                    <ArchiveRestore className="w-5 h-5" />
                  ) : (
                    <Archive className="w-5 h-5" />
                  )}
                </button>
                <button
                  type="button"
                  onClick={() => {
                    onExportHabits(selectedArray);
                    exitSelection();
                  }}
                  className="p-2 rounded-full hover:bg-black/10 dark:hover:bg-white/10"
                  title="Export Selected"
                >
                  <Download className="w-5 h-5" />
                </button>
                <button
                  type="button"
                  onClick={() => {
                    onDeleteHabits(selectedArray);
                    exitSelection();
                  }}
                  className="p-2 rounded-full hover:bg-red-500/20 text-red-600 dark:text-red-300"
                  title="Delete Selected"
                >
                  <Trash2 className="w-5 h-5" />
                </button>
              </>
            )}
          </div>
        </header>
      ) : (
        <header className="sticky top-0 z-30 bg-[var(--m3-surface)]/95 backdrop-blur border-b border-[var(--m3-outline-variant)]/30">
          <div className="max-w-6xl mx-auto px-3 sm:px-5 py-2.5 flex items-center gap-2 sm:gap-3">
            {/* Search Pill */}
            <div className="flex-1 flex items-center gap-2 bg-[var(--m3-surface-container-high)] rounded-full px-3.5 py-2">
              <Search className="w-4 h-4 text-[var(--m3-on-surface-variant)] shrink-0" />
              <input
                type="text"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                placeholder="Search habits"
                className="w-full bg-transparent text-sm focus:outline-none placeholder:text-[var(--m3-on-surface-variant)]"
              />
              {searchQuery && (
                <button
                  type="button"
                  onClick={() => setSearchQuery('')}
                  className="p-0.5 rounded-full hover:bg-black/10 dark:hover:bg-white/10"
                >
                  <X className="w-3.5 h-3.5" />
                </button>
              )}
              <button
                type="button"
                onClick={() => setShowFilters((v) => !v)}
                className={`p-1 rounded-full transition-colors ${
                  showFilters
                    ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)]'
                    : 'text-[var(--m3-on-surface-variant)] hover:bg-black/10 dark:hover:bg-white/10'
                }`}
                title="Show Filters"
              >
                <Filter className="w-4 h-4" />
              </button>
            </div>

            {/* Action icons */}
            <button
              type="button"
              onClick={() => setShowStatsModal(true)}
              className="p-2 rounded-full hover:bg-[var(--m3-surface-container)] text-[var(--m3-on-surface-variant)]"
              title="Statistics"
            >
              <BarChart3 className="w-5 h-5" />
            </button>

            <button
              type="button"
              onClick={() => {
                setSelectionMode(true);
                setSelectedIds(new Set());
              }}
              className="hidden sm:inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full text-xs font-medium bg-[var(--m3-surface-container)] hover:bg-[var(--m3-surface-container-high)] text-[var(--m3-on-surface)]"
              title="Select Habits & Batch Check-in"
            >
              <CheckSquare className="w-3.5 h-3.5" />
              Select
            </button>

            <button
              type="button"
              onClick={onOpenSettings}
              className="p-2 rounded-full hover:bg-[var(--m3-surface-container)] text-[var(--m3-on-surface-variant)]"
              title="Settings"
            >
              <Settings className="w-5 h-5" />
            </button>

            {/* Overflow menu */}
            <div className="relative">
              <button
                type="button"
                onClick={() => setShowMenu((v) => !v)}
                className="p-2 rounded-full hover:bg-[var(--m3-surface-container)] text-[var(--m3-on-surface-variant)]"
                title="More options"
              >
                <MoreVertical className="w-5 h-5" />
              </button>
              {showMenu && (
                <>
                  <div
                    className="fixed inset-0 z-40"
                    onClick={() => setShowMenu(false)}
                  />
                  <div className="absolute right-0 mt-1 w-56 rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/40 shadow-xl py-1.5 z-50 text-sm">
                    <button
                      type="button"
                      onClick={() => {
                        setShowMenu(false);
                        setSelectionMode(true);
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-[var(--m3-surface-container)] flex items-center justify-between"
                    >
                      <span>Select & Batch Check-in</span>
                      <CheckSquare className="w-4 h-4 opacity-70" />
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        setShowMenu(false);
                        setShowSortModal(true);
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-[var(--m3-surface-container)] flex items-center justify-between"
                    >
                      <span>Sort Habits</span>
                      <span className="text-xs text-[var(--m3-on-surface-variant)]">
                        {settings.sortType}
                      </span>
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        setShowMenu(false);
                        setShowGroupSortModal(true);
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-[var(--m3-surface-container)] flex items-center justify-between"
                    >
                      <span>Group Sort</span>
                      <span className="text-xs text-[var(--m3-on-surface-variant)]">
                        {settings.groupSortType}
                      </span>
                    </button>
                    <div className="my-1 border-t border-[var(--m3-outline-variant)]/30" />
                    <button
                      type="button"
                      onClick={() => {
                        onUpdateSettings({ showArchived: !settings.showArchived });
                        setShowMenu(false);
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-[var(--m3-surface-container)] flex items-center justify-between"
                    >
                      <span>Show Archived</span>
                      {settings.showArchived && (
                        <Check className="w-4 h-4 text-[var(--m3-primary)]" />
                      )}
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        onUpdateSettings({ showCompleted: !settings.showCompleted });
                        setShowMenu(false);
                      }}
                      className="w-full px-4 py-2.5 text-left hover:bg-[var(--m3-surface-container)] flex items-center justify-between"
                    >
                      <span>Show Completed</span>
                      {settings.showCompleted && (
                        <Check className="w-4 h-4 text-[var(--m3-primary)]" />
                      )}
                    </button>
                  </div>
                </>
              )}
            </div>
          </div>

          {/* Filter Strip */}
          {showFilters && (
            <div className="max-w-6xl mx-auto px-4 pb-2.5 flex flex-wrap items-center gap-2 text-xs">
              {(['ongoing', 'completed', 'archived'] as const).map((st) => (
                <button
                  key={st}
                  type="button"
                  onClick={() => setFilterStatus(st)}
                  className={`px-3 py-1 rounded-lg border transition-colors capitalize ${
                    filterStatus === st
                      ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] border-transparent font-medium'
                      : 'border-[var(--m3-outline-variant)] text-[var(--m3-on-surface-variant)]'
                  }`}
                >
                  {st === 'ongoing' ? 'In Progress' : st}
                </button>
              ))}
              <span className="text-[var(--m3-outline-variant)]">|</span>
              {(['all', 'positive', 'negative'] as const).map((tp) => (
                <button
                  key={tp}
                  type="button"
                  onClick={() => setFilterType(tp)}
                  className={`px-3 py-1 rounded-lg border transition-colors capitalize ${
                    filterType === tp
                      ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] border-transparent font-medium'
                      : 'border-[var(--m3-outline-variant)] text-[var(--m3-on-surface-variant)]'
                  }`}
                >
                  {tp === 'all' ? 'All Types' : tp}
                </button>
              ))}
              <button
                type="button"
                onClick={() => {
                  setFilterStatus('ongoing');
                  setFilterType('all');
                  setSearchQuery('');
                }}
                className="ml-auto text-[var(--m3-primary)] hover:underline"
              >
                Clear Filters
              </button>
            </div>
          )}
        </header>
      )}

      {/* Main Content */}
      <div className="flex-1 overflow-y-auto">
        <div className="max-w-6xl mx-auto pb-24">
          {/* Date Columns Header */}
          {sortedHabits.length > 0 && (
            <div className="sticky top-0 z-20 bg-[var(--m3-surface)]/95 backdrop-blur border-b border-[var(--m3-outline-variant)]/30 px-3 sm:px-5 py-2 flex items-center">
              <div className="flex-1 min-w-0 flex items-center gap-2">
                <button
                  type="button"
                  onClick={() =>
                    onUpdateSettings({ tableExpanded: !settings.tableExpanded })
                  }
                  className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg text-xs font-medium text-[var(--m3-on-surface-variant)] hover:bg-[var(--m3-surface-container)]"
                  title={settings.tableExpanded ? 'Collapse columns' : 'Expand columns'}
                >
                  {settings.tableExpanded ? (
                    <>
                      <Minimize2 className="w-3.5 h-3.5" />
                      <span className="hidden sm:inline">Compact</span>
                    </>
                  ) : (
                    <>
                      <Maximize2 className="w-3.5 h-3.5" />
                      <span className="hidden sm:inline">Expand</span>
                    </>
                  )}
                </button>
                {dateOffset !== 0 && (
                  <button
                    type="button"
                    onClick={() => setDateOffset(0)}
                    className="px-2 py-0.5 rounded-md text-[11px] font-medium bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)]"
                  >
                    Today
                  </button>
                )}
              </div>

              {/* Date navigation & columns */}
              <div className="flex items-center shrink-0">
                <button
                  type="button"
                  onClick={() => setDateOffset((d) => d - 1)}
                  className="p-1.5 rounded-full hover:bg-[var(--m3-surface-container)] text-[var(--m3-on-surface-variant)]"
                  title="Older dates"
                >
                  <ChevronLeft className="w-4 h-4" />
                </button>
                <div
                  className="grid items-center text-center"
                  style={{
                    gridTemplateColumns: `repeat(${visibleColCount}, ${
                      settings.tableExpanded ? 'minmax(44px, 56px)' : 'minmax(52px, 64px)'
                    })`,
                  }}
                >
                  {visibleDates.map((dStr) => {
                    const isToday = dStr === todayStr;
                    return (
                      <div
                        key={dStr}
                        className={`flex flex-col items-center leading-tight py-0.5 ${
                          isToday
                            ? 'text-[var(--m3-primary)] font-semibold'
                            : 'text-[var(--m3-on-surface-variant)]'
                        }`}
                      >
                        <span className="text-[11px]">{getMonthDayStr(dStr)}</span>
                        <span className="text-[11px]">{getWeekdayShort(dStr)}</span>
                      </div>
                    );
                  })}
                </div>
                <button
                  type="button"
                  onClick={() => setDateOffset((d) => Math.min(0, d + 1))}
                  disabled={dateOffset >= 0}
                  className="p-1.5 rounded-full hover:bg-[var(--m3-surface-container)] text-[var(--m3-on-surface-variant)] disabled:opacity-30"
                  title="Newer dates"
                >
                  <ChevronRight className="w-4 h-4" />
                </button>
              </div>
            </div>
          )}

          {/* Empty / Not Found States */}
          {habits.filter((h) => h.status !== 'deleted').length === 0 ? (
            <div className="flex flex-col items-center justify-center py-20 px-6 text-center">
              <img
                src="/assets/empty-habits.svg"
                alt="No habits yet"
                className="w-56 h-56 object-contain opacity-90 mb-5"
              />
              <p className="text-sm text-[var(--m3-on-surface-variant)] max-w-xs mb-5">
                A journey of a thousand miles begins with a single step
              </p>
              <button
                type="button"
                onClick={onOpenNewHabit}
                className="px-5 py-2.5 rounded-2xl bg-[var(--m3-primary)] text-white text-sm font-medium shadow-md hover:opacity-90 flex items-center gap-2"
              >
                <Plus className="w-4 h-4" />
                New Habit
              </button>
            </div>
          ) : sortedHabits.length === 0 ? (
            <div className="flex flex-col items-center justify-center py-20 px-6 text-center">
              <img
                src="/assets/not-found.svg"
                alt="No matching habits"
                className="w-52 h-52 object-contain opacity-90 mb-4"
              />
              <p className="text-sm text-[var(--m3-on-surface-variant)]">
                {searchQuery
                  ? `No matching habits for "${searchQuery}"`
                  : 'No matching habits found'}
              </p>
            </div>
          ) : (
            <div className="divide-y divide-[var(--m3-outline-variant)]/20">
              {groupedSections.map((section) => {
                const groupKey = section.group ? section.group.uuid : '__uncategorized__';
                const isCollapsed = settings.collapsedGroups.includes(groupKey);
                const groupColor = section.group
                  ? resolveHabitColor(
                      section.group.colorType,
                      section.group.customColor,
                      isDark
                    ).main
                  : 'var(--m3-on-surface-variant)';

                return (
                  <div key={groupKey}>
                    {/* Group Header (when grouping is active) */}
                    {settings.groupSortType !== 'none' && groups.length > 0 && (
                      <button
                        type="button"
                        onClick={() => toggleGroupCollapse(groupKey)}
                        className="w-full px-4 sm:px-5 py-2.5 flex items-center justify-between bg-[var(--m3-surface-container-low)]/70 hover:bg-[var(--m3-surface-container)] transition-colors text-left"
                      >
                        <div className="flex items-center gap-2.5">
                          <span
                            className="inline-flex items-center justify-center w-6 h-6 rounded-lg"
                            style={{
                              color: groupColor,
                              backgroundColor: section.group
                                ? resolveHabitColor(
                                    section.group.colorType,
                                    section.group.customColor,
                                    isDark
                                  ).container
                                : 'transparent',
                            }}
                          >
                            <GroupIcon
                              icon={section.group?.icon ?? 'folder'}
                              className="w-3.5 h-3.5"
                            />
                          </span>
                          <span
                            className="text-sm font-semibold"
                            style={{ color: groupColor }}
                          >
                            {section.group ? section.group.name : 'No Group'}
                          </span>
                          <span className="text-xs font-medium text-[var(--m3-on-surface-variant)]">
                            {section.items.length}
                          </span>
                        </div>
                        {isCollapsed ? (
                          <ChevronDown className="w-4 h-4 text-[var(--m3-on-surface-variant)]" />
                        ) : (
                          <ChevronUp className="w-4 h-4 text-[var(--m3-on-surface-variant)]" />
                        )}
                      </button>
                    )}

                    {/* Habit Rows */}
                    {!isCollapsed &&
                      section.items.map((habit, idx) => {
                        const colorInfo = resolveHabitColor(
                          habit.colorType,
                          habit.customColor,
                          isDark
                        );
                        const summary = scoreMap.get(habit.uuid);
                        const score = summary?.currentScore ?? 0;
                        const isSelected = selectedIds.has(habit.uuid);

                        return (
                          <div
                            key={habit.uuid}
                            className={`px-3 sm:px-5 ${
                              settings.compactUI ? 'py-1.5' : 'py-2.5'
                            } flex items-center gap-2 transition-colors ${
                              isSelected
                                ? 'bg-[var(--m3-primary-container)]/50'
                                : 'hover:bg-[var(--m3-surface-container-low)]'
                            }`}
                          >
                            {/* Selection checkbox or Reorder arrows */}
                            {selectionMode && (
                              <div className="flex items-center gap-1 shrink-0">
                                <input
                                  type="checkbox"
                                  checked={isSelected}
                                  onChange={() => toggleSelectHabit(habit.uuid)}
                                  className="w-4 h-4 accent-[var(--m3-primary)] cursor-pointer"
                                />
                                {settings.sortType === 'manual' && (
                                  <div className="flex flex-col">
                                    <button
                                      type="button"
                                      disabled={idx === 0}
                                      onClick={() => onReorderHabit(habit.uuid, 'up')}
                                      className="p-0.5 hover:bg-black/10 rounded disabled:opacity-25"
                                    >
                                      <ArrowUp className="w-3 h-3" />
                                    </button>
                                    <button
                                      type="button"
                                      disabled={idx === section.items.length - 1}
                                      onClick={() => onReorderHabit(habit.uuid, 'down')}
                                      className="p-0.5 hover:bg-black/10 rounded disabled:opacity-25"
                                    >
                                      <ArrowDown className="w-3 h-3" />
                                    </button>
                                  </div>
                                )}
                              </div>
                            )}

                            {/* Left: Score Ring + Habit Name (clickable to Detail or Select) */}
                            <button
                              type="button"
                              onClick={() =>
                                selectionMode
                                  ? toggleSelectHabit(habit.uuid)
                                  : onOpenHabitDetail(habit)
                              }
                              className="flex-1 min-w-0 flex items-center gap-3 text-left group cursor-pointer"
                            >
                              <CircularScoreRing
                                score={score}
                                color={colorInfo.main}
                                size={settings.compactUI ? 28 : 34}
                                strokeWidth={settings.compactUI ? 4 : 4.5}
                              />
                              <div className="min-w-0 flex-1">
                                <div
                                  className={`${
                                    settings.compactUI ? 'text-sm' : 'text-[15px]'
                                  } font-medium leading-snug line-clamp-2 group-hover:underline`}
                                  style={{ color: colorInfo.main }}
                                >
                                  {habit.name}
                                </div>
                                {habit.status === 'archived' && (
                                  <span className="text-[10px] uppercase tracking-wider text-[var(--m3-on-surface-variant)]">
                                    Archived
                                  </span>
                                )}
                              </div>
                            </button>

                            {/* Right: Check-in Cells */}
                            <div className="flex items-center shrink-0 pr-7">
                              <div
                                className="grid items-center"
                                style={{
                                  gridTemplateColumns: `repeat(${visibleColCount}, ${
                                    settings.tableExpanded
                                      ? 'minmax(44px, 56px)'
                                      : 'minmax(52px, 64px)'
                                  })`,
                                }}
                              >
                                {visibleDates.map((dStr) => {
                                  const rec = recordLookup.get(`${habit.uuid}:${dStr}`);
                                  const isAuto = summary?.autoDates.has(dStr) ?? false;
                                  const isFuture = dStr > todayStr;
                                  return (
                                    <RecordStatusCell
                                      key={dStr}
                                      habit={habit}
                                      record={rec}
                                      isAutoCompleted={isAuto}
                                      habitColor={colorInfo.main}
                                      compact={settings.compactUI}
                                      isFuture={isFuture}
                                      onClick={() => {
                                        if (settings.tapToToggle) {
                                          onQuickCheckIn(habit, dStr);
                                        } else {
                                          onOpenRecordDialog(habit, dStr);
                                        }
                                      }}
                                      onContextMenu={(e) => {
                                        e.preventDefault();
                                        onOpenRecordDialog(habit, dStr);
                                      }}
                                    />
                                  );
                                })}
                              </div>
                            </div>
                          </div>
                        );
                      })}
                  </div>
                );
              })}
            </div>
          )}
        </div>
      </div>

      {/* Floating Action Button */}
      {!selectionMode && (
        <button
          type="button"
          onClick={onOpenNewHabit}
          className="fixed bottom-20 right-5 sm:right-8 z-30 flex items-center gap-2 px-4 py-3.5 rounded-2xl bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] shadow-lg hover:shadow-xl transition-all active:scale-95 font-medium text-sm cursor-pointer"
        >
          <Plus className="w-5 h-5" />
          <span>New Habit</span>
        </button>
      )}

      {/* Statistics Modal */}
      {showStatsModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/45 p-4"
          onClick={() => setShowStatsModal(false)}
        >
          <div
            className="w-full max-w-md rounded-3xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/40 shadow-2xl p-6 space-y-5"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="flex items-center justify-between">
              <h3 className="text-lg font-semibold">Statistics</h3>
              <button
                type="button"
                onClick={() => setShowStatsModal(false)}
                className="p-1.5 rounded-full hover:bg-[var(--m3-surface-container)]"
              >
                <X className="w-4 h-4" />
              </button>
            </div>

            <div>
              <h4 className="text-xs font-semibold uppercase tracking-wider text-[var(--m3-on-surface-variant)] mb-2.5">
                Current
              </h4>
              <div className="grid grid-cols-3 gap-2.5 text-center">
                <div className="rounded-2xl bg-[var(--m3-surface-container)] p-3">
                  <div className="text-2xl font-bold text-emerald-600 dark:text-emerald-400">
                    {statsSummary.completed}
                  </div>
                  <div className="text-xs text-[var(--m3-on-surface-variant)]">Completed</div>
                </div>
                <div className="rounded-2xl bg-[var(--m3-surface-container)] p-3">
                  <div className="text-2xl font-bold text-[var(--m3-primary)]">
                    {statsSummary.inProgress}
                  </div>
                  <div className="text-xs text-[var(--m3-on-surface-variant)]">In Progress</div>
                </div>
                <div className="rounded-2xl bg-[var(--m3-surface-container)] p-3">
                  <div className="text-2xl font-bold text-neutral-500">
                    {statsSummary.archived}
                  </div>
                  <div className="text-xs text-[var(--m3-on-surface-variant)]">Archived</div>
                </div>
              </div>
            </div>

            <div>
              <h4 className="text-xs font-semibold uppercase tracking-wider text-[var(--m3-on-surface-variant)] mb-2.5">
                Top Habits: Last 30 Days Changes
              </h4>
              <div className="space-y-2">
                {statsSummary.topHabits.length === 0 ? (
                  <p className="text-xs text-[var(--m3-on-surface-variant)]">No active habits yet.</p>
                ) : (
                  statsSummary.topHabits.map(({ habit, score, delta30 }) => {
                    const colorInfo = resolveHabitColor(habit.colorType, habit.customColor, isDark);
                    return (
                      <div
                        key={habit.uuid}
                        className="flex items-center justify-between px-3 py-2 rounded-xl bg-[var(--m3-surface-container)]"
                      >
                        <div className="flex items-center gap-2.5 min-w-0">
                          <CircularScoreRing score={score} color={colorInfo.main} size={26} strokeWidth={3.5} />
                          <span className="text-sm font-medium truncate" style={{ color: colorInfo.main }}>
                            {habit.name}
                          </span>
                        </div>
                        <span
                          className={`text-xs font-semibold shrink-0 ${
                            delta30 >= 0 ? 'text-emerald-600 dark:text-emerald-400' : 'text-rose-500'
                          }`}
                        >
                          {delta30 >= 0 ? `+${delta30}` : delta30}
                        </span>
                      </div>
                    );
                  })
                )}
              </div>
            </div>
          </div>
        </div>
      )}

      {/* Sort Dialog */}
      {showSortModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/45 p-4"
          onClick={() => setShowSortModal(false)}
        >
          <div
            className="w-full max-w-xs rounded-3xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/40 shadow-2xl p-5 space-y-3"
            onClick={(e) => e.stopPropagation()}
          >
            <h3 className="text-base font-semibold">Sort</h3>
            <div className="space-y-1">
              {(
                [
                  ['manual', 'My order'],
                  ['name', 'By Name'],
                  ['color', 'By Color'],
                  ['rate', 'By Rate'],
                  ['startDate', 'By Start Date'],
                  ['status', 'By Status'],
                ] as [SortType, string][]
              ).map(([key, label]) => (
                <button
                  key={key}
                  type="button"
                  onClick={() => {
                    onUpdateSettings({ sortType: key });
                    setShowSortModal(false);
                  }}
                  className={`w-full px-3 py-2 rounded-xl text-left text-sm flex items-center justify-between ${
                    settings.sortType === key
                      ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] font-medium'
                      : 'hover:bg-[var(--m3-surface-container)]'
                  }`}
                >
                  <span>{label}</span>
                  {settings.sortType === key && <Check className="w-4 h-4" />}
                </button>
              ))}
            </div>
            <label className="flex items-center justify-between pt-2 border-t border-[var(--m3-outline-variant)]/30 text-sm cursor-pointer">
              <span>Reverse</span>
              <input
                type="checkbox"
                checked={settings.sortReverse}
                onChange={(e) => onUpdateSettings({ sortReverse: e.target.checked })}
                className="w-4 h-4 accent-[var(--m3-primary)]"
              />
            </label>
          </div>
        </div>
      )}

      {/* Group Sort Dialog */}
      {showGroupSortModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/45 p-4"
          onClick={() => setShowGroupSortModal(false)}
        >
          <div
            className="w-full max-w-xs rounded-3xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/40 shadow-2xl p-5 space-y-3"
            onClick={(e) => e.stopPropagation()}
          >
            <h3 className="text-base font-semibold">Group Sort</h3>
            <div className="space-y-1">
              {(
                [
                  ['none', 'Flat (No Groups)'],
                  ['manual', 'Manual'],
                  ['name', 'By Name'],
                  ['color', 'By Color'],
                  ['createDate', 'By Creation Date'],
                  ['habitCount', 'By Habit Count'],
                ] as [GroupSortType, string][]
              ).map(([key, label]) => (
                <button
                  key={key}
                  type="button"
                  onClick={() => {
                    onUpdateSettings({ groupSortType: key });
                    setShowGroupSortModal(false);
                  }}
                  className={`w-full px-3 py-2 rounded-xl text-left text-sm flex items-center justify-between ${
                    settings.groupSortType === key
                      ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] font-medium'
                      : 'hover:bg-[var(--m3-surface-container)]'
                  }`}
                >
                  <span>{label}</span>
                  {settings.groupSortType === key && <Check className="w-4 h-4" />}
                </button>
              ))}
            </div>
          </div>
        </div>
      )}
    </div>
  );
};
