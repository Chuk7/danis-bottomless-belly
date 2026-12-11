-- Extra play details: run once in Supabase SQL Editor > New query > Run.
alter table public.plays
  add column if not exists browser text check (char_length(browser) <= 20),
  add column if not exists os text check (char_length(os) <= 12),
  add column if not exists model text check (char_length(model) <= 30),
  add column if not exists tz text check (char_length(tz) <= 40),
  add column if not exists country text check (char_length(country) <= 40),
  add column if not exists lang text check (char_length(lang) <= 12),
  add column if not exists screen text check (char_length(screen) <= 12),
  add column if not exists ref text check (char_length(ref) <= 40);
