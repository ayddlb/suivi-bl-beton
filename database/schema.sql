-- À exécuter dans Supabase > SQL Editor après création du projet.
-- Chaque utilisateur authentifié ne voit que ses propres BL.
create table if not exists public.livraisons_beton (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
 numero_bl text not null,
 date_bl date not null,
 description_beton text not null,
 volume_livre numeric(8,3) not null check (volume_livre > 0),
 volume_incomplet numeric(8,3) not null default 0 check (volume_incomplet >= 0),
 options_adjuvants text,
 ouvrage text not null,
 created_at timestamptz not null default now(),
 unique(user_id, numero_bl)
);
create index if not exists livraisons_beton_user_date_idx on public.livraisons_beton(user_id,date_bl desc);
alter table public.livraisons_beton enable row level security;
revoke all on public.livraisons_beton from anon;
revoke all on public.livraisons_beton from authenticated;
grant select, insert, update, delete on public.livraisons_beton to authenticated;
create policy "Lecture des BL personnels" on public.livraisons_beton for select to authenticated using ((select auth.uid()) = user_id);
create policy "Ajout des BL personnels" on public.livraisons_beton for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Modification des BL personnels" on public.livraisons_beton for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Suppression des BL personnels" on public.livraisons_beton for delete to authenticated using ((select auth.uid()) = user_id);
