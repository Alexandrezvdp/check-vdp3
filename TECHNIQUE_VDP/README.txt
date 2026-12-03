TECHNIQUE VDP — Projet complet

FICHIERS
- index.html : application complète
- config.js : configuration Supabase (conserver vos valeurs)
- manifest.webmanifest : PWA
- sw.js : service worker
- supabase_level_tracking.sql : SQL complet pour les fonctions de suivi

INSTALLATION
1. Remplacer les fichiers de l'application par ceux du dossier TECHNIQUE_VDP.
2. Conserver vos valeurs actuelles dans config.js.
3. Exécuter supabase_level_tracking.sql dans Supabase SQL Editor.
4. Si l'ancienne version reste affichée sur un téléphone, fermer/réouvrir l'application ou effectuer un rechargement forcé pour actualiser le service worker.

INVENTAIRE HUILE & GRAISSE
- Onglet : "Inventaire Huile & Graisse".
- Inventaire séparé par bateau pour les 5 bateaux.
- Les références, systèmes et unités proviennent du fichier Excel fourni.
- Seule la quantité est modifiée lors d'un inventaire.
- Affichage du dernier inventaire par bateau.
- Historique des inventaires.
- Modification et suppression des inventaires enregistrés.
- Date et opérateur enregistrés avec chaque inventaire.

CHECKLISTS
- Une checklist sans anomalie est enregistrée sans préparer d'e-mail.
- Seule une anomalie déclenche la préparation de l'e-mail.
- Le commentaire général est facultatif et ne déclenche pas d'e-mail à lui seul.

AUDITS
- 5 bateaux : Paris Iéna, Paris Trocadéro, Paris Montmartre, Paris Montparnasse, Paris Etoile.
- Audit cosmétique / technique.
- Commentaire par zone avec saisie clavier ou dictée vocale.
- Photos propres à chaque commentaire/zone.
- Historique et export/impression PDF.
- Distribution d'un constat au planning.

SUIVI DES TEMPÉRATURES
- Suivi des températures ligne d'arbre hors Paris Etoile.
- Historique avec modification et suppression.

SUIVI DES NIVEAUX
- Suivi des appoints d'huile et de liquide de refroidissement.
- Historique par bateau, équipement et fluide.


INVENTAIRE (onglet unique)
- L'onglet 'Inventaire' regroupe deux inventaires accessibles par deux boutons : 'Inventaire Huile & Graisse' et 'Inventaire filtre à huile GE Etoile'.
- L'inventaire Huile & Graisse concerne les 5 bateaux et conserve les références du fichier source.
- L'inventaire filtre à huile GE Etoile concerne uniquement Paris Etoile et reprend les 6 références du fichier Excel fourni.
- Dans les deux inventaires, seules les quantités des articles sont modifiables.
- Exécuter le SQL complet supabase_level_tracking.sql pour créer/mettre à jour les tables.


LISTE DES PIECES DE RECHANGE
- Nouvel onglet « Liste des pièces de rechange ».
- Catalogue initial importé depuis Inventaire Service technique 30.09.2026.xlsx (316 lignes).
- Recherche indépendante par Part et Position.
- Ajout, modification de tous les champs et suppression de fiches.
- Exécuter le fichier supabase_level_tracking.sql mis à jour dans Supabase avant d'utiliser l'onglet.


Mise à jour du 14/10/2026 : la liste des pièces de rechange permet aussi la recherche par Model. Chaque fiche affiche la date de dernière modification de quantité. Les quantités saisies dans les inventaires Huile & Graisse et filtres GE sont synchronisées vers les pièces dont le champ Part correspond à la référence inventoriée. Les dates de quantité initiales sont fixées au 30.09.2026 par le SQL.


BON DE COMMANDE / PIECES EN LIVRAISON
- Nouvel onglet « Bon de commande » avec société destinataire, date, références, devis fournisseur, commentaires, lignes multiples et calcul automatique de la TVA à 20 %.
- Numérotation automatique : 2026 525, 2026 526, etc. ; à partir de 2027 : 2027 001, 2027 002, etc.
- Les lignes de type « Pièce » créées depuis un bon de commande sont ajoutées à la liste des pièces avec le statut « En cours de livraison ».
- Dans « Pièces de rechange », le stock est présenté en deux parties : « En stock » et « En cours de livraison ». Le bouton « Réceptionner et ajouter au stock » transfère une pièce reçue vers le stock disponible.
- Exécuter le fichier supabase_level_tracking.sql dans le SQL Editor Supabase pour créer les tables des bons de commande et le compteur annuel.


PIECES DE RECHANGE — MISE A JOUR
- La date « Quantity last updated » est automatiquement mise à jour à la date du jour lorsqu'une quantité en stock est modifiée.
- Nouvelle page « Pièces à quantité zéro » pour repérer les pièces en rupture.
- Le formulaire « Ajouter une pièce » permet de créer une pièce en statut « En cours de livraison » en renseignant la quantité attendue.
- À réception, utiliser le bouton « Réceptionner et ajouter au stock ».

MISE A JOUR DU 15/10/2026 — PIECES EN LIVRAISON ET PRIX
- Après création manuelle d'une pièce en attente de livraison, l'application ouvre automatiquement la page « En attente de livraison » et efface les recherches actives pour que la nouvelle fiche soit visible.
- Le même comportement est appliqué après création d'un bon de commande contenant des pièces.
- Dans le formulaire des pièces de rechange, le montant total HT et le montant TTC sont calculés automatiquement à partir du prix unitaire HT, de la quantité (attendue en livraison ou disponible en stock) et d'une TVA de 20 %.
- Les champs de total sont calculés automatiquement et ne sont pas modifiables manuellement.
- Le cache PWA est passé en version v16.


