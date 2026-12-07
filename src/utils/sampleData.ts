import { AppSettings, Habit, HabitGroup, HabitRecord } from '../types/habit';
import { addDays, generateUuid, getTodayStr } from './date';

export function createSampleData(): {
  habits: Habit[];
  records: HabitRecord[];
  groups: HabitGroup[];
} {
  const today = getTodayStr();
  const nowSec = Math.floor(Date.now() / 1000);

  const healthGroupId = generateUuid();
  const growthGroupId = generateUuid();
  const mindfulnessGroupId = generateUuid();

  const groups: HabitGroup[] = [
    {
      uuid: healthGroupId,
      name: 'Health & Fitness',
      desc: 'Daily physical activity and nutrition habits',
      icon: 'dumbbell',
      colorType: 'cc4',
      sortPosition: 1,
      createTime: nowSec - 86400 * 90,
      modifyTime: nowSec,
    },
    {
      uuid: growthGroupId,
      name: 'Learning & Focus',
      desc: 'Skill building and deep work',
      icon: 'book',
      colorType: 'cc3',
      sortPosition: 2,
      createTime: nowSec - 86400 * 90,
      modifyTime: nowSec,
    },
    {
      uuid: mindfulnessGroupId,
      name: 'Mindfulness',
      desc: 'Rest, calm, and intentional living',
      icon: 'leaf',
      colorType: 'cc7',
      sortPosition: 3,
      createTime: nowSec - 86400 * 90,
      modifyTime: nowSec,
    },
  ];

  const h1 = generateUuid();
  const h2 = generateUuid();
  const h3 = generateUuid();
  const h4 = generateUuid();
  const h5 = generateUuid();

  const habits: Habit[] = [
    {
      uuid: h1,
      name: 'Morning Run',
      desc: '- [x] Stretch 5 mins before running\n- [ ] Keep steady pace for 5 km',
      type: 'positive',
      status: 'activated',
      colorType: 'cc6',
      dailyGoal: 5,
      dailyGoalUnit: 'km',
      dailyGoalExtra: 10,
      freqType: 'weekly',
      freqValue: 4,
      freqDays: 7,
      startDate: addDays(today, -65),
      targetDays: 66,
      remindTime: '07:00',
      remindQuestion: 'Did you go for your morning run?',
      sortPosition: 1,
      groupId: healthGroupId,
      createTime: nowSec - 86400 * 65,
      modifyTime: nowSec,
    },
    {
      uuid: h2,
      name: 'Study English',
      desc: '- [ ] Review 10 flashcards\n- [ ] Practice reading & listening',
      type: 'positive',
      status: 'activated',
      colorType: 'cc3',
      dailyGoal: 10,
      dailyGoalUnit: 'Card',
      dailyGoalExtra: 30,
      freqType: 'custom',
      freqValue: 5,
      freqDays: 7,
      startDate: addDays(today, -75),
      targetDays: 100,
      remindTime: '20:30',
      remindQuestion: 'Did you review your cards today?',
      sortPosition: 2,
      groupId: growthGroupId,
      createTime: nowSec - 86400 * 75,
      modifyTime: nowSec,
    },
    {
      uuid: h3,
      name: 'Take a 5-minute walk',
      desc: 'Step outside for fresh air and sunlight.',
      type: 'positive',
      status: 'activated',
      colorType: 'cc4',
      dailyGoal: 1,
      dailyGoalUnit: 'session',
      dailyGoalExtra: 3,
      freqType: 'daily',
      freqValue: 1,
      freqDays: 1,
      startDate: addDays(today, -45),
      targetDays: 30,
      sortPosition: 3,
      groupId: healthGroupId,
      createTime: nowSec - 86400 * 45,
      modifyTime: nowSec,
    },
    {
      uuid: h4,
      name: 'Meditation',
      desc: '10-minute guided breathing before sleep.',
      type: 'positive',
      status: 'activated',
      colorType: 'cc8',
      dailyGoal: 10,
      dailyGoalUnit: 'min',
      dailyGoalExtra: 20,
      freqType: 'daily',
      freqValue: 1,
      freqDays: 1,
      startDate: addDays(today, -50),
      targetDays: 66,
      remindTime: '22:00',
      sortPosition: 4,
      groupId: mindfulnessGroupId,
      createTime: nowSec - 86400 * 50,
      modifyTime: nowSec,
    },
    {
      uuid: h5,
      name: 'No Late Snacks',
      desc: 'Avoid sugary snacks after 9:00 PM.',
      type: 'negative',
      status: 'activated',
      colorType: 'cc1',
      dailyGoal: 0,
      dailyGoalUnit: 'snacks',
      dailyGoalExtra: 2,
      freqType: 'daily',
      freqValue: 1,
      freqDays: 1,
      startDate: addDays(today, -40),
      targetDays: 30,
      sortPosition: 5,
      groupId: null,
      createTime: nowSec - 86400 * 40,
      modifyTime: nowSec,
    },
  ];

  const records: HabitRecord[] = [];
  const pushRec = (
    parentUuid: string,
    daysAgo: number,
    status: HabitRecord['status'],
    value: number,
    reason = ''
  ) => {
    records.push({
      uuid: generateUuid(),
      parentUuid,
      recordDate: addDays(today, -daysAgo),
      status,
      value,
      reason,
      createTime: nowSec - 86400 * daysAgo,
      modifyTime: nowSec - 86400 * daysAgo,
    });
  };

  // Deterministic realistic history for Morning Run (65 days)
  for (let i = 65; i >= 1; i--) {
    if (i % 7 === 1 || i % 7 === 3 || i % 7 === 5 || i % 7 === 0) {
      const val = i % 14 === 0 ? 8 : 5;
      pushRec(h1, i, 'done', val);
    } else if (i === 12) {
      pushRec(h1, i, 'skip', 0, 'Rainy morning');
    }
  }

  // Study English (75 days)
  for (let i = 75; i >= 1; i--) {
    if (i % 6 === 0) {
      pushRec(h2, i, 'skip', 0, 'Rest day');
    } else if (i % 9 === 0) {
      pushRec(h2, i, 'done', 6); // partial
    } else if (i % 4 === 0) {
      pushRec(h2, i, 'done', 20); // overfulfilled
    } else if (i !== 2) {
      pushRec(h2, i, 'done', 10);
    }
  }
  pushRec(h2, 1, 'done', 15);

  // Take a 5-minute walk (45 days)
  for (let i = 45; i >= 1; i--) {
    if (i === 3 || i === 19) {
      pushRec(h3, i, 'undo', 0);
    } else if (i % 5 === 0) {
      pushRec(h3, i, 'done', 2);
    } else {
      pushRec(h3, i, 'done', 1);
    }
  }

  // Meditation (50 days)
  for (let i = 50; i >= 1; i--) {
    if (i % 8 === 0) {
      pushRec(h4, i, 'skip', 0, 'Late travel');
    } else if (i === 5) {
      pushRec(h4, i, 'done', 5);
    } else {
      pushRec(h4, i, 'done', i % 3 === 0 ? 15 : 10);
    }
  }

  // No Late Snacks (negative habit, 40 days)
  for (let i = 40; i >= 1; i--) {
    if (i === 4 || i === 15 || i === 27) {
      pushRec(h5, i, 'done', 1); // violated threshold
    } else {
      pushRec(h5, i, 'done', 0); // clean day
    }
  }

  return { habits, records, groups };
}

export const DEFAULT_SETTINGS: AppSettings = {
  themeMode: 'system',
  themeColor: '#3b5ba9',
  firstDayOfWeek: 1,
  compactUI: false,
  tapToToggle: true,
  tableExpanded: false,
  showArchived: false,
  showCompleted: true,
  sortType: 'manual',
  sortReverse: false,
  groupSortType: 'manual',
  collapsedGroups: [],
};
