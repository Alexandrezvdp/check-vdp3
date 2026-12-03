STRUCTURE DU SITE VDP

Le dépôt est organisé en deux applications indépendantes :
- /TECHNIQUE_VDP/ : application TECHNIQUE, avec son propre config.js, manifest et service worker.
- /EXPLOITATION/ : application EXPLOITATION, avec son propre config.js et son SQL.
- /index.html : page d'accueil qui permet de choisir l'espace.

IMPORTANT
- Les fichiers de configuration restent séparés : TECHNIQUE_VDP/config.js et EXPLOITATION/config.js.
- Les deux espaces utilisent le même projet Supabase (URL et clé publishable), mais leurs destinataires d'alerte restent distincts.
- TECHNIQUE : a.zinzius@vedettesdeparis.com.
- EXPLOITATION : b.rarrbo@vedettesdeparis.com.
- La clé utilisée dans le navigateur est la clé publishable/anon, jamais service_role.

PUBLICATION
1. Remplacer le contenu du dépôt GitHub par le contenu de cette archive en conservant exactement l'arborescence.
2. L'adresse racine du site affiche le choix entre les deux espaces.
3. TECHNIQUE : https://<compte>.github.io/<depot>/TECHNIQUE_VDP/
4. EXPLOITATION : https://<compte>.github.io/<depot>/EXPLOITATION/

Les scripts SQL ne sont pas exécutés par la publication. Ne les exécuter que selon le plan de migration validé.