NOUVEAU — PLANNING HEBDOMADAIRE
1. Dans Supabase > SQL Editor, exécuter le fichier planning_hebdomadaire.sql (une seule fois).
2. Sur GitHub, remplacer index.html et sw.js par les fichiers de ce ZIP.
3. Conserver le config.js actuel.
4. Recharger l’application (au besoin fermer/réouvrir l’application ou forcer le rechargement).

Le planning hebdomadaire permet de préparer une liste de tâches, de les répartir sur les jours de la semaine selon la charge historique par bateau/site, puis de les transférer au planning actuel. L’équipe peut également ajouter des tâches en cours de semaine.
Les tâches non réalisées dont la date est passée sont automatiquement reportées à la date du jour à l’ouverture/au chargement des données. Une note de report est ajoutée au commentaire de la tâche.

MISE À JOUR DU PLANNING AUTOMATIQUE (v24)
- Le bouton du planning quotidien est désormais libellé « Planning ».
- Dans Planning > Planning hebdomadaire, choisir le 1er et le dernier jour, puis cocher « Activer la répartition et la mise à jour automatiques à 22 h ».
- Exécuter le fichier planning_hebdomadaire.sql dans Supabase SQL Editor (ce fichier crée la table des paramètres et la fonction d'automatisation).
- Le job s'appuie sur pg_cron côté Supabase ; si l'extension n'est pas activée/autorisé dans le projet, activer pg_cron dans Supabase puis relancer le bloc de planification en fin du SQL.
- À 22 h heure de Paris, les tâches non terminées du jour sont reportées au lendemain et les tâches de la liste hebdomadaire prévues pour le lendemain sont transférées au planning.
- Important : les tâches déjà planifiées manuellement gardent leur jour ; seules les tâches sans date sont réparties automatiquement. Le système n'agit que lorsque l'option automatique est activée.


ARRÊT TECHNIQUE ET NOTIFICATIONS
- Nouvel onglet « Arrêt technique » avec création d'arrêts et tâches, intervenants internes/externes, statuts et vue Gantt.
- Nouvel onglet « Notifications » visible uniquement par les administrateurs.
- Une suppression d'une tâche de planning par un non-administrateur déclenche une notification administrateur via un trigger Supabase.
- Une suppression effectuée par un administrateur ne génère ni notification ni historique de suppression.
- Exécuter arret_technique_notifications.sql dans Supabase SQL Editor avant d'utiliser ces fonctions.


MODULE COMPTEURS
- Publier index.html et sw.js en conservant config.js.
- Exécuter TECHNIQUE_VDP/compteurs.sql dans Supabase > SQL Editor.
- Le script crée counter_readings et importe les relevés historiques 2026 depuis le classeur COMPTEURS HORAIRES 2026.
- Les saisies hebdomadaires des bateaux utilisent une semaine ISO (YYYY-Www). Le Site VDP utilise une période mensuelle (YYYY-MM).


MISE À JOUR DU MODULE COMPTEURS — SITE VDP (01/12/2026)
- Le formulaire Site VDP regroupe les compteurs d'eau et d'électricité.
- Intégration du compteur général du ponton Vedette (relevés à partir d'octobre 2026).
- Intégration des compteurs de recharge : DC Aval n°1 et AC 250A (recharge de nuit). Les autres prises DC restent disponibles dans le formulaire et affichent un historique lorsqu'un relevé sera saisi.
- Les relevés mensuels de janvier à décembre 2026 du fichier 12.xlsx sont fournis dans compteurs_site_vdp_maj_2026.sql.
- Après publication de index.html et sw.js, exécuter compteurs_site_vdp_maj_2026.sql dans Supabase > SQL Editor pour mettre à jour les relevés. Le script fusionne les nouvelles valeurs avec les données existantes sans supprimer les autres compteurs ni les relevés des bateaux.
- Le fichier config.js doit être conservé sans modification.


GESTION DES 4 COMPTES — MISE À JOUR
Exécuter permissions_multi_compte.sql après création des comptes Auth :
- a.zinzius@vedettesdeparis.com : administrateur niveau 2, accès complet TECHNIQUE et EXPLOITATION.
- b.rarrbo@vedettesdeparis.com : aucun accès TECHNIQUE ; administrateur niveau 1 dans EXPLOITATION.
- servicetechniquevdp@gmail.com : utilisateur TECHNIQUE, droits opérateur habituels.
- navigants@vedettesdeparis.com : accès limité aux check-lists TECHNIQUE, et à toutes les check-lists EXPLOITATION ; aucun autre module.
Le compte navigants peut réaliser les check-lists, consulter l'historique complet et ajouter les photos/valeurs saisies depuis les check-lists. Il ne peut pas accéder aux autres tables/modules ni administrer les référentiels.

Les alertes par anomalie TECHNIQUE sont préparées vers a.zinzius@vedettesdeparis.com. Aucun e-mail n'est préparé si la check-list ne contient aucune anomalie (un simple commentaire ne déclenche pas l'alerte).


MISE À JOUR DU PLANNING – VALIDATION DES TÂCHES
Avant d’utiliser la nouvelle validation des tâches, exécuter dans Supabase > SQL Editor le fichier planning_completion_migration.sql.
Lorsqu’une tâche est marquée comme réalisée, les champs « Personne(s) ayant réellement réalisé le travail » et « Problème rencontré et/ou réparation effectuée » sont obligatoires. Les noms prévus ne sont pas repris automatiquement : il faut saisir les personnes réellement intervenues.
En cas de dévalidation, les informations de réalisation sont effacées et la tâche revient à faire.
