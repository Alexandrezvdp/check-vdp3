-- TECHNIQUE VDP — gestion des quatre comptes et accès limité aux check-lists
-- À exécuter dans Supabase SQL Editor après création des quatre comptes dans Authentication.
-- Les clés Supabase ne sont jamais nécessaires dans ce script.

begin;

-- La table profiles existe déjà dans l'application TECHNIQUE.
alter table public.profiles
  add column if not exists access_scope text not null default 'none';
alter table public.profiles alter column access_scope set default 'none';

alter table public.profiles drop constraint if exists profiles_access_scope_check;
alter table public.profiles add constraint profiles_access_scope_check
  check (access_scope in ('all','checklists_only','none'));

-- Par sécurité, les profils non explicitement listés sont désactivés dans TECHNIQUE.
update public.profiles set access_scope='none';

-- Niveaux d'accès TECHNIQUE :
-- a.zinzius : administrateur niveau 2, accès complet.
-- servicetechniquevdp : utilisateur technique, rôle opérateur historique.
-- navigants : check-lists uniquement.
-- b.rarrbo : aucun accès à TECHNIQUE (administrateur Exploitation niveau 1 uniquement).
insert into public.profiles(id,email,role,access_scope)
select u.id,u.email,v.role,v.access_scope
from auth.users u
join (values
 ('a.zinzius@vedettesdeparis.com','admin','all'),
 ('servicetechniquevdp@gmail.com','operator','all'),
 ('navigants@vedettesdeparis.com','operator','checklists_only'),
 ('b.rarrbo@vedettesdeparis.com','operator','none')
) as v(email,role,access_scope) on lower(u.email)=lower(v.email)
on conflict (id) do update
set email=excluded.email, role=excluded.role, access_scope=excluded.access_scope;

create or replace function public.is_tech_checklist_only_user()
returns boolean
language sql stable security definer
set search_path=public
as $$
  select exists(
    select 1 from public.profiles p
    where p.id=auth.uid() and p.access_scope='checklists_only'
  );
$$;
revoke all on function public.is_tech_checklist_only_user() from public;
grant execute on function public.is_tech_checklist_only_user() to authenticated;

create or replace function public.is_tech_access_disabled()
returns boolean
language sql stable security definer
set search_path=public
as $$
  select not exists(
    select 1 from public.profiles p
    where p.id=auth.uid() and p.access_scope in ('all','checklists_only')
  );
$$;
revoke all on function public.is_tech_access_disabled() from public;
grant execute on function public.is_tech_access_disabled() to authenticated;

-- Tables nécessaires à la check-list : accès lecture pour les navigants.
-- Les autres tables publiques sont bloquées pour ce profil.
do $$
declare
  t record;
  pol text;
begin
  for t in
    select c.relname,c.relrowsecurity
    from pg_class c join pg_namespace n on n.oid=c.relnamespace
    where n.nspname='public' and c.relkind='r'
      and c.relname not in ('boats','checklist_items','checklist_submissions','profiles','level_records','exploitation_profiles','exploitation_checklists')
  loop
    pol := 'checklist_scope_'||t.relname;
    if t.relrowsecurity then
      execute format('drop policy if exists %I on public.%I',pol,t.relname);
      execute format(
        'create policy %I on public.%I as restrictive for all to authenticated using (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled()) with check (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled())',
        pol,t.relname
      );
    else
      execute format('alter table public.%I enable row level security',t.relname);
      execute format(
        'create policy %I on public.%I for all to authenticated using (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled()) with check (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled())',
        pol,t.relname
      );
    end if;
  end loop;
end $$;

-- Si ces tables n'avaient pas encore RLS, on l'active sans modifier les droits
-- des comptes classiques ; le profil navigants reçoit uniquement les droits indiqués.
do $$
declare
  t record;
begin
  for t in
    select c.relname,c.relrowsecurity
    from pg_class c join pg_namespace n on n.oid=c.relnamespace
    where n.nspname='public' and c.relkind='r'
      and c.relname in ('boats','checklist_items','checklist_submissions','profiles')
  loop
    if not t.relrowsecurity then
      execute format('alter table public.%I enable row level security',t.relname);
      execute format(
        'create policy %I on public.%I for all to authenticated using (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled()) with check (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled())',
        'non_navigant_full_'||t.relname,t.relname
      );
    end if;
  end loop;
end $$;

-- Les navigants peuvent lire les bateaux, les points de contrôle et leur propre profil.
drop policy if exists navigants_read_boats on public.boats;
create policy navigants_read_boats on public.boats for select to authenticated
using (public.is_tech_checklist_only_user());

drop policy if exists navigants_read_checklist_items on public.checklist_items;
create policy navigants_read_checklist_items on public.checklist_items for select to authenticated
using (public.is_tech_checklist_only_user());

drop policy if exists navigants_read_own_profile on public.profiles;
create policy navigants_read_own_profile on public.profiles for select to authenticated
using (public.is_tech_checklist_only_user() and id=auth.uid());

-- Bloque aussi explicitement le compte b.rarrbo dans tout l'espace TECHNIQUE.
drop policy if exists tech_disabled_block_boats on public.boats;
create policy tech_disabled_block_boats on public.boats as restrictive for all to authenticated
using (not public.is_tech_access_disabled()) with check (not public.is_tech_access_disabled());
drop policy if exists tech_disabled_block_items on public.checklist_items;
create policy tech_disabled_block_items on public.checklist_items as restrictive for all to authenticated
using (not public.is_tech_access_disabled()) with check (not public.is_tech_access_disabled());
drop policy if exists tech_disabled_block_submissions on public.checklist_submissions;
create policy tech_disabled_block_submissions on public.checklist_submissions as restrictive for all to authenticated
using (not public.is_tech_access_disabled()) with check (not public.is_tech_access_disabled());
drop policy if exists tech_disabled_block_profiles on public.profiles;
create policy tech_disabled_block_profiles on public.profiles as restrictive for all to authenticated
using (not public.is_tech_access_disabled()) with check (not public.is_tech_access_disabled());

