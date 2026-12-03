-- Planning hebdomadaire TECHNIQUE VDP
-- À exécuter une seule fois dans Supabase > SQL Editor.
create table if not exists public.weekly_task_pool (
  id uuid primary key default gen_random_uuid(),
  week_start date not null,
  boat_name text not null,
  operator_name text,
  task text not null,
  task_comment text,
  planned_date date,
  transferred_task_id uuid,
  created_at timestamptz not null default now()
);

create index if not exists weekly_task_pool_week_start_idx
  on public.weekly_task_pool (week_start);
create index if not exists weekly_task_pool_planned_date_idx
  on public.weekly_task_pool (planned_date);

alter table public.weekly_task_pool enable row level security;

drop policy if exists "weekly_task_pool_select_authenticated" on public.weekly_task_pool;
create policy "weekly_task_pool_select_authenticated"
  on public.weekly_task_pool for select to authenticated using (true);

drop policy if exists "weekly_task_pool_insert_authenticated" on public.weekly_task_pool;
create policy "weekly_task_pool_insert_authenticated"
  on public.weekly_task_pool for insert to authenticated with check (true);

drop policy if exists "weekly_task_pool_update_authenticated" on public.weekly_task_pool;
create policy "weekly_task_pool_update_authenticated"
  on public.weekly_task_pool for update to authenticated using (true) with check (true);

drop policy if exists "weekly_task_pool_delete_authenticated" on public.weekly_task_pool;
create policy "weekly_task_pool_delete_authenticated"
  on public.weekly_task_pool for delete to authenticated using (true);

grant select, insert, update, delete on public.weekly_task_pool to authenticated;

-- Paramètres partagés du mode automatique (un seul enregistrement).
create table if not exists public.weekly_planning_settings (
  id boolean primary key default true check (id = true),
  auto_enabled boolean not null default false,
  start_date date not null default current_date,
  end_date date not null default (current_date + 6),
  updated_at timestamptz not null default now()
);
alter table public.weekly_planning_settings enable row level security;
drop policy if exists "weekly_planning_settings_select_authenticated" on public.weekly_planning_settings;
create policy "weekly_planning_settings_select_authenticated" on public.weekly_planning_settings for select to authenticated using (true);
drop policy if exists "weekly_planning_settings_insert_authenticated" on public.weekly_planning_settings;
create policy "weekly_planning_settings_insert_authenticated" on public.weekly_planning_settings for insert to authenticated with check (true);
drop policy if exists "weekly_planning_settings_update_authenticated" on public.weekly_planning_settings;
create policy "weekly_planning_settings_update_authenticated" on public.weekly_planning_settings for update to authenticated using (true) with check (true);
grant select, insert, update on public.weekly_planning_settings to authenticated;
insert into public.weekly_planning_settings(id, auto_enabled, start_date, end_date)
values (true, false, current_date, current_date + 6) on conflict (id) do nothing;

-- Exécutée par pg_cron chaque heure, mais n'agit qu'à 20 h heure de Paris.
-- Les tâches en retard du jour sont reportées au lendemain ; les tâches prévues
-- pour demain dans la liste hebdomadaire sont transférées vers public.tasks.
create or replace function public.run_weekly_planning_auto_update()
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  cfg public.weekly_planning_settings%rowtype;
  v_today date := (now() at time zone 'Europe/Paris')::date;
  v_tomorrow date := (now() at time zone 'Europe/Paris')::date + 1;
  x record;
  chosen date;
  candidate date;
  score bigint;
  best_score bigint;
  note text;
  new_task_id uuid;
