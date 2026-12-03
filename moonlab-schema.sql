create table if not exists public.moonlab_user_data (
  user_id uuid primary key references auth.users (id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.moonlab_user_data enable row level security;
revoke all on table public.moonlab_user_data from anon, authenticated;
grant select, insert, update on table public.moonlab_user_data to authenticated;

drop policy if exists "Read own Moonlab data" on public.moonlab_user_data;
create policy "Read own Moonlab data"
  on public.moonlab_user_data for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Insert own Moonlab data" on public.moonlab_user_data;
create policy "Insert own Moonlab data"
  on public.moonlab_user_data for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Update own Moonlab data" on public.moonlab_user_data;
create policy "Update own Moonlab data"
  on public.moonlab_user_data for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
