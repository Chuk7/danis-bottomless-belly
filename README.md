# Fufu Hero: Dani's Bottomless Belly edition

An owambe food-catching game for Abuj Connect. Pick a guest, catch the jollof, dodge the slippers.

Play: https://chuk7.github.io/danis-bottomless-belly/

- Everything is in `index.html` (no build step).
- Shared leaderboard: create a free Supabase project, run `supabase/setup.sql` in its SQL editor, then put the project URL and anon key in the `SUPA` line of `index.html`. Without keys, scores are kept on each player's device.

## Game stats
- Run `supabase/analytics.sql` once in the Supabase SQL editor.
- Every finished round is logged to the `plays` table. Open `stats.html` (https://chuk7.github.io/danis-bottomless-belly/stats.html) to see the charts.
