ESPACE EXPLOITATION — CHECK-LIST MATELOT

COMPTES ET DROITS
- a.zinzius@vedettesdeparis.com : administrateur niveau 2, accès complet à TECHNIQUE et EXPLOITATION.
- b.rarrbo@vedettesdeparis.com : administrateur niveau 1, accès complet à EXPLOITATION uniquement.
- navigants@vedettesdeparis.com : accès uniquement aux check-lists Matelot et à leur historique complet.
- servicetechniquevdp@gmail.com : aucun accès à EXPLOITATION ; compte utilisateur TECHNIQUE uniquement.

FICHIERS
- index.html : application indépendante EXPLOITATION.
- config.js : configuration Supabase ; alertEmail doit rester b.rarrbo@vedettesdeparis.com.
- exploitation.sql : tables, droits RLS et profils Exploitation.
- CheckList matelot - source.xlsx : classeur Excel fourni.

INSTALLATION
1. Créer les quatre comptes dans Supabase > Authentication > Users.
2. Exécuter TECHNIQUE_VDP/permissions_multi_compte.sql.
3. Exécuter EXPLOITATION/exploitation.sql.
4. Dans EXPLOITATION/config.js, recopier uniquement supabaseUrl et supabaseKey depuis la configuration TECHNIQUE réelle. Conserver alertEmail = b.rarrbo@vedettesdeparis.com.
5. Ne jamais copier une clé service_role dans le navigateur.
6. Accès : https://<votre-domaine-GitHub-Pages>/EXPLOITATION/

FONCTIONNEMENT
- Check-list basée sur les 22 lignes et les conditions par bateau du classeur Excel fourni.
- Administrateurs : consultation de toutes les check-lists, gestion des rôles et suppression des enregistrements.
- Navigants : réalisation des check-lists et consultation de tout l'historique, sans administration.
- Un utilisateur non provisionné dans exploitation_profiles ne peut pas se connecter à cet espace.
- Une anomalie exige une description, est enregistrée dans Supabase et prépare un e-mail vers b.rarrbo@vedettesdeparis.com via mailto.
- Aucune anomalie : aucun e-mail n'est préparé.

IMPORTANT
- Les scripts SQL ne sont pas exécutés automatiquement par la création du ZIP.
- Les courriels utilisent mailto : le logiciel de messagerie s'ouvre et l'utilisateur doit confirmer l'envoi.
- Le ZIP reçu contenait des valeurs fictives dans supabaseUrl et supabaseKey. Conserver vos vraies valeurs de configuration avant de publier.
