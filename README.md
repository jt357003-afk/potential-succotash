# Sky Analytics

Session and bankroll tracker. Next.js 15 (App Router) + TypeScript + Tailwind + Zustand + Recharts.

Scope is intentionally limited to record-keeping: session/round logging, bankroll and spend tracking against a self-set daily limit, and descriptive stats (counts, averages, a distribution chart). There's no confidence score, risk meter, or "AI insight" — those were cut on purpose since this tracks a game of pure chance where past rounds don't predict future ones.

## Run it

```bash
npm install
npm run dev
```

Open http://localhost:3000. Login is a no-op (any input works) — it just seeds mock data and drops you into the app.

## Structure

```
app/
  page.tsx              login
  (app)/layout.tsx       shared shell (bottom nav, share modal) for logged-in routes
  (app)/dashboard/       stats + session chart + bankroll snapshot
  (app)/history/         expandable session log, round-by-round detail
  (app)/bankroll/        balance, daily limit, transactions
  (app)/profile/         lifetime stats, distribution chart, logout
  (app)/settings/        notifications, currency
components/
  ui/                    Card, StatCard, ProgressBar, BottomNav, ShareButton/ShareModal
  charts/                SessionChart, DistributionChart (recharts)
lib/
  mock-data.ts           seeded data — swap for Supabase once connected
  api.ts                 thin API layer; replace bodies with Supabase queries
  capture.ts             canvas-based "save as image" / screenshot generator
store/
  useAppStore.ts         Zustand store: auth flag, sessions, transactions, bankroll, share image
supabase-schema.sql       matching Postgres schema + RLS policies
```

## Screenshot / save-image feature

Every main screen has a camera icon that renders a branded summary card (canvas-drawn, no external screenshot library needed) and opens a preview modal with a **Download** button. It pulls from whatever numbers are on screen — dashboard summary, a single session, the bankroll snapshot, or lifetime profile stats — rather than grabbing a raw pixel screenshot. See `lib/capture.ts`.

## Connecting Supabase

1. `npm install @supabase/supabase-js`
2. Run `supabase-schema.sql` against a new Supabase project
3. Create `lib/supabase.ts` exporting a configured client
4. Replace the function bodies in `lib/api.ts` with real queries — keep the return types the same and no component code needs to change
5. Swap the login page's mock `login()` call for Supabase Auth, and replace the `(app)/layout.tsx` redirect check with a real session check

## Also available: in-chat demo

A single-file version of this same app (no install required) is available as a React artifact in the chat — useful for a quick click-through without running a dev server.
