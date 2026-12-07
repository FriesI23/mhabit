import React, { useEffect, useMemo, useState } from 'react';
import { CalendarCheck, Home } from 'lucide-react';
import {
  AppSettings,
  GroupIconKey,
  Habit,
  HabitColorType,
  HabitGroup,
  HabitRecord,
  HabitRecordStatus,
} from './types/habit';
import { generateUuid } from './utils/date';
import { resolveHabitColor } from './utils/colors';
import { calculateHabitScoreSummary, HabitScoreSummary } from './utils/scoring';
import { createSampleData } from './utils/sampleData';
import {
  buildExportJson,
  downloadJsonFile,
  loadAppState,
  parseImportedFile,
  saveAppState,
} from './utils/storage';
import { HabitsTableView } from './components/HabitsTableView';
import { TodayView } from './components/TodayView';
import { HabitDetailView } from './components/HabitDetailView';
import { RecordDialog } from './components/RecordDialog';
import { HabitEditModal } from './components/HabitEditModal';
import { BatchActionType, BatchCheckInModal } from './components/BatchCheckInModal';
import { GroupManageModal, MoveGroupModal } from './components/GroupManageModal';
import { SettingsModal } from './components/SettingsModal';

export function App() {
  const initialState = useMemo(() => loadAppState(), []);
  const [habits, setHabits] = useState<Habit[]>(initialState.habits);
  const [records, setRecords] = useState<HabitRecord[]>(initialState.records);
  const [groups, setGroups] = useState<HabitGroup[]>(initialState.groups);
  const [settings, setSettings] = useState<AppSettings>(initialState.settings);

  const [activeTab, setActiveTab] = useState<'habits' | 'today'>('habits');
  const [detailHabitUuid, setDetailHabitUuid] = useState<string | null>(null);

  const [recordDialogState, setRecordDialogState] = useState<{
    habit: Habit;
    dateStr: string;
  } | null>(null);

  const [editModalState, setEditModalState] = useState<{
    habit?: Habit;
    isClone?: boolean;
  } | null>(null);

  const [batchCheckInIds, setBatchCheckInIds] = useState<string[] | null>(null);
  const [moveGroupIds, setMoveGroupIds] = useState<string[] | null>(null);
  const [showManageGroups, setShowManageGroups] = useState(false);
  const [showSettings, setShowSettings] = useState(false);

  const [confirmAction, setConfirmAction] = useState<{
    title: string;
    message: string;
    confirmLabel: string;
    onConfirm: () => void;
  } | null>(null);

  const [snackbar, setSnackbar] = useState<{
    message: string;
    undoFn?: () => void;
  } | null>(null);

  // Persist to localStorage
  useEffect(() => {
    saveAppState({ habits, records, groups, settings });
  }, [habits, records, groups, settings]);

  // System dark mode detection
  const [systemDark, setSystemDark] = useState(() =>
    typeof window !== 'undefined' &&
    window.matchMedia('(prefers-color-scheme: dark)').matches
  );

  useEffect(() => {
    const mq = window.matchMedia('(prefers-color-scheme: dark)');
    const handler = (e: MediaQueryListEvent) => setSystemDark(e.matches);
    mq.addEventListener('change', handler);
    return () => mq.removeEventListener('change', handler);
  }, []);

  const isDark =
    settings.themeMode === 'dark' ||
    (settings.themeMode === 'system' && systemDark);

  useEffect(() => {
    const root = document.documentElement;
    if (isDark) root.classList.add('dark');
    else root.classList.remove('dark');
    root.style.setProperty('--m3-primary', settings.themeColor);
  }, [isDark, settings.themeColor]);

  // Auto-dismiss snackbar
  useEffect(() => {
    if (!snackbar) return;
    const t = setTimeout(() => setSnackbar(null), 4500);
    return () => clearTimeout(t);
  }, [snackbar]);

  // Compute habit scores
  const scoreMap = useMemo(() => {
    const map = new Map<string, HabitScoreSummary>();
    const recordsByHabit = new Map<string, HabitRecord[]>();
    for (const r of records) {
      const arr = recordsByHabit.get(r.parentUuid) ?? [];
      arr.push(r);
      recordsByHabit.set(r.parentUuid, arr);
    }
    for (const h of habits) {
      map.set(
        h.uuid,
        calculateHabitScoreSummary(
          h,
          recordsByHabit.get(h.uuid) ?? [],
          settings.firstDayOfWeek
        )
      );
    }
    return map;
  }, [habits, records, settings.firstDayOfWeek]);

  const habitCountsByGroup = useMemo(() => {
    const map = new Map<string, number>();
    for (const h of habits) {
      if (h.status !== 'deleted' && h.groupId) {
        map.set(h.groupId, (map.get(h.groupId) ?? 0) + 1);
      }
    }
    return map;
  }, [habits]);

  const updateSettings = (patch: Partial<AppSettings>) => {
    setSettings((prev) => ({ ...prev, ...patch }));
  };

  // Record mutation helpers
  const upsertRecord = (
    habitUuid: string,
    dateStr: string,
    status: HabitRecordStatus | 'clear',
    value: number,
    reason: string
  ) => {
    const nowSec = Math.floor(Date.now() / 1000);
    setRecords((prev) => {
      const filtered = prev.filter(
        (r) => !(r.parentUuid === habitUuid && r.recordDate === dateStr)
      );
      if (status === 'clear') return filtered;
      return [
        ...filtered,
        {
          uuid: generateUuid(),
          parentUuid: habitUuid,
          recordDate: dateStr,
          status,
          value,
          reason,
          createTime: nowSec,
          modifyTime: nowSec,
        },
      ];
    });
  };

  const handleQuickCheckIn = (habit: Habit, dateStr: string) => {
    const existing = records.find(
      (r) => r.parentUuid === habit.uuid && r.recordDate === dateStr
    );
    if (!existing) {
      // Unknown -> Done
      upsertRecord(habit.uuid, dateStr, 'done', habit.dailyGoal, '');
    } else if (existing.status === 'done') {
      // Done -> Undo (✗)
      upsertRecord(habit.uuid, dateStr, 'undo', 0, '');
    } else if (existing.status === 'undo') {
      // Undo -> Skip (—)
      upsertRecord(habit.uuid, dateStr, 'skip', 0, '');
    } else {
      // Skip -> Clear (?)
      upsertRecord(habit.uuid, dateStr, 'clear', 0, '');
    }
  };

  const handleSaveHabit = (
    habitData: Omit<Habit, 'uuid' | 'createTime' | 'modifyTime' | 'sortPosition'>,
    existingUuid?: string
  ) => {
    const nowSec = Math.floor(Date.now() / 1000);
    if (existingUuid) {
      setHabits((prev) =>
        prev.map((h) =>
          h.uuid === existingUuid ? { ...h, ...habitData, modifyTime: nowSec } : h
        )
      );
      setSnackbar({ message: `Saved "${habitData.name}"` });
    } else {
      const maxPos = habits.reduce((m, h) => Math.max(m, h.sortPosition), 0);
      const created: Habit = {
        ...habitData,
        uuid: generateUuid(),
        sortPosition: maxPos + 1,
        createTime: nowSec,
        modifyTime: nowSec,
      };
      setHabits((prev) => [...prev, created]);
      setSnackbar({ message: `Created "${habitData.name}"` });
    }
    setEditModalState(null);
  };

  const handleArchiveHabits = (ids: string[], archive: boolean) => {
    const idSet = new Set(ids);
    const prevSnapshot = habits;
    setHabits((prev) =>
      prev.map((h) =>
        idSet.has(h.uuid)
          ? { ...h, status: archive ? 'archived' : 'activated' }
          : h
      )
    );
    setSnackbar({
      message: `${archive ? 'Archived' : 'Unarchived'} ${ids.length} habit${
        ids.length === 1 ? '' : 's'
      }`,
      undoFn: () => setHabits(prevSnapshot),
    });
  };

  const handleDeleteHabits = (ids: string[]) => {
    setConfirmAction({
      title: ids.length === 1 ? 'Delete Habit?' : 'Delete Selected Habits?',
      message: `This will remove ${ids.length} habit${
        ids.length === 1 ? '' : 's'
      } and their check-in history.`,
      confirmLabel: 'Delete',
      onConfirm: () => {
        const idSet = new Set(ids);
        const prevHabits = habits;
        const prevRecords = records;
        setHabits((prev) => prev.filter((h) => !idSet.has(h.uuid)));
        setRecords((prev) => prev.filter((r) => !idSet.has(r.parentUuid)));
        if (detailHabitUuid && idSet.has(detailHabitUuid)) {
          setDetailHabitUuid(null);
        }
        setSnackbar({
          message: `Deleted ${ids.length} habit${ids.length === 1 ? '' : 's'}`,
          undoFn: () => {
            setHabits(prevHabits);
            setRecords(prevRecords);
          },
        });
      },
    });
  };

  const handleExportHabits = (ids: string[]) => {
    const idSet = new Set(ids);
    const selected = habits.filter((h) => idSet.has(h.uuid));
    const data = buildExportJson(selected, records, groups, {
      includeRecords: true,
      includeGroups: true,
    });
    downloadJsonFile(
      data,
      `table-habit-export-${new Date().toISOString().slice(0, 10)}.json`
    );
    setSnackbar({
      message:
        selected.length === 1
          ? 'Exported habit.'
          : `Exported ${selected.length} habits.`,
    });
  };

  const handleExportAll = () => {
    const activeAll = habits.filter((h) => h.status !== 'deleted');
    const data = buildExportJson(activeAll, records, groups, {
      includeRecords: true,
      includeGroups: true,
    });
    downloadJsonFile(
      data,
      `table-habit-backup-${new Date().toISOString().slice(0, 10)}.json`
    );
    setSnackbar({ message: 'Exported All Habits' });
  };

  const handleImportFile = async (file: File) => {
    try {
      const text = await file.text();
      const imported = parseImportedFile(file.name, text);
      setHabits((prev) => [...prev, ...imported.habits]);
      setRecords((prev) => [...prev, ...imported.records]);
      setGroups((prev) => [...prev, ...imported.groups]);
      setSnackbar({
        message: `Imported ${imported.habits.length} habits from ${imported.source}`,
      });
    } catch (err: any) {
      setSnackbar({
        message: err?.message || 'Failed to parse import file.',
      });
    }
  };

  const handleReorderHabit = (habitUuid: string, direction: 'up' | 'down') => {
    setHabits((prev) => {
      const sorted = [...prev].sort((a, b) => a.sortPosition - b.sortPosition);
      const idx = sorted.findIndex((h) => h.uuid === habitUuid);
      if (idx === -1) return prev;
      const targetIdx = direction === 'up' ? idx - 1 : idx + 1;
      if (targetIdx < 0 || targetIdx >= sorted.length) return prev;
      const tempPos = sorted[idx].sortPosition;
      sorted[idx] = { ...sorted[idx], sortPosition: sorted[targetIdx].sortPosition };
      sorted[targetIdx] = { ...sorted[targetIdx], sortPosition: tempPos };
      return sorted;
    });
  };

  const handleBatchApply = (
    habitIds: string[],
    dateStr: string,
    action: BatchActionType,
    reason: string
  ) => {
    const nowSec = Math.floor(Date.now() / 1000);
    const idSet = new Set(habitIds);
    setRecords((prev) => {
      const remaining = prev.filter(
        (r) => !(idSet.has(r.parentUuid) && r.recordDate === dateStr)
      );
      const added: HabitRecord[] = habitIds.map((hid) => {
        const h = habits.find((item) => item.uuid === hid);
        const goal = h?.dailyGoal ?? 1;
        const extra = h?.dailyGoalExtra ?? goal * 2;

        if (action === 'skip') {
          return {
            uuid: generateUuid(),
            parentUuid: hid,
            recordDate: dateStr,
            status: 'skip',
            value: 0,
            reason,
            createTime: nowSec,
            modifyTime: nowSec,
          };
        }
        if (action === 'undo') {
          return {
            uuid: generateUuid(),
            parentUuid: hid,
            recordDate: dateStr,
            status: 'undo',
            value: 0,
            reason: '',
            createTime: nowSec,
            modifyTime: nowSec,
          };
        }
        return {
          uuid: generateUuid(),
          parentUuid: hid,
          recordDate: dateStr,
          status: 'done',
          value: action === 'extra' ? extra : goal,
          reason: '',
          createTime: nowSec,
          modifyTime: nowSec,
        };
      });
      return [...remaining, ...added];
    });
    setSnackbar({
      message: `Updated ${habitIds.length} habit${habitIds.length === 1 ? '' : 's'} for ${dateStr}`,
    });
  };

  const handleCreateGroup = (data: {
    name: string;
    desc: string;
    icon: GroupIconKey;
    colorType: HabitColorType;
  }): HabitGroup => {
    const nowSec = Math.floor(Date.now() / 1000);
    const maxPos = groups.reduce((m, g) => Math.max(m, g.sortPosition), 0);
    const newGroup: HabitGroup = {
      uuid: generateUuid(),
      name: data.name,
      desc: data.desc,
      icon: data.icon,
      colorType: data.colorType,
      sortPosition: maxPos + 1,
      createTime: nowSec,
      modifyTime: nowSec,
    };
    setGroups((prev) => [...prev, newGroup]);
    return newGroup;
  };

  const handleUpdateGroup = (
    uuid: string,
    data: {
      name: string;
      desc: string;
      icon: GroupIconKey;
      colorType: HabitColorType;
    }
  ) => {
    const nowSec = Math.floor(Date.now() / 1000);
    setGroups((prev) =>
      prev.map((g) => (g.uuid === uuid ? { ...g, ...data, modifyTime: nowSec } : g))
    );
  };

  const handleDeleteGroup = (uuid: string) => {
    const prevGroups = groups;
    const prevHabits = habits;
    setGroups((prev) => prev.filter((g) => g.uuid !== uuid));
    setHabits((prev) =>
      prev.map((h) => (h.groupId === uuid ? { ...h, groupId: null } : h))
    );
    setSnackbar({
      message: 'Group deleted',
      undoFn: () => {
        setGroups(prevGroups);
        setHabits(prevHabits);
      },
    });
  };

  const handleReorderGroup = (uuid: string, direction: 'up' | 'down') => {
    setGroups((prev) => {
      const sorted = [...prev].sort((a, b) => a.sortPosition - b.sortPosition);
      const idx = sorted.findIndex((g) => g.uuid === uuid);
      if (idx === -1) return prev;
      const targetIdx = direction === 'up' ? idx - 1 : idx + 1;
      if (targetIdx < 0 || targetIdx >= sorted.length) return prev;
      const tempPos = sorted[idx].sortPosition;
      sorted[idx] = { ...sorted[idx], sortPosition: sorted[targetIdx].sortPosition };
      sorted[targetIdx] = { ...sorted[targetIdx], sortPosition: tempPos };
      return sorted;
    });
  };

  const detailHabit = detailHabitUuid
    ? habits.find((h) => h.uuid === detailHabitUuid)
    : undefined;

  return (
    <div className="h-screen flex flex-col bg-[var(--m3-surface)] text-[var(--m3-on-surface)] overflow-hidden">
      {/* Main Content Area */}
      <main className="flex-1 min-h-0 flex flex-col overflow-hidden">
        {detailHabit ? (
          <HabitDetailView
            habit={detailHabit}
            records={records.filter((r) => r.parentUuid === detailHabit.uuid)}
            groups={groups}
            firstDayOfWeek={settings.firstDayOfWeek}
            isDark={isDark}
            scoreSummary={
              scoreMap.get(detailHabit.uuid) ??
              calculateHabitScoreSummary(detailHabit, [], settings.firstDayOfWeek)
            }
            onBack={() => setDetailHabitUuid(null)}
            onEdit={() => setEditModalState({ habit: detailHabit })}
            onClone={() => setEditModalState({ habit: detailHabit, isClone: true })}
            onArchiveToggle={() =>
              handleArchiveHabits(
                [detailHabit.uuid],
                detailHabit.status !== 'archived'
              )
            }
            onExport={() => handleExportHabits([detailHabit.uuid])}
            onDelete={() => handleDeleteHabits([detailHabit.uuid])}
            onOpenRecordDialog={(habit, dateStr) =>
              setRecordDialogState({ habit, dateStr })
            }
          />
        ) : activeTab === 'habits' ? (
          <HabitsTableView
            habits={habits}
            records={records}
            groups={groups}
            settings={settings}
            isDark={isDark}
            scoreMap={scoreMap}
            onUpdateSettings={updateSettings}
            onQuickCheckIn={handleQuickCheckIn}
            onOpenRecordDialog={(habit, dateStr) =>
              setRecordDialogState({ habit, dateStr })
            }
            onOpenHabitDetail={(habit) => setDetailHabitUuid(habit.uuid)}
            onOpenNewHabit={() => setEditModalState({})}
            onOpenSettings={() => setShowSettings(true)}
            onOpenBatchCheckIn={(ids) => setBatchCheckInIds(ids)}
            onOpenMoveGroup={(ids) => setMoveGroupIds(ids)}
            onArchiveHabits={handleArchiveHabits}
            onDeleteHabits={handleDeleteHabits}
            onExportHabits={handleExportHabits}
            onReorderHabit={handleReorderHabit}
          />
        ) : (
          <TodayView
            habits={habits}
            records={records}
            isDark={isDark}
            scoreMap={scoreMap}
            onQuickCheckIn={handleQuickCheckIn}
            onOpenRecordDialog={(habit, dateStr) =>
              setRecordDialogState({ habit, dateStr })
            }
            onOpenHabitDetail={(habit) => setDetailHabitUuid(habit.uuid)}
            onOpenSettings={() => setShowSettings(true)}
          />
        )}
      </main>

      {/* Bottom Navigation Bar (hidden on Habit Detail view) */}
      {!detailHabit && (
        <nav className="shrink-0 bg-[var(--m3-surface-container-low)] border-t border-[var(--m3-outline-variant)]/30 px-4 py-1.5 z-20">
          <div className="max-w-md mx-auto grid grid-cols-2 gap-4">
            <button
              type="button"
              onClick={() => setActiveTab('habits')}
              className="flex flex-col items-center justify-center py-1 gap-1 cursor-pointer group"
            >
              <span
                className={`px-5 py-1 rounded-full transition-colors ${
                  activeTab === 'habits'
                    ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)]'
                    : 'text-[var(--m3-on-surface-variant)] group-hover:bg-[var(--m3-surface-container)]'
                }`}
              >
                <Home className="w-5 h-5" />
              </span>
              <span
                className={`text-xs ${
                  activeTab === 'habits'
                    ? 'font-semibold text-[var(--m3-on-surface)]'
                    : 'text-[var(--m3-on-surface-variant)]'
                }`}
              >
                Habits
              </span>
            </button>

            <button
              type="button"
              onClick={() => setActiveTab('today')}
              className="flex flex-col items-center justify-center py-1 gap-1 cursor-pointer group"
            >
              <span
                className={`px-5 py-1 rounded-full transition-colors ${
                  activeTab === 'today'
                    ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)]'
                    : 'text-[var(--m3-on-surface-variant)] group-hover:bg-[var(--m3-surface-container)]'
                }`}
              >
                <CalendarCheck className="w-5 h-5" />
              </span>
              <span
                className={`text-xs ${
                  activeTab === 'today'
                    ? 'font-semibold text-[var(--m3-on-surface)]'
                    : 'text-[var(--m3-on-surface-variant)]'
                }`}
              >
                Today
              </span>
            </button>
          </div>
        </nav>
      )}

      {/* Detailed Record Modal */}
      {recordDialogState && (
        <RecordDialog
          habit={recordDialogState.habit}
          dateStr={recordDialogState.dateStr}
          existingRecord={records.find(
            (r) =>
              r.parentUuid === recordDialogState.habit.uuid &&
              r.recordDate === recordDialogState.dateStr
          )}
          habitColor={
            resolveHabitColor(
              recordDialogState.habit.colorType,
              recordDialogState.habit.customColor,
              isDark
            ).main
          }
          onSave={(status, value, reason) => {
            upsertRecord(
              recordDialogState.habit.uuid,
              recordDialogState.dateStr,
              status,
              value,
              reason
            );
            setRecordDialogState(null);
          }}
          onClose={() => setRecordDialogState(null)}
        />
      )}

      {/* Create / Edit Habit Modal */}
      {editModalState && (
        <HabitEditModal
          initialHabit={editModalState.habit}
          isClone={editModalState.isClone}
          groups={groups}
          isDark={isDark}
          onCreateGroupInline={(name) =>
            handleCreateGroup({
              name,
              desc: '',
              icon: 'folder',
              colorType: 'cc6',
            })
          }
          onSave={handleSaveHabit}
          onClose={() => setEditModalState(null)}
        />
      )}

      {/* Batch Check-in Modal */}
      {batchCheckInIds && (
        <BatchCheckInModal
          selectedHabits={habits.filter((h) => batchCheckInIds.includes(h.uuid))}
          records={records}
          isDark={isDark}
          scoreMap={scoreMap}
          onApply={handleBatchApply}
          onClose={() => setBatchCheckInIds(null)}
        />
      )}

      {/* Move Group Modal */}
      {moveGroupIds && (
        <MoveGroupModal
          selectedCount={moveGroupIds.length}
          groups={groups}
          isDark={isDark}
          onMove={(targetGroupId) => {
            const set = new Set(moveGroupIds);
            setHabits((prev) =>
              prev.map((h) =>
                set.has(h.uuid) ? { ...h, groupId: targetGroupId } : h
              )
            );
            const gName = targetGroupId
              ? groups.find((g) => g.uuid === targetGroupId)?.name
              : null;
            setSnackbar({
              message: gName
                ? `Moved ${moveGroupIds.length} habit(s) to "${gName}"`
                : `Removed group from ${moveGroupIds.length} habit(s)`,
            });
          }}
          onClose={() => setMoveGroupIds(null)}
        />
      )}

      {/* Manage Groups Modal */}
      {showManageGroups && (
        <GroupManageModal
          groups={groups}
          habitCountsByGroup={habitCountsByGroup}
          isDark={isDark}
          onCreateGroup={(data) => {
            handleCreateGroup(data);
          }}
          onUpdateGroup={handleUpdateGroup}
          onDeleteGroup={handleDeleteGroup}
          onReorderGroup={handleReorderGroup}
          onClose={() => setShowManageGroups(false)}
        />
      )}

      {/* Settings Modal */}
      {showSettings && (
        <SettingsModal
          settings={settings}
          onUpdateSettings={updateSettings}
          onOpenManageGroups={() => {
            setShowSettings(false);
            setShowManageGroups(true);
          }}
          onExportAll={handleExportAll}
          onImportFile={handleImportFile}
          onResetSampleData={() => {
            setConfirmAction({
              title: 'Restore Sample Data?',
              message:
                'This will replace your current habits and records with the default Table Habit demo data.',
              confirmLabel: 'Restore',
              onConfirm: () => {
                const sample = createSampleData();
                setHabits(sample.habits);
                setRecords(sample.records);
                setGroups(sample.groups);
                setDetailHabitUuid(null);
                setShowSettings(false);
                setSnackbar({ message: 'Restored sample demo data' });
              },
            });
          }}
          onClose={() => setShowSettings(false)}
        />
      )}

      {/* Confirmation Dialog */}
      {confirmAction && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4"
          onClick={() => setConfirmAction(null)}
        >
          <div
            className="w-full max-w-xs rounded-3xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/40 shadow-2xl p-6 space-y-4"
            onClick={(e) => e.stopPropagation()}
          >
            <h3 className="text-lg font-semibold">{confirmAction.title}</h3>
            <p className="text-sm text-[var(--m3-on-surface-variant)]">
              {confirmAction.message}
            </p>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setConfirmAction(null)}
                className="px-4 py-2 rounded-full text-sm font-medium hover:bg-[var(--m3-surface-container)]"
              >
                Cancel
              </button>
              <button
                type="button"
                onClick={() => {
                  confirmAction.onConfirm();
                  setConfirmAction(null);
                }}
                className="px-5 py-2 rounded-full text-sm font-medium bg-red-600 text-white hover:bg-red-700"
              >
                {confirmAction.confirmLabel}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Snackbar */}
      {snackbar && (
        <div className="fixed bottom-20 left-1/2 -translate-x-1/2 z-50 flex items-center gap-4 px-4 py-3 rounded-2xl bg-neutral-900 dark:bg-neutral-100 text-white dark:text-neutral-900 shadow-xl text-sm max-w-sm">
          <span className="truncate">{snackbar.message}</span>
          {snackbar.undoFn && (
            <button
              type="button"
              onClick={() => {
                snackbar.undoFn?.();
                setSnackbar(null);
              }}
              className="font-semibold text-blue-300 dark:text-blue-700 shrink-0 hover:underline"
            >
              UNDO
            </button>
          )}
        </div>
      )}
    </div>
  );
}

export default App;
