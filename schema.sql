-- Shared completion status for Sketsa Advance reminders.
-- The app is public and does not require sign-in. Anyone with the app URL can
-- read and update completion status through the browser's publishable key.
create table if not exists public.reminder_status (
  event_key text primary key,
  is_done boolean not null default false,
  updated_by uuid,
  updated_at timestamptz not null default now()
);

alter table public.reminder_status alter column updated_by drop not null;
alter table public.reminder_status drop constraint if exists reminder_status_updated_by_fkey;
alter table public.reminder_status enable row level security;

grant select, insert, update on public.reminder_status to anon, authenticated;

drop policy if exists "Team members can view reminder status" on public.reminder_status;
create policy "Team members can view reminder status"
  on public.reminder_status for select to anon, authenticated using (true);

drop policy if exists "Team members can update reminder status" on public.reminder_status;
create policy "Team members can update reminder status"
  on public.reminder_status for insert to anon, authenticated
  with check (true);

drop policy if exists "Team members can save reminder status" on public.reminder_status;
create policy "Team members can save reminder status"
  on public.reminder_status for update to anon, authenticated
  using (true) with check (true);

do $$
begin
  alter publication supabase_realtime add table public.reminder_status;
exception when duplicate_object then
  null;
end $$;
