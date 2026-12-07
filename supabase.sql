create table if not exists public.progress (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null default '{}'::jsonb);
alter table public.progress enable row level security;
create policy "own progress" on public.progress for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
