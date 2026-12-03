MISE À JOUR DU PLANNING TECHNIQUE

Modifications :
- Suppression du bouton « Tout conforme — valider tous les points » dans les check-lists TECHNIQUE.
- Affichage sur chaque tâche du nombre de fois où elle a été replanifiée.
- Le compteur augmente à chaque changement de date, manuel ou automatique.
- Le compteur est visible dans les vues de tâches à faire, bateau et journée.

INSTALLATION :
1. Publier le contenu de cette archive sur GitHub en conservant les dossiers.
2. Dans Supabase > SQL Editor, exécuter une fois :
   TECHNIQUE_VDP/planning_reprogrammation_migration.sql

Le compteur des anciennes tâches démarre à zéro. Il comptera les changements de date à partir de l'installation du déclencheur SQL.
