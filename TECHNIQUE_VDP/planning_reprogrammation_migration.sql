-- TECHNIQUE VDP : suivi du nombre de replanifications des tâches
-- À exécuter une seule fois dans Supabase > SQL Editor.
-- Chaque changement effectif de task_date incrémente automatiquement le compteur,
-- qu'il soit effectué manuellement ou par le report automatique du planning.

ALTER TABLE public.tasks
  ADD COLUMN IF NOT EXISTS reschedule_count integer NOT NULL DEFAULT 0;

UPDATE public.tasks
SET reschedule_count = 0
WHERE reschedule_count IS NULL;

CREATE OR REPLACE FUNCTION public.increment_task_reschedule_count()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  IF OLD.task_date IS DISTINCT FROM NEW.task_date THEN
    NEW.reschedule_count := COALESCE(OLD.reschedule_count, 0) + 1;
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_increment_task_reschedule_count ON public.tasks;

CREATE TRIGGER trg_increment_task_reschedule_count
BEFORE UPDATE OF task_date ON public.tasks
FOR EACH ROW
EXECUTE FUNCTION public.increment_task_reschedule_count();
