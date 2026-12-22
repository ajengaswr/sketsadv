-- Shared completion status for Sketsa Advance reminders.
create table if not exists public.reminder_status (
  event_key text primary key,
  is_done boolean not null default false,
  updated_by uuid not null references auth.users(id) on delete cascade,
  updated_at timestamptz not null default now()
);

alter table public.reminder_status enable row level security;
revoke all on public.reminder_status from anon;
grant select, insert, update on public.reminder_status to authenticated;

drop policy if exists "Team members can view reminder status" on public.reminder_status;
create policy "Team members can view reminder status"
  on public.reminder_status for select to authenticated using (true);

drop policy if exists "Team members can update reminder status" on public.reminder_status;
create policy "Team members can update reminder status"
  on public.reminder_status for insert to authenticated
  with check (auth.uid() = updated_by);

drop policy if exists "Team members can save reminder status" on public.reminder_status;
create policy "Team members can save reminder status"
  on public.reminder_status for update to authenticated
  using (true) with check (auth.uid() = updated_by);

do $$
begin
  alter publication supabase_realtime add table public.reminder_status;
exception when duplicate_object then
  null;
end $$;
