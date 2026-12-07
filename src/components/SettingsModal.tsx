import React, { useRef } from 'react';
import {
  Check,
  Download,
  FolderKanban,
  Info,
  RotateCcw,
  Upload,
  X,
} from 'lucide-react';
import { AppSettings, ThemeMode } from '../types/habit';
import { THEME_ACCENT_PRESETS } from '../utils/colors';

interface SettingsModalProps {
  settings: AppSettings;
  onUpdateSettings: (patch: Partial<AppSettings>) => void;
  onOpenManageGroups: () => void;
  onExportAll: () => void;
  onImportFile: (file: File) => void;
  onResetSampleData: () => void;
  onClose: () => void;
}

export const SettingsModal: React.FC<SettingsModalProps> = ({
  settings,
  onUpdateSettings,
  onOpenManageGroups,
  onExportAll,
  onImportFile,
  onResetSampleData,
  onClose,
}) => {
  const fileInputRef = useRef<HTMLInputElement>(null);

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 sm:p-4">
      <div className="w-full h-full sm:h-auto sm:max-h-[90vh] sm:max-w-lg sm:rounded-3xl bg-[var(--m3-surface)] border border-[var(--m3-outline-variant)]/40 shadow-2xl flex flex-col overflow-hidden">
        <div className="flex items-center justify-between px-5 py-4 border-b border-[var(--m3-outline-variant)]/30">
          <h2 className="text-lg font-semibold">Settings</h2>
          <button
            type="button"
            onClick={onClose}
            className="p-2 rounded-full hover:bg-[var(--m3-surface-container)]"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        <div className="flex-1 overflow-y-auto p-5 space-y-6">
          {/* Display */}
          <section className="space-y-3">
            <h3 className="text-xs font-semibold uppercase tracking-wider text-[var(--m3-primary)]">
              Display
            </h3>

            <div className="flex items-center justify-between gap-4">
              <div>
                <div className="text-sm font-medium">Theme Mode</div>
                <div className="text-xs text-[var(--m3-on-surface-variant)]">
                  Choose light, dark, or system appearance
                </div>
              </div>
              <div className="flex items-center gap-1 bg-[var(--m3-surface-container)] rounded-full p-1 text-xs">
                {(['light', 'dark', 'system'] as ThemeMode[]).map((mode) => (
                  <button
                    key={mode}
                    type="button"
                    onClick={() => onUpdateSettings({ themeMode: mode })}
                    className={`px-3 py-1 rounded-full capitalize transition-colors ${
                      settings.themeMode === mode
                        ? 'bg-[var(--m3-surface)] shadow-sm font-medium'
                        : 'text-[var(--m3-on-surface-variant)]'
                    }`}
                  >
                    {mode === 'system' ? 'Auto' : mode}
                  </button>
                ))}
              </div>
            </div>

            <div className="space-y-2">
              <div className="text-sm font-medium">Theme Color</div>
              <div className="flex flex-wrap gap-2">
                {THEME_ACCENT_PRESETS.map((preset) => (
                  <button
                    key={preset.color}
                    type="button"
                    onClick={() => onUpdateSettings({ themeColor: preset.color })}
                    className="w-7 h-7 rounded-full flex items-center justify-center transition-transform hover:scale-110"
                    style={{ backgroundColor: preset.color }}
                    title={preset.name}
                  >
                    {settings.themeColor === preset.color && (
                      <Check className="w-4 h-4 text-white stroke-[3]" />
                    )}
                  </button>
                ))}
              </div>
            </div>

            <div className="flex items-center justify-between gap-4">
              <div>
                <div className="text-sm font-medium">First day of week</div>
                <div className="text-xs text-[var(--m3-on-surface-variant)]">
                  Used for heatmaps and weekly frequency rules
                </div>
              </div>
              <select
                value={settings.firstDayOfWeek}
                onChange={(e) =>
                  onUpdateSettings({
                    firstDayOfWeek: Number(e.target.value) as 0 | 1 | 6,
                  })
                }
                className="px-3 py-1.5 rounded-xl bg-[var(--m3-surface-container-low)] border border-[var(--m3-outline-variant)]/50 text-sm"
              >
                <option value={1}>Monday</option>
                <option value={0}>Sunday</option>
                <option value={6}>Saturday</option>
              </select>
            </div>

            <label className="flex items-center justify-between gap-4 cursor-pointer">
              <div>
                <div className="text-sm font-medium">Enable Compact UI on habits page</div>
                <div className="text-xs text-[var(--m3-on-surface-variant)]">
                  Display more habits in the table view
                </div>
              </div>
              <input
                type="checkbox"
                checked={settings.compactUI}
                onChange={(e) => onUpdateSettings({ compactUI: e.target.checked })}
                className="w-4 h-4 accent-[var(--m3-primary)]"
              />
            </label>
          </section>

          {/* Operation */}
          <section className="space-y-3 pt-4 border-t border-[var(--m3-outline-variant)]/25">
            <h3 className="text-xs font-semibold uppercase tracking-wider text-[var(--m3-primary)]">
              Operation
            </h3>
            <label className="flex items-center justify-between gap-4 cursor-pointer">
              <div>
                <div className="text-sm font-medium">Quick Toggle on Tap</div>
                <div className="text-xs text-[var(--m3-on-surface-variant)]">
                  {settings.tapToToggle
                    ? 'Tap cycles check-in status directly (right-click for value popup)'
                    : 'Tap opens the detailed value & skip popup'}
                </div>
              </div>
              <input
                type="checkbox"
                checked={settings.tapToToggle}
                onChange={(e) => onUpdateSettings({ tapToToggle: e.target.checked })}
                className="w-4 h-4 accent-[var(--m3-primary)]"
              />
            </label>
          </section>

          {/* Groups */}
          <section className="space-y-3 pt-4 border-t border-[var(--m3-outline-variant)]/25">
            <h3 className="text-xs font-semibold uppercase tracking-wider text-[var(--m3-primary)]">
              Groups
            </h3>
            <button
              type="button"
              onClick={onOpenManageGroups}
              className="w-full flex items-center justify-between p-3 rounded-2xl bg-[var(--m3-surface-container-low)] hover:bg-[var(--m3-surface-container)] transition-colors text-left"
            >
              <div className="flex items-center gap-3">
                <FolderKanban className="w-5 h-5 text-[var(--m3-primary)]" />
                <div>
                  <div className="text-sm font-medium">Manage Groups</div>
                  <div className="text-xs text-[var(--m3-on-surface-variant)]">
                    Create, edit, reorder, and delete habit groups
                  </div>
                </div>
              </div>
            </button>
          </section>

          {/* Backup & Restore */}
          <section className="space-y-3 pt-4 border-t border-[var(--m3-outline-variant)]/25">
            <h3 className="text-xs font-semibold uppercase tracking-wider text-[var(--m3-primary)]">
              Backup & Restore
            </h3>
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
              <button
                type="button"
                onClick={onExportAll}
                className="flex items-center gap-2.5 p-3 rounded-2xl bg-[var(--m3-surface-container-low)] hover:bg-[var(--m3-surface-container)] text-left"
              >
                <Download className="w-4 h-4 text-[var(--m3-primary)] shrink-0" />
                <div>
                  <div className="text-sm font-medium">Export JSON</div>
                  <div className="text-[11px] text-[var(--m3-on-surface-variant)]">
                    All habits & records
                  </div>
                </div>
              </button>

              <button
                type="button"
                onClick={() => fileInputRef.current?.click()}
                className="flex items-center gap-2.5 p-3 rounded-2xl bg-[var(--m3-surface-container-low)] hover:bg-[var(--m3-surface-container)] text-left"
              >
                <Upload className="w-4 h-4 text-[var(--m3-primary)] shrink-0" />
                <div>
                  <div className="text-sm font-medium">Import</div>
                  <div className="text-[11px] text-[var(--m3-on-surface-variant)]">
                    JSON or Loop CSV
                  </div>
                </div>
              </button>
              <input
                ref={fileInputRef}
                type="file"
                accept=".json,.csv"
                className="hidden"
                onChange={(e) => {
                  const file = e.target.files?.[0];
                  if (file) onImportFile(file);
                  e.target.value = '';
                }}
              />
            </div>

            <button
              type="button"
              onClick={onResetSampleData}
              className="w-full flex items-center gap-2.5 p-3 rounded-2xl bg-[var(--m3-surface-container-low)] hover:bg-[var(--m3-surface-container)] text-left text-xs text-[var(--m3-on-surface-variant)]"
            >
              <RotateCcw className="w-4 h-4 shrink-0" />
              <span>Restore sample demo habits & records</span>
            </button>
          </section>

          {/* About */}
          <section className="pt-4 border-t border-[var(--m3-outline-variant)]/25 flex items-start gap-3 text-xs text-[var(--m3-on-surface-variant)]">
            <Info className="w-4 h-4 shrink-0 mt-0.5" />
            <div>
              <div className="font-semibold text-[var(--m3-on-surface)]">Table Habit</div>
              <p className="mt-0.5">
                Track micro habits. Grow every day. Uses the Sigmoid habit growth curve, local browser storage, and open JSON/CSV import-export. Apache 2.0 License.
              </p>
            </div>
          </section>
        </div>
      </div>
    </div>
  );
};
