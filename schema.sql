-- À coller dans Supabase > SQL Editor > Run. Peut être relancé sans risque.
-- Scènes partagées par code (aucun compte)
create table if not exists public.shared_scenes(
  code text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.shared_scenes enable row level security;   -- aucune règle = aucun accès direct à la table

create or replace function public.get_scene(p_code text) returns jsonb
language sql stable security definer set search_path = public as
$$ select data from public.shared_scenes where code = upper(p_code) $$;

create or replace function public.save_scene(p_code text, p_data jsonb) returns void
language plpgsql security definer set search_path = public as $$
begin
  if p_code !~ '^[A-HJKMNP-Z2-9]{4}-[A-HJKMNP-Z2-9]{4}$' then raise exception 'code invalide'; end if;
  if pg_column_size(p_data) > 500000 then raise exception 'scène trop volumineuse'; end if;
  insert into public.shared_scenes(code, data) values (p_code, p_data)
  on conflict (code) do update set data = excluded.data, updated_at = now();
end $$;

revoke all on function public.get_scene(text), public.save_scene(text, jsonb) from public;
grant execute on function public.get_scene(text), public.save_scene(text, jsonb) to anon, authenticated;

-- Fichiers : dossier public en lecture (adresse impossible à deviner), dépôt autorisé, pas de liste ni de suppression
insert into storage.buckets (id, name, public) values ('media','media',true)
on conflict (id) do update set public = true;
drop policy if exists "media : propriétaire" on storage.objects;
drop policy if exists "media : dépôt" on storage.objects;
create policy "media : dépôt" on storage.objects for insert to anon, authenticated
  with check (bucket_id = 'media');
