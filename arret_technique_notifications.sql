-- TECHNIQUE VDP : Arrêts techniques (Gantt) et notifications de suppression
create extension if not exists pgcrypto;

create table if not exists public.technical_stops (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 boat_name text not null,
 start_date date not null,
 end_date date not null,
 created_by uuid references auth.users(id),
 created_at timestamptz not null default now(),
 constraint technical_stops_dates check (end_date >= start_date)
);

create table if not exists public.technical_stop_tasks (
 id uuid primary key default gen_random_uuid(),
 stop_id uuid not null references public.technical_stops(id) on delete cascade,
 title text not null,
 start_date date not null,
 end_date date not null,
 assignee text,
 external boolean not null default false,
 status text not null default 'à faire',
 comments text,
 created_by uuid references auth.users(id),
 created_at timestamptz not null default now(),
 constraint technical_stop_tasks_dates check (end_date >= start_date),
 constraint technical_stop_tasks_status check (status in ('à faire','en cours','en attente','terminé'))
);

create table if not exists public.task_deletion_notifications (
 id uuid primary key default gen_random_uuid(),
 admin_id uuid not null references auth.users(id) on delete cascade,
 deleted_by uuid,
 deleted_by_name text not null,
 task_id text,
 task_title text not null,
 boat_name text,
 task_date date,
 created_at timestamptz not null default now(),
 read_at timestamptz
);

alter table public.technical_stops enable row level security;
alter table public.technical_stop_tasks enable row level security;
alter table public.task_deletion_notifications enable row level security;

drop policy if exists "technical stops authenticated access" on public.technical_stops;
create policy "technical stops authenticated access" on public.technical_stops for all to authenticated using (true) with check (true);
drop policy if exists "technical stop tasks authenticated access" on public.technical_stop_tasks;
create policy "technical stop tasks authenticated access" on public.technical_stop_tasks for all to authenticated using (true) with check (true);
drop policy if exists "admins read deletion notifications" on public.task_deletion_notifications;
create policy "admins read deletion notifications" on public.task_deletion_notifications for select to authenticated using (exists (select 1 from public.profiles p where p.id=auth.uid() and p.role='admin'));
drop policy if exists "admins update deletion notifications" on public.task_deletion_notifications;
create policy "admins update deletion notifications" on public.task_deletion_notifications for update to authenticated using (exists (select 1 from public.profiles p where p.id=auth.uid() and p.role='admin')) with check (exists (select 1 from public.profiles p where p.id=auth.uid() and p.role='admin'));

-- Notification automatique après suppression par un utilisateur non administrateur.
-- Une suppression faite par un administrateur ne crée strictement aucune trace.
create or replace function public.notify_admin_after_task_delete()
returns trigger
language plpgsql
security definer
set search_path = public, auth
as $$
declare
 v_role text;
 v_name text;
 v_title text;
 v_boat text;
 v_date date;
 v_id text;
begin
 select role into v_role from public.profiles where id = auth.uid();
 if v_role = 'admin' then return old; end if;
 select coalesce(u.email, 'Utilisateur') into v_name from auth.users u where u.id = auth.uid();
 v_title := coalesce(to_jsonb(old)->>'task', to_jsonb(old)->>'title', 'Tâche');
 v_boat := coalesce(to_jsonb(old)->>'boat_name', to_jsonb(old)->>'site_name', 'Non renseigné');
 v_id := coalesce(to_jsonb(old)->>'id', '');
 begin v_date := nullif(coalesce(to_jsonb(old)->>'task_date',to_jsonb(old)->>'planned_date'),'')::date; exception when others then v_date := null; end;
 insert into public.task_deletion_notifications(admin_id,deleted_by,deleted_by_name,task_id,task_title,boat_name,task_date)
 select p.id, auth.uid(), coalesce(v_name,'Utilisateur'), v_id, v_title, v_boat, v_date
 from public.profiles p where p.role='admin';
 return old;
end;
$$;

drop trigger if exists notify_admin_task_delete on public.tasks;
create trigger notify_admin_task_delete after delete on public.tasks
for each row execute function public.notify_admin_after_task_delete();
drop trigger if exists notify_admin_weekly_pool_delete on public.weekly_task_pool;
create trigger notify_admin_weekly_pool_delete after delete on public.weekly_task_pool
for each row execute function public.notify_admin_after_task_delete();

-- Seuls les administrateurs peuvent consulter / marquer comme lues les notifications.


-- Évolutions du module Arrêt technique : informations complètes, coûts et couleurs Gantt.
alter table public.technical_stops
  add column if not exists location text,
  add column if not exists description text,
  add column if not exists budget numeric(12,2);

alter table public.technical_stop_tasks
  add column if not exists cost numeric(12,2) not null default 0,
  add column if not exists color text not null default '#3b82f6',
  add column if not exists description text;


-- Liste des interventions à planifier dans chaque arrêt technique.
-- Les tâches restent sans date jusqu'à leur placement dans le diagramme de Gantt.
create table if not exists public.technical_stop_task_backlog (
 id uuid primary key default gen_random_uuid(),
 stop_id uuid not null references public.technical_stops(id) on delete cascade,
 title text not null,
 assignee text,
 description text,
 created_by uuid references auth.users(id),
 created_at timestamptz not null default now()
);

alter table public.technical_stop_task_backlog enable row level security;
drop policy if exists "technical stop task backlog authenticated access" on public.technical_stop_task_backlog;
create policy "technical stop task backlog authenticated access" on public.technical_stop_task_backlog
 for all to authenticated using (true) with check (true);

-- Date réelle de passage au statut terminé, utilisée pour classer les tâches du Gantt.
alter table public.technical_stop_tasks
  add column if not exists completed_at timestamptz;
