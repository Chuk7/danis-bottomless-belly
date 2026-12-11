-- Game stats: run once in Supabase SQL Editor > New query > Run.
create table if not exists public.plays (
  id bigint generated always as identity primary key,
  player text check (char_length(player) <= 20),
  name text check (char_length(name) <= 16),
  avatar text check (char_length(avatar) <= 20),
  avatar_name text check (char_length(avatar_name) <= 20),
  score integer check (score between 0 and 200000),
  eaten integer check (eaten between 0 and 5000),
  best_combo integer check (best_combo between 0 and 5000),
  round smallint check (round between 1 and 10),
  secs integer check (secs between 0 and 36000),
  ended_by text check (char_length(ended_by) <= 12),
  hat text check (char_length(hat) <= 12),
  device text check (char_length(device) <= 12),
  at bigint not null,
  created_at timestamptz not null default now()
);
create index if not exists plays_at_idx on public.plays (at desc);
alter table public.plays enable row level security;
create policy "add plays" on public.plays for insert to anon with check (true);
create policy "read plays" on public.plays for select to anon using (true);