begin
  -- Ne rien faire sauf à 20 h, heure locale française.
  if extract(hour from (now() at time zone 'Europe/Paris')) <> 20 then return; end if;
  select * into cfg from public.weekly_planning_settings where id = true;
  if not found or not cfg.auto_enabled then return; end if;

  -- Report à demain de toute tâche du jour qui n'est pas terminée.
  for x in select id, task_date, task_comment from public.tasks
           where task_date = v_today and status <> 'done' for update
  loop
    note := '[Report automatique à 20 h : tâche non réalisée, date initiale ' || to_char(x.task_date,'DD.MM.YYYY') || ']';
    update public.tasks set task_date = v_tomorrow,
      task_comment = case when coalesce(task_comment,'') like '%' || note || '%' then task_comment
                          else concat_ws(E'\n', nullif(task_comment,''), note) end
    where id = x.id;
  end loop;

  -- Répartit les tâches sans jour dans la période choisie selon la charge actuelle
  -- et l'historique récent du même bateau/site et du même jour de semaine.
  for x in select * from public.weekly_task_pool
           where transferred_task_id is null and planned_date is null
             and week_start <= cfg.end_date
           order by created_at
  loop
    best_score := null; chosen := null;
    for candidate in select generate_series(greatest(cfg.start_date, v_tomorrow), cfg.end_date, interval '1 day')::date loop
      if extract(isodow from candidate) in (6, 7) then continue; end if;
      select
        (select count(*) from public.tasks t where t.task_date = candidate and t.status <> 'done') * 100
        + (select count(*) from public.tasks h where h.boat_name = x.boat_name
             and h.task_date >= candidate - 56 and h.task_date < candidate
             and extract(isodow from h.task_date) = extract(isodow from candidate))
      into score;
      if best_score is null or score < best_score then best_score := score; chosen := candidate; end if;
    end loop;
    if chosen is not null then
      update public.weekly_task_pool set planned_date = chosen where id = x.id;
    end if;
  end loop;

  -- Transfert idempotent des tâches programmées pour demain.
  for x in select * from public.weekly_task_pool
           where transferred_task_id is null and planned_date = v_tomorrow
             and week_start <= cfg.end_date
  loop
    insert into public.tasks(task_date, boat_name, operator_name, task, task_comment, status, photo_urls)
    values (x.planned_date, x.boat_name, x.operator_name, x.task, x.task_comment, 'todo', '[]'::jsonb)
    returning id into new_task_id;
    update public.weekly_task_pool set transferred_task_id = new_task_id where id = x.id;
  end loop;
end;
$$;

-- pg_cron doit être disponible dans le projet Supabase. Le job s'exécute toutes
-- les heures et la fonction filtre elle-même pour ne travailler qu'à 20 h à Paris.
do $$
begin
  create extension if not exists pg_cron;
  perform cron.unschedule(jobid) from cron.job where jobname = 'weekly-planning-auto-update';
  perform cron.schedule('weekly-planning-auto-update', '0 * * * *', $job$select public.run_weekly_planning_auto_update();$job$);
exception when others then
  raise notice 'Planification cron non configurée automatiquement (%). Activez pg_cron dans Supabase puis relancez le bloc cron.', sqlerrm;
end $$;

-- Extensions pour photos des tâches hebdomadaires et indisponibilités.
alter table public.weekly_task_pool
  add column if not exists photo_urls jsonb not null default '[]'::jsonb;

create table if not exists public.weekly_planning_unavailability (
  id uuid primary key default gen_random_uuid(),
  boat_name text not null,
  start_date date not null,
  end_date date not null,
  reason text,
  created_at timestamptz not null default now(),
  constraint weekly_planning_unavailability_dates_check check (end_date >= start_date)
);
create index if not exists weekly_planning_unavailability_dates_idx
  on public.weekly_planning_unavailability (boat_name, start_date, end_date);
alter table public.weekly_planning_unavailability enable row level security;
drop policy if exists "weekly_planning_unavailability_select_authenticated" on public.weekly_planning_unavailability;
create policy "weekly_planning_unavailability_select_authenticated" on public.weekly_planning_unavailability for select to authenticated using (true);
drop policy if exists "weekly_planning_unavailability_insert_authenticated" on public.weekly_planning_unavailability;
create policy "weekly_planning_unavailability_insert_authenticated" on public.weekly_planning_unavailability for insert to authenticated with check (true);
drop policy if exists "weekly_planning_unavailability_delete_authenticated" on public.weekly_planning_unavailability;
create policy "weekly_planning_unavailability_delete_authenticated" on public.weekly_planning_unavailability for delete to authenticated using (true);
grant select, insert, delete on public.weekly_planning_unavailability to authenticated;

-- Actualise la fonction planifiée pour exclure les dates d'indisponibilité et transférer les photos.
create or replace function public.run_weekly_planning_auto_update()
returns void language plpgsql security definer set search_path = public, pg_temp as $$
declare
  cfg public.weekly_planning_settings%rowtype;
  v_today date := (now() at time zone 'Europe/Paris')::date;
  v_tomorrow date := (now() at time zone 'Europe/Paris')::date + 1;
  x record; chosen date; candidate date; score bigint; best_score bigint;
  note text; new_task_id uuid;
