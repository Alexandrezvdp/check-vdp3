-- Module Compteurs TECHNIQUE VDP
-- Table de relevés : une ligne par bateau/semaine ou par site/mois.
create table if not exists public.counter_readings (
 id uuid primary key default gen_random_uuid(),
 asset text not null,
 period_type text not null check (period_type in ('week','month')),
 period_key text not null,
 metrics jsonb not null default '{}'::jsonb,
 observations text,
 updated_by uuid references auth.users(id) on delete set null,
 updated_at timestamptz not null default now(),
 constraint counter_readings_asset_period_unique unique(asset,period_type,period_key)
);
alter table public.counter_readings enable row level security;
drop policy if exists "counter_readings_select_authenticated" on public.counter_readings;
create policy "counter_readings_select_authenticated" on public.counter_readings for select to authenticated using (true);
drop policy if exists "counter_readings_insert_authenticated" on public.counter_readings;
create policy "counter_readings_insert_authenticated" on public.counter_readings for insert to authenticated with check (true);
drop policy if exists "counter_readings_update_authenticated" on public.counter_readings;
create policy "counter_readings_update_authenticated" on public.counter_readings for update to authenticated using (true) with check (true);
drop policy if exists "counter_readings_delete_authenticated" on public.counter_readings;
create policy "counter_readings_delete_authenticated" on public.counter_readings for delete to authenticated using (true);

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W01','{"me_bd": 24, "me_td": 24, "elec_ac": 3445}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W02','{"me_bd": 24, "me_td": 24, "elec_ac": 3651, "elec_dc": 4663}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W03','{"me_bd": 32, "me_td": 32, "elec_ac": 4045, "elec_dc": 2246}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W04','{"me_bd": 78, "me_td": 78, "elec_ac": 5825, "elec_dc": 3981}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W05','{"me_bd": 103, "me_td": 102, "elec_ac": 7025, "elec_dc": 2735}'::jsonb,'En avarie ligne d''arbre Td') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W06','{"me_bd": 103, "me_td": 103, "elec_ac": 7334}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W07','{"me_bd": 104, "me_td": 104, "elec_ac": 7727}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W08','{"me_bd": 104, "me_td": 104, "elec_ac": 7727}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W09','{"me_bd": 104, "me_td": 104, "elec_ac": 7727}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W10','{"me_bd": 104, "me_td": 104, "elec_ac": 8208}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W11','{"me_bd": 104, "me_td": 104, "elec_ac": 8395}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W12','{"me_bd": 104, "me_td": 104, "elec_ac": 8395}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W13','{"me_bd": 104, "me_td": 104, "elec_ac": 8757}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W14','{}'::jsonb,'Chantier Van Praet') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W15','{"me_bd": 113, "me_td": 112, "elec_ac": 9345}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W16','{"me_bd": 139, "me_td": 139, "elec_ac": 10290, "elec_dc": 5582}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W17','{"me_bd": 193, "me_td": 193, "elec_ac": 11970, "elec_dc": 5201}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W18','{"me_bd": 248, "me_td": 249, "elec_ac": 14048}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W19','{"me_bd": 276, "me_td": 277, "elec_ac": 14993}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W20','{"me_bd": 307, "me_td": 309, "elec_ac": 16315}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W21','{"me_bd": 340, "me_td": 342, "elec_ac": 17492}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W22','{"me_bd": 395, "me_td": 398, "elec_ac": 20346}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W23','{"me_bd": 438, "me_td": 442, "elec_ac": 22705, "elec_dc": 3100}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W24','{"me_bd": 490, "me_td": 490, "elec_ac": 24558, "elec_dc": 4393}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W25','{"me_bd": 552, "me_td": 547, "elec_ac": 27157, "elec_dc": 4302}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W26','{"me_bd": 586, "me_td": 589, "elec_ac": 29146, "elec_dc": 1549}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W27','{"me_bd": 670, "me_td": 674, "elec_ac": 32410, "elec_dc": 3583}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W28','{"me_bd": 760, "me_td": 764, "elec_ac": 35848, "elec_dc": 4508}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W29','{"me_bd": 836, "me_td": 839, "elec_ac": 38495, "elec_dc": 3181}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W30','{"me_bd": 893, "me_td": 896, "elec_ac": 40898, "elec_dc": 5582}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W31','{"me_bd": 947, "me_td": 949, "elec_ac": 73723, "elec_dc": 5860}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W32','{"me_bd": 1021, "me_td": 1024, "elec_ac": 46248, "elec_dc": 5103}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W33','{"me_bd": 1101, "me_td": 1105, "elec_ac": 48687}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W34','{"me_bd": 1174, "me_td": 1178, "elec_ac": 51098}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W35','{"me_bd": 1258, "me_td": 1262, "elec_ac": 54264, "elec_dc": 4524}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W36','{"me_bd": 1341, "me_td": 1345, "elec_ac": 56986, "elec_dc": 4261}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W37','{"me_bd": 1414, "me_td": 1418, "elec_ac": 59309, "elec_dc": 3990}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W38','{"me_bd": 1485, "me_td": 1489, "elec_ac": 61792, "elec_dc": 4883}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W39','{"me_bd": 1551, "me_td": 1556, "elec_ac": 63970}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W40','{"me_bd": 1633, "me_td": 1637, "elec_ac": 66662, "elec_dc": 5287}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W41','{"me_bd": 1682, "me_td": 1687, "elec_ac": 68104, "elec_dc": 4919}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W42','{"me_bd": 1722, "me_td": 1729, "elec_ac": 69572, "elec_dc": 4245}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W43','{"me_bd": 1775, "me_td": 1782, "elec_ac": 71483, "elec_dc": 5373}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W44','{"me_bd": 1829, "me_td": 1836, "elec_ac": 73227}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montmartre','week','2026-W45','{"me_bd": 1865, "me_td": 1872, "elec_ac": 74425, "elec_dc": 4199}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W01','{"me_bd": 1965, "me_td": 1963, "elec_ac": 85648}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W02','{"me_bd": 1980, "me_td": 1978, "elec_ac": 86364, "elec_dc": 4663}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W03','{"me_bd": 1981, "me_td": 1979, "elec_ac": 86571, "elec_dc": 2246}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W04','{"me_bd": 1981, "me_td": 1979, "elec_ac": 86907, "elec_dc": 3981}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W05','{"me_bd": 1981, "me_td": 1979, "elec_ac": 86769, "elec_dc": 2735}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W06','{}'::jsonb,'Au chantier CNVP') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W07','{"me_bd": 1990, "me_td": 1988, "elec_ac": 87188}'::jsonb,'En avarie ligne d''arbre') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W08','{"me_bd": 1990, "me_td": 1988, "elec_ac": 87393}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W09','{"me_bd": 1990, "me_td": 1988, "elec_ac": 87451}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W10','{"me_bd": 1990, "me_td": 1988, "elec_ac": 87711}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W11','{"me_bd": 1990, "me_td": 1988, "elec_ac": 87806}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W12','{"me_bd": 1990, "me_td": 1988}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W13','{"me_bd": 1990, "me_td": 1988, "elec_ac": 88353}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W14','{"me_bd": 1990, "me_td": 1988, "elec_ac": 88469}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W15','{"me_bd": 1992, "me_td": 1990, "elec_ac": 88639}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W16','{}'::jsonb,'Au chantier CNVP') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W18','{"me_bd": 1998, "me_td": 1999, "elec_ac": 89257}'::jsonb,'Probléme lignage ligne d''arbre Bd') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W19','{"me_bd": 2004, "me_td": 2002, "elec_ac": 89526}'::jsonb,'Avarie pompe eaux grises') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W20','{"me_bd": 2005, "me_td": 2003, "elec_ac": 89701}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W21','{"me_bd": 2006, "me_td": 2004, "elec_ac": 89806}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W22','{"me_bd": 2047, "me_td": 2045, "elec_ac": 90909.3}'::jsonb,'Réfection Bar') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W23','{"me_bd": 2068, "me_td": 2065, "elec_ac": 91558, "elec_dc": 3100}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W24','{"me_bd": 2140, "me_td": 2138, "elec_ac": 93812, "elec_dc": 4393}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W25','{"me_bd": 2218, "me_td": 2216, "elec_ac": 96042, "elec_dc": 4302}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W26','{"me_bd": 2280, "me_td": 2279, "elec_ac": 98713, "elec_dc": 1549}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W27','{"me_bd": 2357, "me_td": 2355, "elec_ac": 101266, "elec_dc": 3583}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W28','{"me_bd": 2444, "me_td": 2442, "elec_ac": 103760, "elec_dc": 4508}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W29','{"me_bd": 2521, "me_td": 2521, "elec_ac": 106299, "elec_dc": 3181}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W30','{"me_bd": 2609, "me_td": 2609, "elec_ac": 108986, "elec_dc": 5582}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W31','{"me_bd": 2687, "me_td": 2688, "elec_ac": 111534, "elec_dc": 5860}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W32','{"me_bd": 2751, "me_td": 2752, "elec_ac": 113680, "elec_dc": 5103}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W33','{"me_bd": 2836, "me_td": 2837, "elec_ac": 116336}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W34','{"me_bd": 2920, "me_td": 2922, "elec_ac": 119117}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W35','{"me_bd": 2960, "me_td": 2963, "elec_ac": 120640, "elec_dc": 4524}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W36','{"elec_dc": 4261}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W37','{"me_bd": 3027, "me_td": 3029, "elec_ac": 122783, "elec_dc": 3990}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W38','{"me_bd": 3096, "me_td": 3099, "elec_ac": 125484, "elec_dc": 4883}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W39','{"me_bd": 3162, "me_td": 3165, "elec_ac": 128042}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W40','{"me_bd": 3231, "me_td": 3235, "elec_ac": 130577, "elec_dc": 5287}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W41','{"me_bd": 3300, "me_td": 3303, "elec_ac": 133042, "elec_dc": 4919}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W42','{"me_bd": 3318, "me_td": 3322, "elec_ac": 133999, "elec_dc": 4245}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W43','{"me_bd": 3347, "me_td": 3351, "elec_ac": 135168, "elec_dc": 5373}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W44','{"me_bd": 3347, "me_td": 3351, "elec_ac": 135440}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Montparnasse','week','2026-W45','{"me_bd": 3355, "me_td": 3359, "elec_ac": 135923, "elec_dc": 4199}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W01','{"me_bd": 3824, "me_td": 3852, "elec_ac": 228336}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W02','{"me_bd": 3825, "me_td": 3913, "elec_ac": 232532, "elec_dc": 4663}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W03','{"me_bd": 3916, "me_td": 3942, "elec_ac": 234607, "elec_dc": 2246}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W04','{"me_bd": 3927, "me_td": 3953, "elec_ac": 235790, "elec_dc": 3981}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W05','{"me_bd": 3927, "me_td": 3953, "elec_ac": 236185, "elec_dc": 2735}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W06','{}'::jsonb,'Au chantier CNVP') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W13','{"me_bd": 3956, "me_td": 3977, "elec_ac": 237989}'::jsonb,'Avarie ligne d''arbre Bd') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W14','{"me_bd": 3959, "me_td": 3980, "elec_ac": 237989}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W15','{"me_bd": 4025, "me_td": 4044, "elec_ac": 241039}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W16','{"me_bd": 4094, "me_td": 4114, "elec_ac": 244172, "elec_dc": 5582}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W17','{"me_bd": 4166, "me_td": 4185, "elec_ac": 247682, "elec_dc": 5201}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W18','{"me_bd": 4236, "me_td": 4256, "elec_ac": 251325}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W19','{"me_bd": 4307, "me_td": 4327, "elec_ac": 255005}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W20','{"me_bd": 4365, "me_td": 4384, "elec_ac": 257741}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W21','{}'::jsonb,'Au chantier CNVP') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W28','{"me_bd": 4368, "me_td": 4388, "elec_ac": 258575}'::jsonb,'Sur Site : avarie butée Td') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W29','{"me_bd": 4386, "me_td": 4406, "elec_ac": 260050, "elec_dc": 3181}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W30','{"me_bd": 4457, "me_td": 4478, "elec_ac": 263507, "elec_dc": 5582}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W31','{"me_bd": 4535, "me_td": 4556, "elec_ac": 266654, "elec_dc": 5860}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W32','{"me_bd": 4560, "me_td": 4581, "elec_ac": 268154, "elec_dc": 5103}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W33','{"me_bd": 4624, "me_td": 4645, "elec_ac": 271712}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W34','{"me_bd": 4704, "me_td": 4725, "elec_ac": 276089}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W35','{"me_bd": 4774, "me_td": 4795, "elec_ac": 280003, "elec_dc": 4524}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W36','{"me_bd": 4814, "me_td": 4835, "elec_ac": 282423, "elec_dc": 4261}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W37','{"me_bd": 4890, "me_td": 4912, "elec_ac": 286092, "elec_dc": 3990}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W38','{"me_bd": 4952, "me_td": 4974, "elec_ac": 289134, "elec_dc": 4883}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W39','{"me_bd": 5002, "me_td": 5024, "elec_ac": 291667}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W40','{"me_bd": 5064, "me_td": 5087, "elec_ac": 294588, "elec_dc": 5287}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W41','{"me_bd": 5129, "me_td": 5152, "elec_ac": 298000, "elec_dc": 4919}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W42','{"me_bd": 5196, "me_td": 5219, "elec_ac": 301404, "elec_dc": 4245}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W43','{"me_bd": 5269, "me_td": 5293, "elec_ac": 305418, "elec_dc": 5373}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W44','{"me_bd": 5341, "me_td": 5364, "elec_ac": 309004}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Iéna','week','2026-W45','{"me_bd": 5401, "me_td": 5425, "elec_ac": 312393, "elec_dc": 4199}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W01','{"me_bd": 5796, "me_td": 5824, "elec_ac": 309352}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W02','{"me_bd": 5845, "me_td": 5874, "elec_ac": 312963, "elec_dc": 4663}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W03','{"me_bd": 5872, "me_td": 5902, "elec_ac": 314957, "elec_dc": 2246}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W04','{"me_bd": 5936, "me_td": 5961, "elec_ac": 318918, "elec_dc": 3981}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W05','{"me_bd": 5993, "me_td": 6025, "elec_ac": 322455, "elec_dc": 2735}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W06','{"me_bd": 6058, "me_td": 6091, "elec_ac": 326398}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W07','{"me_bd": 6116, "me_td": 6148, "elec_ac": 329984, "elec_dc": 2360}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W08','{"me_bd": 6161, "me_td": 6194, "elec_ac": 332657, "elec_dc": 1727}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W09','{"me_bd": 6161, "me_td": 6195, "elec_ac": 333171, "elec_dc": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W10','{"me_bd": 6226, "me_td": 6259, "elec_ac": 336298}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W11','{"me_bd": 6292, "me_td": 6325, "elec_ac": 340591}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W12','{"me_bd": 6358, "me_td": 6392, "elec_ac": 345283}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W13','{"me_bd": 6422, "me_td": 6455, "elec_ac": 349287}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W14','{"me_bd": 6488, "me_td": 6521, "elec_ac": 353386, "elec_dc": 2575}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W15','{"me_bd": 6552, "me_td": 6584, "elec_ac": 356792}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W16','{"me_bd": 6618, "me_td": 6650, "elec_ac": 360926, "elec_dc": 5582}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W17','{"me_bd": 6663, "me_td": 6695, "elec_ac": 366431, "elec_dc": 5201}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W18','{"me_bd": 6705, "me_td": 6737, "elec_ac": 366688}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W19','{"me_bd": 6770, "me_td": 6803, "elec_ac": 370664}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W20','{"me_bd": 6831, "me_td": 6863, "elec_ac": 374016}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W21','{"me_bd": 6899, "me_td": 6932, "elec_ac": 377579}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W22','{"me_bd": 6962, "me_td": 6997, "elec_ac": 381231}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W23','{"me_bd": 7061, "me_td": 7064, "elec_ac": 384602, "elec_dc": 3100}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W24','{"me_bd": 7094, "me_td": 7126, "elec_ac": 387918, "elec_dc": 4393}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W25','{"me_bd": 7155, "me_td": 7188, "elec_ac": 391587, "elec_dc": 4302}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W26','{"me_bd": 7202, "me_td": 7168, "elec_ac": 392776, "elec_dc": 1549}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W27','{"me_bd": 7236, "me_td": 7269, "elec_ac": 396538, "elec_dc": 3583}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W28','{"me_bd": 7314, "me_td": 7348, "elec_ac": 400589, "elec_dc": 4508}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W29','{"me_bd": 7374, "me_td": 7410, "elec_ac": 403709, "elec_dc": 3181}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W30','{"me_bd": 7449, "me_td": 7486, "elec_ac": 406746, "elec_dc": 5582}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W31','{"me_bd": 7526, "me_td": 7562, "elec_ac": 411311, "elec_dc": 5860}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W32','{"me_bd": 7593, "me_td": 7630, "elec_ac": 415499, "elec_dc": 5103}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W33','{"me_bd": 7656, "me_td": 7693, "elec_ac": 418781}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W34','{"me_bd": 7708, "me_td": 7745, "elec_ac": 422680}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W35','{"me_bd": 7774, "me_td": 7811, "elec_ac": 426853, "elec_dc": 4524}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W36','{"me_bd": 7816, "me_td": 7854, "elec_ac": 430052, "elec_dc": 4261}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W37','{"me_bd": 7816, "me_td": 7854, "elec_ac": 431132}'::jsonb,'En Equilibrage batteries') on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W38','{"me_bd": 7816, "me_td": 7854, "elec_ac": 431192}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W39','{"me_bd": 7841, "me_td": 7880, "elec_ac": 433306}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W40','{"me_bd": 7859, "me_td": 7898, "elec_ac": 435919, "elec_dc": 5287}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W41','{"me_bd": 7907, "me_td": 7944, "elec_ac": 438532, "elec_dc": 4919}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W42','{"me_bd": 7981, "me_td": 8018, "elec_ac": 442525, "elec_dc": 4245}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W43','{"me_bd": 8042, "me_td": 8080, "elec_ac": 446069, "elec_dc": 5373}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W44','{"me_bd": 8112, "me_td": 8149, "elec_ac": 449606}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Trocadéro','week','2026-W45','{"me_bd": 8170, "me_td": 8207, "elec_ac": 452791, "elec_dc": 4199}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W01','{"ge_bd": 44478, "ge_td": 43278, "visit_500_bd": 44391, "visit_500_td": 43180, "visit_200": 44391, "go_in": 1537}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W02','{"ge_bd": 44478, "ge_td": 43278, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W03','{"ge_bd": 44478, "ge_td": 43278, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W04','{"go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W05','{"ge_bd": 44491, "ge_td": 43293, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W06','{"ge_bd": 44492, "ge_td": 43294, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W07','{"ge_bd": 44556, "ge_td": 43356, "visit_200": 44556, "go_in": 1560}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W08','{"ge_bd": 44593, "ge_td": 43393, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W09','{"ge_bd": 44594, "ge_td": 43394, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W10','{"ge_bd": 44633, "ge_td": 43446, "go_in": 1654}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W11','{"ge_bd": 44735, "ge_td": 43535, "go_in": 2300}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W12','{"ge_bd": 44768, "ge_td": 43569, "visit_500_bd": 44741, "visit_500_td": 43541, "visit_200": 44741, "go_in": 1081}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W13','{"ge_bd": 44840, "ge_td": 43641, "go_in": 2092}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W14','{"ge_bd": 44917, "ge_td": 43718, "visit_200": 44904, "go_in": 1823}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W15','{"ge_bd": 45018, "ge_td": 43819, "go_in": 2123}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W16','{"ge_bd": 45068, "ge_td": 43869, "go_in": 1900}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W17','{"ge_bd": 45131, "ge_td": 43931, "visit_200": 45118, "go_in": 1512}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W18','{"ge_bd": 45232, "ge_td": 44032, "go_in": 1835}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W19','{"ge_bd": 45297, "ge_td": 44099, "visit_500_bd": 45297, "visit_500_td": 44097, "visit_200": 45297, "go_in": 2500}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W20','{"ge_bd": 45349, "ge_td": 44151, "go_in": 847}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W21','{"ge_bd": 45445, "ge_td": 44246, "go_in": 2866}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W22','{"ge_bd": 45516, "ge_td": 44317, "visit_200": 45494, "go_in": 1384}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W23','{"ge_bd": 45595, "ge_td": 44394, "go_in": 1700}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W24','{"ge_bd": 45645, "ge_td": 44443, "go_in": 622}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W25','{"ge_bd": 45651, "ge_td": 44450, "go_in": 542}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W26','{"ge_bd": 45651, "ge_td": 44450, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W27','{"ge_bd": 45655, "ge_td": 44456, "visit_500_bd": 45655, "visit_500_td": 44456, "visit_200": 45655, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W28','{"ge_bd": 45656, "ge_td": 44457, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W29','{"ge_bd": 45662, "ge_td": 44463, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W30','{"ge_bd": 45673, "ge_td": 44474, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W31','{"ge_bd": 45673, "ge_td": 44474, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W32','{"ge_bd": 45674, "ge_td": 44475, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W33','{"ge_bd": 45674, "ge_td": 44475, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W34','{"ge_bd": 45678, "ge_td": 44479, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W35','{"ge_bd": 45696, "ge_td": 44497, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W36','{"ge_bd": 45727, "ge_td": 44528, "go_in": 1444}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W37','{"ge_bd": 45811, "ge_td": 44613, "go_in": 1504}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W38','{"ge_bd": 45842, "ge_td": 44644, "visit_200": 45829, "go_in": 1263}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W39','{"ge_bd": 45860, "ge_td": 44662, "go_in": 716}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W40','{"ge_bd": 45860, "ge_td": 44663, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W41','{"ge_bd": 45888, "ge_td": 44690, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W42','{"ge_bd": 45933, "ge_td": 44739, "go_in": 1522}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W43','{"ge_bd": 45947, "ge_td": 44752, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W44','{"go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Paris Etoile','week','2026-W45','{"ge_bd": 45957, "ge_td": 44762, "go_in": 0}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-01','{"Eau - Francette": 10476, "Eau - Ponton Vedette": 14031, "Eau - Café": 492, "Eau - Conteneur préparation Café": 52, "Electricité (Kwh) - Cuisine FRANCETTE": 6101, "Electricité (Kwh) - Restaurant FRANCETTE": 27190, "Electricité (Kwh) - Rooftop FRANCETTE": 86794, "Electricité (Kwh) - Café KFE": 781488, "Electricité (Kwh) - Conteneur Stock KFE": 24278, "Electricité (Kwh) - Billeterie": 5485, "Electricité (Kwh) - Gustave": 48780, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 15046, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 14143, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 103}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-02','{"Eau - Francette": 10650, "Eau - Ponton Vedette": 14155, "Eau - Café": 505, "Eau - Conteneur préparation Café": 54, "Electricité (Kwh) - Cuisine FRANCETTE": 6256, "Electricité (Kwh) - Restaurant FRANCETTE": 27463, "Electricité (Kwh) - Rooftop FRANCETTE": 88089, "Electricité (Kwh) - Café KFE": 785568, "Electricité (Kwh) - Conteneur Stock KFE": 24184, "Electricité (Kwh) - Billeterie": 5975, "Electricité (Kwh) - Gustave": 54866, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 16562, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 14814, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 138}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-03','{"Eau - Francette": 10847, "Eau - Ponton Vedette": 14279, "Eau - Café": 514, "Eau - Conteneur préparation Café": 56, "Electricité (Kwh) - Cuisine FRANCETTE": 6427, "Electricité (Kwh) - Restaurant FRANCETTE": 27788, "Electricité (Kwh) - Rooftop FRANCETTE": 89489, "Electricité (Kwh) - Café KFE": 789013, "Electricité (Kwh) - Conteneur Stock KFE": 25250, "Electricité (Kwh) - Billeterie": 6300, "Electricité (Kwh) - Gustave": 58645, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 17154, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 15222, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 168}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-04','{"Eau - Francette": 11127, "Eau - Ponton Vedette": 14524, "Eau - Café": 533, "Eau - Conteneur préparation Café": 59, "Electricité (Kwh) - Cuisine FRANCETTE": 6656, "Electricité (Kwh) - Restaurant FRANCETTE": 28172, "Electricité (Kwh) - Rooftop FRANCETTE": 91240, "Electricité (Kwh) - Café KFE": 793996, "Electricité (Kwh) - Conteneur Stock KFE": 26004, "Electricité (Kwh) - Billeterie": 6633, "Electricité (Kwh) - Gustave": 61443, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 17170, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 15216, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 204}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-05','{"Eau - Francette": 11441, "Eau - Ponton Vedette": 14851, "Eau - Café": 563, "Eau - Conteneur préparation Café": 64, "Electricité (Kwh) - Cuisine FRANCETTE": 6879, "Electricité (Kwh) - Restaurant FRANCETTE": 28496, "Electricité (Kwh) - Rooftop FRANCETTE": 93191, "Electricité (Kwh) - Café KFE": 801227, "Electricité (Kwh) - Conteneur Stock KFE": 28166, "Electricité (Kwh) - Billeterie": 7152, "Electricité (Kwh) - Gustave": 64666, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 17614, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 16163, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 272}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-06','{"Eau - Francette": 11717, "Eau - Ponton Vedette": 15102, "Eau - Café": 590, "Eau - Conteneur préparation Café": 69, "Electricité (Kwh) - Cuisine FRANCETTE": 7069, "Electricité (Kwh) - Restaurant FRANCETTE": 28821, "Electricité (Kwh) - Rooftop FRANCETTE": 95098, "Electricité (Kwh) - Café KFE": 806907, "Electricité (Kwh) - Conteneur Stock KFE": 30398, "Electricité (Kwh) - Billeterie": 7496, "Electricité (Kwh) - Gustave": 67229, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 17958, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 16627, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 334}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-07','{"Eau - Francette": 12063, "Eau - Ponton Vedette": 15383, "Eau - Café": 622, "Eau - Conteneur préparation Café": 77, "Electricité (Kwh) - Cuisine FRANCETTE": 7264, "Electricité (Kwh) - Restaurant FRANCETTE": 29209, "Electricité (Kwh) - Rooftop FRANCETTE": 97437, "Electricité (Kwh) - Café KFE": 813136, "Electricité (Kwh) - Conteneur Stock KFE": 33717, "Electricité (Kwh) - Billeterie": 7945, "Electricité (Kwh) - Gustave": 72527, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 20011, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 16708, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 399}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-08','{"Eau - Francette": 12457, "Eau - Ponton Vedette": 15707, "Eau - Café": 657, "Eau - Conteneur préparation Café": 95, "Electricité (Kwh) - Cuisine FRANCETTE": 23057, "Electricité (Kwh) - Restaurant FRANCETTE": 29537, "Electricité (Kwh) - Rooftop FRANCETTE": 99880, "Electricité (Kwh) - Café KFE": 819469, "Electricité (Kwh) - Conteneur Stock KFE": 37381, "Electricité (Kwh) - Billeterie": 8383, "Electricité (Kwh) - Gustave": 76336, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 21465, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 16708, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 468}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-09','{"Eau - Francette": 12769, "Eau - Ponton Vedette": 15973, "Eau - Café": 689, "Eau - Conteneur préparation Café": 121, "Electricité (Kwh) - Cuisine FRANCETTE": 37111, "Electricité (Kwh) - Restaurant FRANCETTE": 29827, "Electricité (Kwh) - Rooftop FRANCETTE": 102078, "Electricité (Kwh) - Café KFE": 825067, "Electricité (Kwh) - Conteneur Stock KFE": 39875, "Electricité (Kwh) - Billeterie": 8819, "Electricité (Kwh) - Gustave": 79756, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 23668, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 16724, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 525}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-10','{"Eau - Francette": 13083, "Eau - Ponton Vedette": 16273, "Eau - Café": 713, "Eau - Conteneur préparation Café": 149, "Electricité (Kwh) - Cuisine FRANCETTE": 51412, "Electricité (Kwh) - Restaurant FRANCETTE": 30144, "Electricité (Kwh) - Rooftop FRANCETTE": 104153, "Electricité (Kwh) - Café KFE": 830980, "Electricité (Kwh) - Conteneur Stock KFE": 41833, "Electricité (Kwh) - Billeterie": 9210, "Electricité (Kwh) - Gustave": 83118, "Electricité (Kwh) - Compteur Générale Ponton Vedette (Nouveau compteur)": 13908, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 26654, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 17353, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 587}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;

insert into public.counter_readings(asset,period_type,period_key,metrics,observations) values ('Site VDP','month','2026-11','{"Eau - Francette": 13386, "Eau - Ponton Vedette": 16548, "Eau - Café": 735, "Eau - Conteneur préparation Café": 174, "Electricité (Kwh) - Cuisine FRANCETTE": 66148, "Electricité (Kwh) - Restaurant FRANCETTE": 30589, "Electricité (Kwh) - Rooftop FRANCETTE": 106036, "Electricité (Kwh) - Café KFE": 836777, "Electricité (Kwh) - Conteneur Stock KFE": 43081, "Electricité (Kwh) - Billeterie": 9599, "Electricité (Kwh) - Gustave": 87137, "Electricité (Kwh) - Compteur Générale Ponton Vedette (Nouveau compteur)": 38236, "Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT": 27092, "Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT": 17529, "Electricité (Kwh) - Eclairage Crevette + locaux poubelles": 647}'::jsonb,NULL) on conflict(asset,period_type,period_key) do nothing;
