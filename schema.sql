-- À coller dans Supabase > SQL Editor > Run. Peut être relancé sans risque.
create table if not exists public.scenes(
  id uuid primary key default gen_random_uuid(),
  owner uuid not null default auth.uid() references auth.users on delete cascade,
  name text not null default 'Nouvelle scène',
  data jsonb not null default '{"items":[],"waitId":null}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.scenes enable row level security;

drop policy if exists "scenes : propriétaire" on public.scenes;
create policy "scenes : propriétaire" on public.scenes for all to authenticated
  using (owner = auth.uid()) with check (owner = auth.uid());

insert into storage.buckets (id, name, public) values ('media','media',false) on conflict do nothing;

drop policy if exists "media : propriétaire" on storage.objects;
create policy "media : propriétaire" on storage.objects for all to authenticated
  using (bucket_id='media' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id='media' and (storage.foldername(name))[1] = auth.uid()::text);
