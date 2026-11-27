# Neon Lift

Personal training planner: week plan, workout templates, live gym mode with rest timer, progress charts.

A static site for GitHub Pages. Data lives on the device first and syncs through Supabase when you sign in.
Settings > Export data / Import data makes backups and moves data between accounts.

## Files
- `index.html`: the whole app
- `config.js`: Supabase project URL and anon key (empty = device only)
- `supabase.sql`: run once in the Supabase SQL editor
- `sw.js`: offline cache; bump `VERSION` on every update
- `vendor/supabase.js`: supabase-js 2.118.0 (MIT)
- `manifest.webmanifest`, `icons/`
