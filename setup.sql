-- Personal vinyl collection. Run once in Supabase SQL Editor.
create table if not exists public.personal_vinyl_records (
  id uuid primary key,
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.personal_vinyl_records enable row level security;
revoke all on public.personal_vinyl_records from anon;
grant select, insert, update, delete on public.personal_vinyl_records to authenticated;
drop policy if exists "vinyl owner only" on public.personal_vinyl_records;
create policy "vinyl owner only" on public.personal_vinyl_records
for all to authenticated
using ((select auth.uid()) = owner_id)
with check ((select auth.uid()) = owner_id);
create index if not exists vinyl_owner_idx on public.personal_vinyl_records(owner_id);
