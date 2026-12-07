import {
  AppSettings,
  Habit,
  HabitColorType,
  HabitGroup,
  HabitRecord,
  TableHabitExportData,
} from '../types/habit';
import { generateUuid, getTodayStr } from './date';
import { createSampleData, DEFAULT_SETTINGS } from './sampleData';

const STORAGE_KEY = 'table_habit_state_v1';

export interface StoredAppState {
  habits: Habit[];
  records: HabitRecord[];
  groups: HabitGroup[];
  settings: AppSettings;
}

export function loadAppState(): StoredAppState {
  try {
    const raw = localStorage.getItem(STORAGE_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as Partial<StoredAppState>;
      if (Array.isArray(parsed.habits) && Array.isArray(parsed.records)) {
        return {
          habits: parsed.habits,
          records: parsed.records,
          groups: Array.isArray(parsed.groups) ? parsed.groups : [],
          settings: { ...DEFAULT_SETTINGS, ...(parsed.settings ?? {}) },
        };
      }
    }
  } catch (e) {
    console.warn('Failed to parse stored Table Habit state, loading defaults', e);
  }

  const sample = createSampleData();
  const initial: StoredAppState = {
    habits: sample.habits,
    records: sample.records,
    groups: sample.groups,
    settings: DEFAULT_SETTINGS,
  };
  saveAppState(initial);
  return initial;
}

export function saveAppState(state: StoredAppState): void {
  try {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
  } catch (e) {
    console.warn('Failed to persist state to localStorage', e);
  }
}

export function buildExportJson(
  habits: Habit[],
  records: HabitRecord[],
  groups: HabitGroup[],
  options: { includeRecords: boolean; includeGroups: boolean }
): TableHabitExportData {
  const habitIds = new Set(habits.map((h) => h.uuid));
  const groupIds = new Set(habits.map((h) => h.groupId).filter(Boolean) as string[]);
  return {
    version: 1,
    exportedAt: new Date().toISOString(),
    habits,
    records: options.includeRecords
      ? records.filter((r) => habitIds.has(r.parentUuid))
      : [],
    groups: options.includeGroups
      ? groups.filter((g) => groupIds.has(g.uuid) || habits.length > 0)
      : [],
  };
}

export function downloadJsonFile(data: unknown, filename: string): void {
  const blob = new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = filename;
  document.body.appendChild(a);
  a.click();
  document.body.removeChild(a);
  URL.revokeObjectURL(url);
}

/**
 * Parses Table Habit JSON export OR Loop Habit Tracker Habits.csv.
 */