begin
  if extract(hour from (now() at time zone 'Europe/Paris')) <> 20 then return; end if;
  select * into cfg from public.weekly_planning_settings where id = true;
  if not found or not cfg.auto_enabled then return; end if;
  for x in select id, task_date, task_comment from public.tasks where task_date < v_tomorrow and status <> 'done' for update loop
    note := '[Report automatique à 20 h : tâche non réalisée, date initiale ' || to_char(x.task_date,'DD.MM.YYYY') || ']';
    update public.tasks set task_date = v_tomorrow,
      task_comment = case when coalesce(task_comment,'') like '%' || note || '%' then task_comment else concat_ws(E'\n', nullif(task_comment,''), note) end
    where id = x.id;
  end loop;
  for x in select * from public.weekly_task_pool where transferred_task_id is null and planned_date is null and week_start <= cfg.end_date order by created_at loop
    best_score := null; chosen := null;
    for candidate in select generate_series(greatest(cfg.start_date, v_tomorrow), cfg.end_date, interval '1 day')::date loop
      if extract(isodow from candidate) in (6, 7) then continue; end if;
      if exists(select 1 from public.weekly_planning_unavailability u where u.boat_name=x.boat_name and candidate between u.start_date and u.end_date) then continue; end if;
      select (select count(*) from public.tasks t where t.task_date=candidate and t.status <> 'done')*100
        + (select count(*) from public.tasks h where h.boat_name=x.boat_name and h.status='done' and h.task_date >= candidate-56 and h.task_date<candidate and extract(isodow from h.task_date)=extract(isodow from candidate))
        into score;
      if best_score is null or score<best_score then best_score:=score; chosen:=candidate; end if;
    end loop;
    if chosen is not null then update public.weekly_task_pool set planned_date=chosen where id=x.id; end if;
  end loop;
  for x in select * from public.weekly_task_pool where transferred_task_id is null and planned_date=v_tomorrow and week_start<=cfg.end_date loop
    if exists(select 1 from public.weekly_planning_unavailability u where u.boat_name=x.boat_name and v_tomorrow between u.start_date and u.end_date) then continue; end if;
    insert into public.tasks(task_date,boat_name,operator_name,task,task_comment,status,photo_urls)
    values(x.planned_date,x.boat_name,x.operator_name,x.task,x.task_comment,'todo',coalesce(x.photo_urls,'[]'::jsonb)) returning id into new_task_id;
    update public.weekly_task_pool set transferred_task_id=new_task_id where id=x.id;
  end loop;
end; $$;

-- L'automatisation est évaluée toutes les heures mais n'agit qu'à 20 h, heure de Paris.
-- Après mise à jour de ce fichier, le job cron existant est remplacé par le bloc ci-dessus.

-- VERSION CORRIGÉE : réévalue chaque soir à 20 h (Europe/Paris) toutes les
-- tâches encore ouvertes de la période, y compris celles déjà transférées.
-- Les tâches terminées ne sont jamais déplacées. Les tâches liées à la liste
-- sont réaffectées sur les jours restants en tenant compte de la charge,
-- de l'historique réellement terminé et des indisponibilités.
create or replace function public.run_weekly_planning_auto_update()
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  cfg public.weekly_planning_settings%rowtype;
  v_today date := (now() at time zone 'Europe/Paris')::date;
  v_tomorrow date := (now() at time zone 'Europe/Paris')::date + 1;
  x record;
  candidate date;
  chosen date;
  score bigint;
  best_score bigint;
  note text;
  new_task_id uuid;
