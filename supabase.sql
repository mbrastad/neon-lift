-- Safe to run more than once. Run in Supabase: SQL Editor > New query > paste > Run.
create table if not exists public.docs (
  user_id uuid not null references auth.users (id) on delete cascade default auth.uid(),
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.docs enable row level security;
drop policy if exists "own docs" on public.docs;
create policy "own docs" on public.docs for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
-- Let signed-in users reach the table through the API (newer projects don't grant this automatically).
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.docs to anon, authenticated;
-- (anon can still see nothing: the policy above only matches signed-in users.)
-- Live updates between devices.
do $$ begin
  if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'docs') then
    alter publication supabase_realtime add table public.docs;
  end if;
end $$;
