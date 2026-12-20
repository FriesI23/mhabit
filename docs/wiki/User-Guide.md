<!-- markdownlint-disable no-inline-html first-line-heading -->

Following sections are based on `Android` platform.
Others will be marked separately.
Contributions to this guide are welcome via [README#Contributing][readme-contributing].

For Home Screen widgets on iOS, see [iOS Widgets](./Feature꞉-iOS-Widgets).

## History

- _\[2025-07-31\]_: Initialize documentation, based on [**88efd12**][commit-88efd12] with version 'v1.16.22+91'.
- _\[2026-07-20\]_: Added habit grouping support.

## "Table Habit" Screen

The "Table Habit" Screen is the default view when app launched:

![table-habit-screen-01](./images/user-guide/table-habit-screen-01.png)

The blank area below the AppBar will display habit content after a habit is created. Other marked areas:

1. After clicking, some basic statistics will be shown.
2. Clicking allows you to expand or collapse the check-in table.
   The expanded view shows the status for more days (Collapsed by default).
3. `Setting` Button.
4. `New Habit` Button.

Once some habits are created and contain check-in information, the following details are included:

![table-habit-screen-02](./images/user-guide/table-habit-screen-02.png)

The left circular shows the habit score progress,right side is "check-in" area.
The check-in status is divided into the following types (using `"positive habits`" as an example):

- "❔": Indicates not yet checked in. It's treated the same as "❌" (not completed) when calculating score.

1. "✔️": Habit is exactly completed.
   This means the check-in value matches the "Daily Goal" quota configured in the habit’s meta info.
   The score will be increased accordingly, based on "Target Days" number and a curve-based algorithm.
2. "❌": Habit is not completed. The check-in value remains at **0**.
3. "➖": Habit has been skipped. No score will be deducted for today.
4. "<num>" (4, 5): Means the check-in value is any other number.
   Values greater than the "Daily Goal" are considered "over-completed" and will earn additional points (up to a certain limit).
   Conversely, values below the "Daily Goal" cause partial point deductions (less than the "❌" status), also based on a penalty algorithm.

## Create New Habit

By clicking "+ New Habit" FAB at the bottom-right, a creation screen will pop up:

![create-new-habit-01](./images/user-guide/create-new-habit-01.png)

To create a new habit, just fill in a form with the following fields:

- **[REQUIRED]** Name
- Color
- Type:
  Habits are divided into two types: _"Positive"_ and _"Negative"_.
  The type you choose will affect the meaning of several fields below.
- Daily Goal && Extra Goal (Below "Daily goal unit"):

  - "Positive":

    ```text
    Check-in Value →
    |--------|--------------------|------------------->
    0    Daily Goal         Extra Goal

    < Daily Goal: Incomplete
    = Daily Goal: Completed (base score)
    > Daily Goal, ≤ Extra Goal: Over-completed (extra score increases)
    ≥ Extra Goal: Max bonus reached
    ```

  - "Negative":

    ```text
    Check-in Value →
    |--------------|--------------------|------------------->
           Daily Goal           Extra Goal

    ≤ Daily Goal: Completed
    > Daily Goal, < Extra Goal: Incomplete (penalty increases)
    ≥ Extra Goal: Max penalty reached
    ```

- Goal Unit
- Completion rule: The following options are currently available:
  - Daily: Every day
  - X/week: Any X days per week
  - X/month: Any X days per month
  - X/Y days: X times in any rolling Y-day window,
    e.g. `3 times in 5 days: ✔️ ✔️ ✔️ ◻️ ✔️ ◻️ ❌ ...`
- Start Date
- Target Days: The minimum number of days required to reach the full score (100) without any deductions.
- Choose **Keep** (the default) to lock the score at 100 once you reach it.
  Choose **Continue** to let missed days lower the score and later check-ins
  bring it back up to 100.
- Reminder: Set a scheduled reminder, a notification will appear when the time is reached.
- Description: Support `Markdown` format.

Once the required fields are completed, you can click `"Save"` button upper-right the screen to save and create.

## Select And Modify Habits

Long-pressing a habit enters **"Selection Mode"**. This allows batch operations on multiple habits:

![select-habits-01](./images/user-guide/select-habits-01.png)

1. Selected habit count
2. Selected / Unselected: Background color of selected habits will become darker.
3. Archive selected habits
4. Unarchive selected habits
5. Select all visible habits
6. Export selected habits as `json` format, You can re-import from "Import" setting
   (**Note**: Exporting is not a sync method; imported habits will be treated as new habits).
7. Delete selected habits
8. Enter "Batch Check-in" screen. This will be explained in a [later section](#batch-check-in).

When long-pressing and held, current habit can be dragged up or down to change its position
(Habit order can only be changed under _"My Order"_ Sort mode).

![select-habits-02](./images/user-guide/select-habits-02.png)

## Batch Check-in

In **"Selection Mode"**, tap FAB at the bottom-right to enter **"Batch Check-in"** mode.

![batch-checkin-01](./images/user-guide/batch-checkin-01.png)

The left and right buttons allow selection of the date to modify.
The desired status can then be chosen from the bar below, and tapping **"Save"** will apply these changes.

- "—": Skipped
- "✓": Completed
- "✓✓": Overfulfilled
- "✗": Not completed

If there is an overwrite status, a confirmation dialog will appear after press **"Save"** button.

## Habit Detail

In the "Table Habit" screen, tapping on a habit navigates to the "Habit Detail" page.

![habit-detail-01](./images/user-guide/habit-detail-01.png)

1. Edit Button
2. Habit heatmap visually displays check-in activity.
3. Score changes graph can be viewed with selectable aggregation by day, week, month, or year.
4. Tap the FAB to enter "Heatmap Check-in" mode.
5. Another bar chart displays the check-in status.
6. Operation menu, see: ["Select And Modify Habits"](#select-and-modify-habits).

### Heatmap Check-in Mode

In "Heatmap Check-in" mode, check-in details can be shown more details than in “Habit Detail”,
and specific statuses can be modified by tapping or long-pressing.

![habit-detail-2](./images/user-guide/habit-detail-02.png)

> \* This screenshot uses landscape mode here for better display only.

## Edit Habit

Editing can be entered by clicking `Edit` button on either the “Selection Mode” or “Habit Detail” screens.

![habit-edit-01](./images/user-guide/habit-edit-01.png)

The edit page uses the same process as creating, see ["Create New Habit"](#create-new-habit) for all field definitions.

## Habit Groups

Habits can be organized into **groups** for a cleaner view. Enable grouping
from the main menu (⋮) on the "Table Habit" screen, then choose a grouping
criterion (name, color, or creation date). Ungrouped habits automatically
appear under "Uncategorized" at the bottom. Each group header shows the group
name, icon, color, and habit count — tap to collapse or expand. When grouping
is enabled and sort mode is "My Order", you can long-press and drag habits to
reorder within a group or move them between groups.

![habit-groups-01](./images/user-guide/habit-groups-01.jpg)

### Manage Groups

Open **Settings → Groups** to create, edit, or delete groups. Deleting a
group does **not** delete the habits inside — they simply become uncategorized.
In **Selection Mode** on the main screen, you can also select multiple habits
and use the overflow menu (⋮) to move them all to a different group at once.

![habit-group-mgr-01](./images/user-guide/habit-group-mgr-01.jpg)

![habit-group-mgr-02](./images/user-guide/habit-group-mgr-02.jpg)

## Advanced settings

- [Sync habits across devices using WebDAV](./Feature꞉-WebDAV-Sync)

<!-- refs -->

[readme-contributing]: https://github.com/FriesI23/mhabit#contributing
[commit-88efd12]: https://github.com/FriesI23/mhabit/tree/88efd124775e6a59f9830a1e9bc36c442075c4aa
