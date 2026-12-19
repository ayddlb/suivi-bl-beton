# Base de données du suivi BL béton

La version actuelle de `index.html` conserve les données dans le navigateur (`localStorage`). Le fichier `schema.sql` prépare une base PostgreSQL Supabase avec une ligne par bon de livraison et une sécurité RLS par utilisateur.

## Mise en place
1. Créer un projet sur https://<scrubbed-url-domain>/dashboard (compte nécessaire).
2. Ouvrir **SQL Editor**, coller `schema.sql`, puis exécuter.
3. Dans **Project Settings > API Keys**, récupérer uniquement la **publishable key** (jamais `service_role` ou une clé secrète) et l'URL du projet.
4. Configurer l'authentification Supabase Auth pour l'utilisateur.
5. Brancher l'application sur Supabase via le SDK JS v2 pour `select` et `insert` dans `livraisons_beton`, avec gestion des erreurs et migration des BL locaux.

**Important :** la base n'est pas créée par le seul ajout de ce fichier au dépôt. Aucun BL n'est actuellement synchronisé en ligne. Ne jamais mettre de clé secrète Supabase dans GitHub Pages.
