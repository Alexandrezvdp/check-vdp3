-- TECHNIQUE VDP : compte rendu obligatoire lors de la validation d’une tâche du planning
-- À exécuter dans Supabase > SQL Editor avant d’utiliser la nouvelle validation.
-- Cette colonne conserve le problème rencontré et/ou la réparation effectuée.
ALTER TABLE public.tasks
  ADD COLUMN IF NOT EXISTS completion_notes text;
