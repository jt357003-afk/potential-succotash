-- Trimmed schema: tracking, bankroll, and stats only.
-- No confidence_snapshots / risk / goals tables — see project chat history
-- for why those were dropped.

create table users (
  id uuid primary key default gen_random_uuid(),
  email text unique not null,
  username text,
  avatar_url text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) not null,
  started_at timestamptz not null,
  ended_at timestamptz,
  status text default 'completed',
  total_rounds int,
  avg_result numeric,
  highest_result numeric,
  lowest_result numeric,
  notes text
);

create table session_events (
  id uuid primary key default gen_random_uuid(),
  session_id uuid references sessions(id) not null,
  round_number int,
  observed_result numeric,
  event_timestamp timestamptz default now()
);

create table bankroll (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) not null,
  starting_balance numeric default 0,
  current_balance numeric default 0,
  daily_loss_limit numeric,
  updated_at timestamptz default now()
);

create table transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) not null,
  amount numeric not null,
  type text not null check (type in ('deposit', 'withdrawal', 'adjustment')),
  description text,
  created_at timestamptz default now()
);

create table settings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) not null,
  theme text default 'dark',
  notifications_enabled boolean default true,
  currency text default 'ZAR',
  created_at timestamptz default now()
);

create index idx_sessions_user on sessions(user_id);
create index idx_events_session on session_events(session_id);
create index idx_transactions_user on transactions(user_id);

alter table sessions enable row level security;
alter table session_events enable row level security;
alter table bankroll enable row level security;
alter table transactions enable row level security;
alter table settings enable row level security;

create policy "Users can view their own sessions" on sessions
  for select using (auth.uid() = user_id);
create policy "Users can insert their own sessions" on sessions
  for insert with check (auth.uid() = user_id);
create policy "Users can update their own sessions" on sessions
  for update using (auth.uid() = user_id);

-- Apply the same select/insert/update pattern to session_events, bankroll,
-- transactions, and settings, scoped by user_id (or session_id -> user_id
-- for session_events).
