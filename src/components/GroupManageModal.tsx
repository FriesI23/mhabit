import React, { useState } from 'react';
import { ArrowDown, ArrowUp, Check, Pencil, Plus, Trash2, X } from 'lucide-react';
import { GroupIconKey, HabitColorType, HabitGroup } from '../types/habit';
import { BUILT_IN_COLORS, resolveHabitColor } from '../utils/colors';
import { GROUP_ICON_OPTIONS, GroupIcon } from './GroupIcon';

interface GroupManageModalProps {
  groups: HabitGroup[];
  habitCountsByGroup: Map<string, number>;
  isDark: boolean;
  onCreateGroup: (data: {
    name: string;
    desc: string;
    icon: GroupIconKey;
    colorType: HabitColorType;
  }) => void;
  onUpdateGroup: (
    uuid: string,
    data: {
      name: string;
      desc: string;
      icon: GroupIconKey;
      colorType: HabitColorType;
    }
  ) => void;
  onDeleteGroup: (uuid: string) => void;
  onReorderGroup: (uuid: string, direction: 'up' | 'down') => void;
  onClose: () => void;
}

export const GroupManageModal: React.FC<GroupManageModalProps> = ({
  groups,
  habitCountsByGroup,
  isDark,
  onCreateGroup,
  onUpdateGroup,
  onDeleteGroup,
  onReorderGroup,
  onClose,
}) => {
  const [editingGroup, setEditingGroup] = useState<HabitGroup | null>(null);
  const [isCreating, setIsCreating] = useState(false);

  const [name, setName] = useState('');
  const [desc, setDesc] = useState('');
  const [icon, setIcon] = useState<GroupIconKey>('folder');
  const [colorType, setColorType] = useState<HabitColorType>('cc6');

  const openCreate = () => {
    setIsCreating(true);
    setEditingGroup(null);
    setName('');
    setDesc('');
    setIcon('folder');
    setColorType('cc6');
  };

  const openEdit = (g: HabitGroup) => {
    setIsCreating(false);
    setEditingGroup(g);
    setName(g.name);
    setDesc(g.desc);
    setIcon(g.icon);
    setColorType(g.colorType);
  };

  const handleSaveForm = (e: React.FormEvent) => {
    e.preventDefault();
    if (!name.trim()) return;
    if (isCreating) {
      onCreateGroup({ name: name.trim(), desc: desc.trim(), icon, colorType });
    } else if (editingGroup) {
      onUpdateGroup(editingGroup.uuid, {
        name: name.trim(),
        desc: desc.trim(),
        icon,
        colorType,
      });
    }
    setIsCreating(false);
    setEditingGroup(null);
  };

  const sortedGroups = [...groups].sort((a, b) => a.sortPosition - b.sortPosition);

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4">
      <div className="w-full max-w-md max-h-[88vh] rounded-3xl bg-[var(--m3-surface)] border border-[var(--m3-outline-variant)]/40 shadow-2xl flex flex-col overflow-hidden">
        <div className="flex items-center justify-between px-5 py-4 border-b border-[var(--m3-outline-variant)]/30">
          <h2 className="text-lg font-semibold">Manage Groups</h2>
          <div className="flex items-center gap-1">
            {!isCreating && !editingGroup && (
              <button
                type="button"
                onClick={openCreate}
                className="p-2 rounded-full bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] hover:opacity-90"
                title="Create Group"
              >
                <Plus className="w-4 h-4" />
              </button>
            )}
            <button
              type="button"
              onClick={onClose}
              className="p-2 rounded-full hover:bg-[var(--m3-surface-container)]"
            >
              <X className="w-4 h-4" />
            </button>
          </div>
        </div>

        <div className="flex-1 overflow-y-auto p-5">
          {isCreating || editingGroup ? (
            <form onSubmit={handleSaveForm} className="space-y-4">
              <h3 className="text-sm font-semibold">
                {isCreating ? 'Create Group' : 'Edit Group'}
              </h3>
              <div>
                <label className="text-xs font-medium text-[var(--m3-on-surface-variant)]">
                  Name *
                </label>
                <input
                  type="text"
                  required
                  maxLength={40}
                  value={name}
                  onChange={(e) => setName(e.target.value)}
                  className="mt-1 w-full px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm"
                  autoFocus
                />
              </div>
              <div>
                <label className="text-xs font-medium text-[var(--m3-on-surface-variant)]">
                  Description
                </label>
                <input
                  type="text"
                  maxLength={120}
                  value={desc}
                  onChange={(e) => setDesc(e.target.value)}
                  className="mt-1 w-full px-3 py-2 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm"
                />
              </div>

              <div>
                <label className="text-xs font-medium text-[var(--m3-on-surface-variant)] block mb-1.5">
                  Icon
                </label>
                <div className="grid grid-cols-6 gap-2">
                  {GROUP_ICON_OPTIONS.map((opt) => (
                    <button
                      key={opt.key}
                      type="button"
                      onClick={() => setIcon(opt.key)}
                      className={`p-2.5 rounded-xl flex items-center justify-center border transition-colors ${
                        icon === opt.key
                          ? 'bg-[var(--m3-primary-container)] text-[var(--m3-on-primary-container)] border-transparent'
                          : 'border-[var(--m3-outline-variant)]/40 hover:bg-[var(--m3-surface-container)]'
                      }`}
                      title={opt.label}
                    >
                      <GroupIcon icon={opt.key} className="w-4 h-4" />
                    </button>
                  ))}
                </div>
              </div>

              <div>
                <label className="text-xs font-medium text-[var(--m3-on-surface-variant)] block mb-1.5">
                  Color
                </label>
                <div className="flex flex-wrap gap-2">
                  {BUILT_IN_COLORS.map((c) => {
                    const clr = isDark ? c.dark : c.light;
                    return (
                      <button
                        key={c.id}
                        type="button"
                        onClick={() => setColorType(c.id)}
                        className="w-7 h-7 rounded-full flex items-center justify-center"
                        style={{ backgroundColor: clr }}
                      >
                        {colorType === c.id && <Check className="w-4 h-4 text-white stroke-[3]" />}
                      </button>
                    );
                  })}
                </div>
              </div>

              <div className="flex justify-end gap-2 pt-2">
                <button
                  type="button"
                  onClick={() => {
                    setIsCreating(false);
                    setEditingGroup(null);
                  }}
                  className="px-4 py-2 rounded-full text-sm hover:bg-[var(--m3-surface-container)]"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  className="px-5 py-2 rounded-full text-sm font-medium bg-[var(--m3-primary)] text-white"
                >
                  Save
                </button>
              </div>
            </form>
          ) : sortedGroups.length === 0 ? (
            <div className="text-center py-12 space-y-3">
              <p className="text-sm text-[var(--m3-on-surface-variant)]">
                No groups yet. Tap + to create your first group.
              </p>
            </div>
          ) : (
            <div className="space-y-2.5">
              {sortedGroups.map((g, idx) => {
                const clr = resolveHabitColor(g.colorType, g.customColor, isDark);
                const count = habitCountsByGroup.get(g.uuid) ?? 0;
                return (
                  <div
                    key={g.uuid}
                    className="flex items-center justify-between gap-3 p-3 rounded-2xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/30"
                  >
                    <div className="flex items-center gap-3 min-w-0">
                      <span
                        className="w-9 h-9 rounded-xl flex items-center justify-center shrink-0"
                        style={{ backgroundColor: clr.container, color: clr.main }}
                      >
                        <GroupIcon icon={g.icon} className="w-4 h-4" />
                      </span>
                      <div className="min-w-0">
                        <div className="text-sm font-semibold truncate" style={{ color: clr.main }}>
                          {g.name}
                        </div>
                        <div className="text-xs text-[var(--m3-on-surface-variant)]">
                          {count} habit{count === 1 ? '' : 's'}
                          {g.desc ? ` · ${g.desc}` : ''}
                        </div>
                      </div>
                    </div>

                    <div className="flex items-center gap-0.5 shrink-0">
                      <button
                        type="button"
                        disabled={idx === 0}
                        onClick={() => onReorderGroup(g.uuid, 'up')}
                        className="p-1.5 rounded-full hover:bg-[var(--m3-surface-container)] disabled:opacity-25"
                      >
                        <ArrowUp className="w-3.5 h-3.5" />
                      </button>
                      <button
                        type="button"
                        disabled={idx === sortedGroups.length - 1}
                        onClick={() => onReorderGroup(g.uuid, 'down')}
                        className="p-1.5 rounded-full hover:bg-[var(--m3-surface-container)] disabled:opacity-25"
                      >
                        <ArrowDown className="w-3.5 h-3.5" />
                      </button>
                      <button
                        type="button"
                        onClick={() => openEdit(g)}
                        className="p-1.5 rounded-full hover:bg-[var(--m3-surface-container)]"
                      >
                        <Pencil className="w-3.5 h-3.5" />
                      </button>
                      <button
                        type="button"
                        onClick={() => onDeleteGroup(g.uuid)}
                        className="p-1.5 rounded-full hover:bg-red-500/15 text-red-500"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                      </button>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      </div>
    </div>
  );
};

interface MoveGroupModalProps {
  selectedCount: number;
  groups: HabitGroup[];
  isDark: boolean;
  onMove: (groupId: string | null) => void;
  onClose: () => void;
}

export const MoveGroupModal: React.FC<MoveGroupModalProps> = ({
  selectedCount,
  groups,
  isDark,
  onMove,
  onClose,
}) => {
  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4"
      onClick={onClose}
    >
      <div
        className="w-full max-w-xs rounded-3xl bg-[var(--m3-surface)] border border-[var(--m3-outline-variant)]/40 shadow-2xl p-5 space-y-3"
        onClick={(e) => e.stopPropagation()}
      >
        <h3 className="text-base font-semibold">
          Move {selectedCount} habit{selectedCount === 1 ? '' : 's'} to Group
        </h3>
        <div className="space-y-1 max-h-64 overflow-y-auto">
          <button
            type="button"
            onClick={() => {
              onMove(null);
              onClose();
            }}
            className="w-full px-3 py-2.5 rounded-xl text-left text-sm hover:bg-[var(--m3-surface-container)] text-[var(--m3-on-surface-variant)]"
          >
            Remove Group (Uncategorized)
          </button>
          {groups.map((g) => {
            const clr = resolveHabitColor(g.colorType, g.customColor, isDark);
            return (
              <button
                key={g.uuid}
                type="button"
                onClick={() => {
                  onMove(g.uuid);
                  onClose();
                }}
                className="w-full px-3 py-2.5 rounded-xl text-left text-sm hover:bg-[var(--m3-surface-container)] flex items-center gap-2.5"
              >
                <span style={{ color: clr.main }}>
                  <GroupIcon icon={g.icon} className="w-4 h-4" />
                </span>
                <span className="font-medium" style={{ color: clr.main }}>
                  {g.name}
                </span>
              </button>
            );
          })}
        </div>
      </div>
    </div>
  );
};
