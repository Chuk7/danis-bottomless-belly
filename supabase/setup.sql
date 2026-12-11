-- Run this once in Supabase: SQL Editor > New query > paste > Run.
create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 16),
  score integer not null check (score between 1 and 200000),
  eaten integer not null default 0 check (eaten between 0 and 5000),
  avatar text check (char_length(avatar) <= 20),
  avatar_name text check (char_length(avatar_name) <= 20),
  at bigint not null,
  created_at timestamptz not null default now()
);
create index if not exists scores_score_idx on public.scores (score desc);
create index if not exists scores_at_idx on public.scores (at desc);
alter table public.scores enable row level security;
-- Anyone can read the leaderboard and add a score. Nobody can edit or delete through the public key.
create policy "read scores" on public.scores for select to anon using (true);
create policy "add scores" on public.scores for insert to anon with check (true);
