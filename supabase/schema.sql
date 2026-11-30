-- Run this once in the Supabase SQL editor.
create table if not exists public.reports (
  id text primary key,
  lat double precision not null,
  lng double precision not null,
  accuracy double precision,
  votes integer not null default 1,
  photo text,
  note text,
  severity text,
  owner text,
  first_reported timestamptz not null default now(),
  voters text[] not null default '{}',
  fixed boolean not null default false,
  fixed_at timestamptz
);

alter table public.reports enable row level security;

grant select, insert, update, delete on public.reports to anon, authenticated;

drop policy if exists "public read reports" on public.reports;
drop policy if exists "public write reports" on public.reports;
drop policy if exists "public update reports" on public.reports;
drop policy if exists "public delete reports" on public.reports;

create policy "public read reports" on public.reports for select to anon, authenticated using (true);
create policy "public write reports" on public.reports for insert to anon, authenticated with check (true);
create policy "public update reports" on public.reports for update to anon, authenticated using (true) with check (true);
create policy "public delete reports" on public.reports for delete to anon, authenticated using (true);
