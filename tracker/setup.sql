-- Run once in Supabase → SQL Editor. Replace the two emails.
create table tasks (
  id bigint generated always as identity primary key,
  project text not null,
  title text not null,
  status text not null default 'todo' check (status in ('todo','doing','done')),
  assignee text,
  notes text,
  updated_by text,
  updated_at timestamptz not null default now()
);

alter table tasks enable row level security;

create policy "allowlist" on tasks for all
  using (auth.jwt() ->> 'email' in ('tbarrientos@uc.cl','gbustamantr@uc.cl'))
  with check (auth.jwt() ->> 'email' in ('tbarrientos@uc.cl','gbustamantr@uc.cl'));

alter publication supabase_realtime add table tasks;