drop policy if exists navigants_read_all_checklists on public.checklist_submissions;
create policy navigants_read_all_checklists on public.checklist_submissions for select to authenticated
using (public.is_tech_checklist_only_user());

drop policy if exists navigants_insert_checklists on public.checklist_submissions;
create policy navigants_insert_checklists on public.checklist_submissions for insert to authenticated
with check (public.is_tech_checklist_only_user());

-- Les navigants ne peuvent pas modifier les référentiels, les profils ni l'historique.
drop policy if exists navigants_block_boats_insert on public.boats;
create policy navigants_block_boats_insert on public.boats as restrictive for insert to authenticated
with check (not public.is_tech_checklist_only_user());
drop policy if exists navigants_block_boats_update on public.boats;
create policy navigants_block_boats_update on public.boats as restrictive for update to authenticated
using (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled()) with check (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled());
drop policy if exists navigants_block_boats_delete on public.boats;
create policy navigants_block_boats_delete on public.boats as restrictive for delete to authenticated
using (not public.is_tech_checklist_only_user());

drop policy if exists navigants_block_items_insert on public.checklist_items;
create policy navigants_block_items_insert on public.checklist_items as restrictive for insert to authenticated
with check (not public.is_tech_checklist_only_user());
drop policy if exists navigants_block_items_update on public.checklist_items;
create policy navigants_block_items_update on public.checklist_items as restrictive for update to authenticated
using (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled()) with check (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled());
drop policy if exists navigants_block_items_delete on public.checklist_items;
create policy navigants_block_items_delete on public.checklist_items as restrictive for delete to authenticated
using (not public.is_tech_checklist_only_user());

drop policy if exists navigants_block_profile_insert on public.profiles;
create policy navigants_block_profile_insert on public.profiles as restrictive for insert to authenticated
with check (not public.is_tech_checklist_only_user());
drop policy if exists navigants_block_profile_update on public.profiles;
create policy navigants_block_profile_update on public.profiles as restrictive for update to authenticated
using (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled()) with check (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled());
drop policy if exists navigants_block_profile_delete on public.profiles;
create policy navigants_block_profile_delete on public.profiles as restrictive for delete to authenticated
using (not public.is_tech_checklist_only_user());

drop policy if exists navigants_block_checklist_update on public.checklist_submissions;
create policy navigants_block_checklist_update on public.checklist_submissions as restrictive for update to authenticated
using (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled()) with check (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled());
drop policy if exists navigants_block_checklist_delete on public.checklist_submissions;
create policy navigants_block_checklist_delete on public.checklist_submissions as restrictive for delete to authenticated
using (not public.is_tech_checklist_only_user());

-- Le formulaire de check-list peut enregistrer des appoints saisis dans la check-list,
-- mais les navigants ne peuvent ni consulter ni modifier/supprimer le suivi des niveaux.
drop policy if exists tech_disabled_block_level_records on public.level_records;
create policy tech_disabled_block_level_records on public.level_records as restrictive
for all to authenticated
using (not public.is_tech_access_disabled())
with check (not public.is_tech_access_disabled());

do $$
declare enabled boolean;
begin
  select relrowsecurity into enabled from pg_class c
  join pg_namespace n on n.oid=c.relnamespace
  where n.nspname='public' and c.relname='level_records' and c.relkind='r';
  if not coalesce(enabled,false) then
    execute 'alter table public.level_records enable row level security';
    execute 'create policy non_navigant_full_level_records on public.level_records for all to authenticated using (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled()) with check (not public.is_tech_checklist_only_user() and not public.is_tech_access_disabled())';
  else
    execute 'drop policy if exists navigants_block_level_select on public.level_records';
    execute 'create policy navigants_block_level_select on public.level_records as restrictive for select to authenticated using (not public.is_tech_checklist_only_user())';
    execute 'drop policy if exists navigants_block_level_update on public.level_records';
    execute 'create policy navigants_block_level_update on public.level_records as restrictive for update to authenticated using (not public.is_tech_checklist_only_user()) with check (not public.is_tech_checklist_only_user())';
    execute 'drop policy if exists navigants_block_level_delete on public.level_records';
    execute 'create policy navigants_block_level_delete on public.level_records as restrictive for delete to authenticated using (not public.is_tech_checklist_only_user())';
    execute 'drop policy if exists navigants_limit_level_insert on public.level_records';
    execute 'create policy navigants_limit_level_insert on public.level_records as restrictive for insert to authenticated with check (not public.is_tech_checklist_only_user() or source=''checklist'')';
  end if;
end $$;

drop policy if exists navigants_insert_checklist_levels on public.level_records;
create policy navigants_insert_checklist_levels on public.level_records for insert to authenticated
with check (public.is_tech_checklist_only_user() and source='checklist');

-- Les navigants ne peuvent déposer des fichiers que dans le bucket des photos de check-list.
drop policy if exists navigants_storage_bucket_only on storage.objects;
create policy navigants_storage_bucket_only on storage.objects as restrictive
for all to authenticated
using (not public.is_tech_access_disabled() and (bucket_id='checklist-photos' or not public.is_tech_checklist_only_user()))
with check (not public.is_tech_access_disabled() and (bucket_id='checklist-photos' or not public.is_tech_checklist_only_user()));

commit;