begin
  -- pg_cron appelle la fonction toutes les heures ; une seule exécution utile à 20 h Paris.
  if extract(hour from (now() at time zone 'Europe/Paris')) <> 20 then return; end if;
  select * into cfg from public.weekly_planning_settings where id = true;
  if not found or not cfg.auto_enabled then return; end if;

  -- Reporte les tâches ouvertes du jour ou en retard à demain. Les tâches terminées restent intactes.
  for x in
    select id, task_date, task_comment from public.tasks
    where task_date < v_tomorrow and status <> 'done'
    for update
  loop
    note := '[Report automatique à 20 h : tâche non réalisée, date initiale ' || to_char(x.task_date,'DD.MM.YYYY') || ']';
    update public.tasks
       set task_date = v_tomorrow,
           task_comment = case when coalesce(task_comment,'') like '%' || note || '%'
                               then task_comment
                               else concat_ws(E'\n', nullif(task_comment,''), note) end
     where id = x.id;
  end loop;

  -- Réinitialise uniquement les dates de la liste qui restent à faire et qui ont encore
  -- une tâche quotidienne ouverte (ou qui n'ont pas encore été transférées).
  update public.weekly_task_pool p
     set planned_date = null
   where p.week_start <= cfg.end_date
     and (p.transferred_task_id is null or exists (
       select 1 from public.tasks t
        where t.id = p.transferred_task_id and t.status <> 'done'
     ));

  -- Distribue toutes les tâches restantes sur les jours disponibles à partir de demain.
  -- La charge inclut les tâches quotidiennes non liées à cette liste et les tâches
  -- déjà réaffectées dans cette passe ; l'historique ne compte que les tâches terminées.
  for x in
    select p.* from public.weekly_task_pool p
    where p.week_start <= cfg.end_date
      and (p.transferred_task_id is null
       or exists (select 1 from public.tasks t where t.id = p.transferred_task_id and t.status <> 'done'))
    order by p.created_at, p.id
  loop
    chosen := null;
    best_score := null;
    for candidate in
      select generate_series(greatest(cfg.start_date, v_tomorrow), cfg.end_date, interval '1 day')::date
    loop
      if extract(isodow from candidate) in (6, 7) then continue; end if;
      if exists (
        select 1 from public.weekly_planning_unavailability u
         where u.boat_name = x.boat_name and candidate between u.start_date and u.end_date
      ) then continue; end if;

      select
        (select count(*) from public.tasks t
          where t.task_date = candidate and t.status <> 'done'
            and not exists (select 1 from public.weekly_task_pool p0
                             where p0.transferred_task_id = t.id
                               and (p0.transferred_task_id is null or exists
                                    (select 1 from public.tasks t0 where t0.id=p0.transferred_task_id and t0.status <> 'done')))
        ) * 100
        + (select count(*) from public.weekly_task_pool p1
            where p1.planned_date = candidate
              and p1.id <> x.id
              and (p1.transferred_task_id is null or exists
                   (select 1 from public.tasks t1 where t1.id=p1.transferred_task_id and t1.status <> 'done'))) * 100
        + (select count(*) from public.tasks h
            where h.boat_name = x.boat_name and h.status = 'done'
              and h.task_date >= candidate - 56 and h.task_date < candidate
              and extract(isodow from h.task_date) = extract(isodow from candidate))
        into score;

      if best_score is null or score < best_score then
        best_score := score;
        chosen := candidate;
      end if;
    end loop;

    if chosen is not null then
      update public.weekly_task_pool set planned_date = chosen where id = x.id;
      if x.transferred_task_id is not null then
        update public.tasks set task_date = chosen
         where id = x.transferred_task_id and status <> 'done';
      elsif chosen = v_tomorrow then
        insert into public.tasks(task_date, boat_name, operator_name, task, task_comment, status, photo_urls)
        values (chosen, x.boat_name, x.operator_name, x.task, x.task_comment, 'todo', coalesce(x.photo_urls,'[]'::jsonb))
        returning id into new_task_id;
        update public.weekly_task_pool set transferred_task_id = new_task_id where id = x.id;
      end if;
    end if;
    -- Si aucun jour n'est disponible, planned_date reste NULL : la tâche reste visible dans la liste.
  end loop;
end;
$$;

-- Garantit que le job existe ; la fonction filtre elle-même sur 20 h Paris.
do $$
begin
  create extension if not exists pg_cron;
  perform cron.unschedule(jobid) from cron.job where jobname = 'weekly-planning-auto-update';
  perform cron.schedule('weekly-planning-auto-update', '0 * * * *', $job$select public.run_weekly_planning_auto_update();$job$);
exception when others then
  raise notice 'Job cron non configuré automatiquement (%). Vérifiez pg_cron dans Supabase.', sqlerrm;
end $$;
