export type HabitType = 'positive' | 'negative';
export type HabitStatus = 'activated' | 'archived' | 'deleted';
export type HabitFrequencyType = 'daily' | 'weekly' | 'monthly' | 'custom';
export type HabitRecordStatus = 'done' | 'skip' | 'undo';

export type HabitColorType =
  | 'cc1'
  | 'cc2'
  | 'cc3'
  | 'cc4'
  | 'cc5'
  | 'cc6'
  | 'cc7'
  | 'cc8'
  | 'cc9'
  | 'cc10'
  | 'custom';

export interface Habit {
  uuid: string;
  name: string;
  desc: string;
  type: HabitType;
  status: HabitStatus;
  colorType: HabitColorType;
  customColor?: string;
  dailyGoal: number;
  dailyGoalUnit: string;
  dailyGoalExtra?: number;
  freqType: HabitFrequencyType;
  freqValue: number; // e.g., 3 times per week/month/customDays
  freqDays: number;  // used when freqType === 'custom'
  startDate: string; // YYYY-MM-DD
  targetDays: number;
  remindTime?: string; // HH:mm
  remindQuestion?: string;
  sortPosition: number;
  groupId?: string | null;
  createTime: number; // unix seconds
  modifyTime: number; // unix seconds
}

export interface HabitRecord {
  uuid: string;
  parentUuid: string;
  recordDate: string; // YYYY-MM-DD
  status: HabitRecordStatus;
  value: number;
  reason: string;
  createTime: number;
  modifyTime: number;
}

export type GroupIconKey =
  | 'folder'
  | 'star'
  | 'heart'
  | 'flame'
  | 'book'
  | 'dumbbell'
  | 'leaf'
  | 'music'
  | 'code'
  | 'coffee'
  | 'sun'
  | 'target';

export interface HabitGroup {
  uuid: string;
  name: string;
  desc: string;
  icon: GroupIconKey;
  colorType: HabitColorType;
  customColor?: string;
  sortPosition: number;
  createTime: number;
  modifyTime: number;
}

export type SortType = 'manual' | 'name' | 'color' | 'rate' | 'startDate' | 'status';
export type GroupSortType = 'none' | 'manual' | 'name' | 'color' | 'createDate' | 'habitCount';
export type ThemeMode = 'light' | 'dark' | 'system';

export interface AppSettings {
  themeMode: ThemeMode;
  themeColor: string;
  firstDayOfWeek: 0 | 1 | 6; // 0 = Sun, 1 = Mon, 6 = Sat
  compactUI: boolean;
  tapToToggle: boolean;
  tableExpanded: boolean;
  showArchived: boolean;
  showCompleted: boolean;
  sortType: SortType;
  sortReverse: boolean;
  groupSortType: GroupSortType;
  collapsedGroups: string[];
}

export interface TableHabitExportData {
  version: number;
  exportedAt: string;
  habits: Habit[];
  records: HabitRecord[];
  groups: HabitGroup[];
}
