create table if not exists public.study_state (
  user_id uuid primary key references auth.users (id) on delete cascade,
  state jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.study_state enable row level security;
grant select, insert, update on public.study_state to authenticated;

drop policy if exists "read own study state" on public.study_state;
create policy "read own study state"
  on public.study_state for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "insert own study state" on public.study_state;
create policy "insert own study state"
  on public.study_state for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "update own study state" on public.study_state;
create policy "update own study state"
  on public.study_state for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'study_state'
  ) then
    execute 'alter publication supabase_realtime add table public.study_state';
  end if;
end $$;
