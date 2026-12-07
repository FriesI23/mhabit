import React from 'react';
import {
  BookOpen,
  Code2,
  Coffee,
  Dumbbell,
  Flame,
  Folder,
  Heart,
  Leaf,
  Music,
  Star,
  Sun,
  Target,
} from 'lucide-react';
import { GroupIconKey } from '../types/habit';

interface GroupIconProps {
  icon: GroupIconKey;
  className?: string;
  style?: React.CSSProperties;
}

export const GROUP_ICON_OPTIONS: { key: GroupIconKey; label: string }[] = [
  { key: 'folder', label: 'Folder' },
  { key: 'star', label: 'Star' },
  { key: 'heart', label: 'Heart' },
  { key: 'flame', label: 'Streak' },
  { key: 'book', label: 'Study' },
  { key: 'dumbbell', label: 'Fitness' },
  { key: 'leaf', label: 'Wellness' },
  { key: 'music', label: 'Creative' },
  { key: 'code', label: 'Work' },
  { key: 'coffee', label: 'Routine' },
  { key: 'sun', label: 'Morning' },
  { key: 'target', label: 'Goal' },
];

export const GroupIcon: React.FC<GroupIconProps> = ({ icon, className = 'w-4 h-4', style }) => {
  switch (icon) {
    case 'star':
      return <Star className={className} style={style} />;
    case 'heart':
      return <Heart className={className} style={style} />;
    case 'flame':
      return <Flame className={className} style={style} />;
    case 'book':
      return <BookOpen className={className} style={style} />;
    case 'dumbbell':
      return <Dumbbell className={className} style={style} />;
    case 'leaf':
      return <Leaf className={className} style={style} />;
    case 'music':
      return <Music className={className} style={style} />;
    case 'code':
      return <Code2 className={className} style={style} />;
    case 'coffee':
      return <Coffee className={className} style={style} />;
    case 'sun':
      return <Sun className={className} style={style} />;
    case 'target':
      return <Target className={className} style={style} />;
    case 'folder':
    default:
      return <Folder className={className} style={style} />;
  }
};