export function parseImportedFile(
  filename: string,
  content: string
): { habits: Habit[]; records: HabitRecord[]; groups: HabitGroup[]; source: string } {
  const nowSec = Math.floor(Date.now() / 1000);
  const trimmed = content.trim();

  if (filename.toLowerCase().endsWith('.json') || trimmed.startsWith('{') || trimmed.startsWith('[')) {
    const parsed = JSON.parse(trimmed);
    const rawHabits: any[] = Array.isArray(parsed) ? parsed : parsed.habits ?? [];
    const rawRecords: any[] = Array.isArray(parsed) ? [] : parsed.records ?? [];
    const rawGroups: any[] = Array.isArray(parsed) ? [] : parsed.groups ?? [];

    const groupUuidMap = new Map<string, string>();
    const groups: HabitGroup[] = rawGroups.map((g, idx) => {
      const oldId = String(g.uuid ?? idx);
      const newId = generateUuid();
      groupUuidMap.set(oldId, newId);
      return {
        uuid: newId,
        name: String(g.name || 'Imported Group'),
        desc: String(g.desc || ''),
        icon: g.icon || 'folder',
        colorType: (g.colorType as HabitColorType) || 'cc6',
        customColor: g.customColor,
        sortPosition: Number(g.sortPosition ?? idx + 1),
        createTime: Number(g.createTime ?? nowSec),
        modifyTime: nowSec,
      };
    });

    const habitUuidMap = new Map<string, string>();
    const habits: Habit[] = rawHabits.map((h, idx) => {
      const oldId = String(h.uuid ?? idx);
      const newId = generateUuid();
      habitUuidMap.set(oldId, newId);
      return {
        uuid: newId,
        name: String(h.name || 'Imported Habit'),
        desc: String(h.desc || ''),
        type: h.type === 'negative' || h.type === 2 ? 'negative' : 'positive',
        status: h.status === 'archived' ? 'archived' : 'activated',
        colorType: (h.colorType as HabitColorType) || (`cc${(idx % 10) + 1}` as HabitColorType),
        customColor: h.customColor,
        dailyGoal: Number(h.dailyGoal ?? h.daily_goal ?? 1),
        dailyGoalUnit: String(h.dailyGoalUnit ?? h.daily_goal_unit ?? ''),
        dailyGoalExtra: h.dailyGoalExtra !== undefined ? Number(h.dailyGoalExtra) : undefined,
        freqType: h.freqType || 'daily',
        freqValue: Number(h.freqValue ?? 1),
        freqDays: Number(h.freqDays ?? 1),
        startDate: String(h.startDate || getTodayStr()),
        targetDays: Number(h.targetDays ?? 66),
        remindTime: h.remindTime,
        remindQuestion: h.remindQuestion,
        sortPosition: Number(h.sortPosition ?? idx + 1),
        groupId: h.groupId ? groupUuidMap.get(String(h.groupId)) ?? null : null,
        createTime: Number(h.createTime ?? nowSec),
        modifyTime: nowSec,
      };
    });

    const records: HabitRecord[] = rawRecords
      .filter((r) => habitUuidMap.has(String(r.parentUuid)))
      .map((r) => ({
        uuid: generateUuid(),
        parentUuid: habitUuidMap.get(String(r.parentUuid))!,
        recordDate: String(r.recordDate),
        status: r.status === 'skip' || r.status === 'undo' ? r.status : 'done',
        value: Number(r.value ?? 1),
        reason: String(r.reason ?? ''),
        createTime: Number(r.createTime ?? nowSec),
        modifyTime: nowSec,
      }));

    if (habits.length === 0) {
      throw new Error('No habits found in the import file.');
    }
    return { habits, records, groups, source: 'Table Habit JSON' };
  }

  // Loop Habit Tracker CSV support (Name,Question,Description,FrequencyNumerator,FrequencyDenominator,Color,...)
  const lines = trimmed.split(/\r?\n/).filter((l) => l.trim().length > 0);
  if (lines.length < 2) {
    throw new Error('No habits found in the CSV file.');
  }
  const headers = lines[0].split(',').map((h) => h.trim().toLowerCase());
  const nameIdx = headers.findIndex((h) => h === 'name');
  if (nameIdx === -1) {
    throw new Error('Failed to parse import file: missing Name column.');
  }
  const descIdx = headers.findIndex((h) => h === 'description');
  const qIdx = headers.findIndex((h) => h === 'question');
  const numIdx = headers.findIndex((h) => h.includes('numerator'));
  const denIdx = headers.findIndex((h) => h.includes('denominator'));

  const habits: Habit[] = lines.slice(1).map((line, idx) => {
    const cols = line.split(',').map((c) => c.trim().replace(/^"|"$/g, ''));
    const freqNum = numIdx >= 0 ? Math.max(1, Number(cols[numIdx]) || 1) : 1;
    const freqDen = denIdx >= 0 ? Math.max(1, Number(cols[denIdx]) || 1) : 1;
    return {
      uuid: generateUuid(),
      name: cols[nameIdx] || `Habit ${idx + 1}`,
      desc: descIdx >= 0 ? cols[descIdx] || '' : '',
      type: 'positive',
      status: 'activated',
      colorType: `cc${(idx % 10) + 1}` as HabitColorType,
      dailyGoal: 1,
      dailyGoalUnit: '',
      freqType: freqNum === 1 && freqDen === 1 ? 'daily' : 'custom',
      freqValue: freqNum,
      freqDays: freqDen,
      startDate: getTodayStr(),
      targetDays: 66,
      remindQuestion: qIdx >= 0 ? cols[qIdx] || '' : '',
      sortPosition: idx + 1,
      groupId: null,
      createTime: nowSec,
      modifyTime: nowSec,
    };
  });

  return { habits, records: [], groups: [], source: 'Loop Habit Tracker' };
}
