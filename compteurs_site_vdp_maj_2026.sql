-- Ajout du seul relevé de décembre 2026 pour le Site VDP.
-- Les relevés de janvier à novembre sont déjà à jour et ne sont pas modifiés.
-- À exécuter dans Supabase > SQL Editor après vérification.

begin;

insert into public.counter_readings(asset,period_type,period_key,metrics)
values ('Site VDP','month','2026-12', '{"Eau - Francette":13613,"Eau - Ponton Vedette":16668,"Eau - Café":747,"Eau - Conteneur préparation Café":195,"Electricité (Kwh) - Cuisine FRANCETTE":79822,"Electricité (Kwh) - Restaurant FRANCETTE":30991,"Electricité (Kwh) - Rooftop FRANCETTE":107656,"Electricité (Kwh) - Café KFE":840221,"Electricité (Kwh) - Conteneur Stock KFE":43927,"Electricité (Kwh) - Billeterie":10056,"Electricité (Kwh) - Gustave":93541,"Electricité (Kwh) - Compteur Générale Ponton Vedette (Nouveau compteur)":64134,"Electricité (Kwh) - Prise AC 63A Gustave 1 ELEC BAT":28656,"Electricité (Kwh) - Prise AC 63A Gustave 2 ELEC BAT":18420,"Electricité (Kwh) - Eclairage Crevette + locaux poubelles":679,"Electricité (Kwh) - Prise DC ponton Vedette (Recharge bateaux électriques de jour) - Prise DC Aval n°1":576322,"Electricité (Kwh) - Prise AC 250A ponton Vedette et Gustave (Recharge bateaux électriques de nuit)":1001638}'::jsonb)
on conflict(asset,period_type,period_key)
do update set metrics=public.counter_readings.metrics || excluded.metrics,
              updated_at=now();

commit;
