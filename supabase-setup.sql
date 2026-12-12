-- SFR cloud saves: run this once in Supabase Dashboard -> SQL Editor.
-- Each authenticated account can read/write only its own save.
create table if not exists public.sfr_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  save_data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.sfr_saves enable row level security;

drop policy if exists "Users can read their own SFR save" on public.sfr_saves;
create policy "Users can read their own SFR save"
  on public.sfr_saves for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can create their own SFR save" on public.sfr_saves;
create policy "Users can create their own SFR save"
  on public.sfr_saves for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own SFR save" on public.sfr_saves;
create policy "Users can update their own SFR save"
  on public.sfr_saves for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.sfr_saves to authenticated;
