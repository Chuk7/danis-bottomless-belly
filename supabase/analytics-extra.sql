-- Returning players, drop-off, sharing and balance stats: run once in Supabase SQL Editor > New query > Run.
alter table public.plays
  add column if not exists perk text check (char_length(perk) <= 12),
  add column if not exists killer text check (char_length(killer) <= 8);
create table if not exists public.events (
  id bigint generated always as identity primary key,
  player text check (char_length(player) <= 20),
  kind text not null check (kind in ('open','start','share')),
  ref text check (char_length(ref) <= 40),
  device text check (char_length(device) <= 12),
  country text check (char_length(country) <= 40),
  at bigint not null,
  created_at timestamptz not null default now()
);
create index if not exists events_at_idx on public.events (at desc);
alter table public.events enable row level security;
create policy "add events" on public.events for insert to anon with check (true);
create policy "read events" on public.events for select to anon using (true);
