create table if not exists public.study_progress (user_id uuid primary key references auth.users(id) on delete cascade, data jsonb not null default '{}'::jsonb, updated_at timestamptz not null default now());
alter table public.study_progress enable row level security;
create policy "own progress select" on public.study_progress for select to authenticated using (auth.uid() = user_id);
create policy "own progress insert" on public.study_progress for insert to authenticated with check (auth.uid() = user_id);
create policy "own progress update" on public.study_progress for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
