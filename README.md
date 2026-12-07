# Table Habit (Web)

*Track micro habits. Grow every day.*

Web edition of **Table Habit** (migrated from the original Flutter project [`FriesI23/mhabit`](https://github.com/FriesI23/mhabit) to React, TypeScript, Vite, and Tailwind CSS).

## Features

- **Table Habit Check-in Grid**: Track multiple habits side-by-side across scrollable daily columns (`✓`, `✗`, `—` skip, `❔`, numeric partial/overfulfilled values, and frequency auto-completion markers).
- **Sigmoid Habit Score Engine**: Logistic growth/decay scoring model (`k = 0.4`) with separate rules for **Positive** and **Negative** habits, supporting Daily Goals, Extra Goals, and flexible frequencies (`Daily`, `X/week`, `X/month`, `X/Y days`).
- **Today View**: Focused card grid showing today's score, progress bar, days kept up, quick `Done+` / `Skip+` actions, and celebratory completion state.
- **Habit Detail & Analytics**: Interactive 20-week heatmap calendar with direct day check-in, Day/Week/Month/Year score growth chart, Frequency & History bar charts, and Markdown memo support.
- **Habit Groups & Batch Operations**: Collapsible groups with custom icons/colors, selection mode, Batch Check-in, sorting, filtering, and archiving.
- **Backup & Import**: Local browser persistence (`localStorage`), Table Habit JSON export/import, and Loop Habit Tracker CSV import.

## Development

```bash
npm install
npm run dev     # Starts Vite dev server on http://0.0.0.0:3000
npm run build   # Production build
npm run lint    # TypeScript type-check
```

## License

Apache License 2.0 — see [LICENSE](LICENSE).
