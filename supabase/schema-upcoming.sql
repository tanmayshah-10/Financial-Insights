-- Upcoming payments, subscriptions and save-ahead planning.
-- Run after schema-commitments.sql. Safe to re-run.
alter table public.commitments add column if not exists kind text not null default 'payment';   -- payment | subscription | trip | investment
alter table public.commitments add column if not exists next_due date;                          -- next due date; repeats roll forward by cadence
alter table public.commitments add column if not exists status text not null default 'confirmed'; -- confirmed | estimate | to confirm
create index if not exists commitments_household_idx on public.commitments(household_id);
