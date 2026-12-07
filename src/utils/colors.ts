import { HabitColorType } from '../types/habit';

export interface HabitColorPalette {
  id: HabitColorType;
  label: string;
  light: string;
  dark: string;
  containerLight: string;
  containerDark: string;
}

// Built-in Table Habit Material 3 color palette (cc1..cc10)
export const BUILT_IN_COLORS: HabitColorPalette[] = [
  {
    id: 'cc1',
    label: 'Crimson',
    light: '#c93838',
    dark: '#ffb4ab',
    containerLight: '#ffdad6',
    containerDark: '#93000a',
  },
  {
    id: 'cc2',
    label: 'Coral',
    light: '#c04f29',
    dark: '#ffb59b',
    containerLight: '#ffdbcf',
    containerDark: '#8b2e0c',
  },
  {
    id: 'cc3',
    label: 'Amber',
    light: '#9e7400',
    dark: '#f2c14e',
    containerLight: '#ffdf93',
    containerDark: '#745400',
  },
  {
    id: 'cc4',
    label: 'Forest',
    light: '#3b7d3c',
    dark: '#8dd889',
    containerLight: '#c4f1be',
    containerDark: '#1b5e20',
  },
  {
    id: 'cc5',
    label: 'Teal',
    light: '#00796b',
    dark: '#7ad8cc',
    containerLight: '#b2dfdb',
    containerDark: '#004d40',
  },
  {
    id: 'cc6',
    label: 'Cobalt',
    light: '#2962a8',
    dark: '#a8c7fa',
    containerLight: '#d3e3fd',
    containerDark: '#0842a0',
  },
  {
    id: 'cc7',
    label: 'Indigo',
    light: '#5a4eb8',
    dark: '#c4beff',
    containerLight: '#e4dfff',
    containerDark: '#41349f',
  },
  {
    id: 'cc8',
    label: 'Orchid',
    light: '#943c96',
    dark: '#f5a9f7',
    containerLight: '#ffd6fd',
    containerDark: '#6f1f72',
  },
  {
    id: 'cc9',
    label: 'Rose',
    light: '#ad2f63',
    dark: '#ffb0cb',
    containerLight: '#ffd9e3',
    containerDark: '#881147',
  },
  {
    id: 'cc10',
    label: 'Slate',
    light: '#536478',
    dark: '#b9cadf',
    containerLight: '#d7e3f1',
    containerDark: '#3b4b5d',
  },
];

export const THEME_ACCENT_PRESETS = [
  { name: 'Table Blue', color: '#3b5ba9' },
  { name: 'Teal', color: '#00796b' },
  { name: 'Indigo', color: '#5a4eb8' },
  { name: 'Forest', color: '#3b7d3c' },
  { name: 'Amber', color: '#9e7400' },
  { name: 'Crimson', color: '#c93838' },
  { name: 'Orchid', color: '#943c96' },
];

export function resolveHabitColor(
  colorType: HabitColorType,
  customColor: string | undefined,
  isDark: boolean
): {
  main: string;
  container: string;
  label: string;
} {
  if (colorType === 'custom' && customColor) {
    return {
      main: customColor,
      container: hexWithAlpha(customColor, isDark ? 0.25 : 0.16),
      label: customColor.toUpperCase(),
    };
  }
  const found = BUILT_IN_COLORS.find((c) => c.id === colorType) ?? BUILT_IN_COLORS[5];
  return {
    main: isDark ? found.dark : found.light,
    container: isDark ? found.containerDark : found.containerLight,
    label: found.label,
  };
}

export function hexWithAlpha(hex: string, alpha: number): string {
  const clean = hex.replace('#', '');
  const full =
    clean.length === 3
      ? clean
          .split('')
          .map((c) => c + c)
          .join('')
      : clean.slice(0, 6);
  const num = parseInt(full, 16);
  if (Number.isNaN(num)) return `rgba(59, 91, 169, ${alpha})`;
  const r = (num >> 16) & 255;
  const g = (num >> 8) & 255;
  const b = num & 255;
  return `rgba(${r}, ${g}, ${b}, ${alpha})`;
}
