ELECTROCORNER — KIT DE DÉPART

CONTENU
- index.html : site vitrine responsive
- styles.css / app.js : design et interactions de démonstration
- admin.html : page d'entrée de l'administration (non connectée pour le moment)
- legal.html / privacy.html : pages à compléter
- supabase/schema.sql : structure initiale de la base de données et règles RLS

HÉBERGEMENT CONSEILLÉ
Netlify Free pour le site statique, Supabase Free pour la base de données et l'authentification.
Les offres gratuites ont des limites et peuvent évoluer. Supabase Free peut mettre en pause un projet inactif pendant une semaine. Netlify Free fonctionne avec un quota mensuel de crédits.

MISE EN LIGNE
1. Décompresser le dossier.
2. Créer un dépôt GitHub privé et y déposer les fichiers.
3. Dans Netlify, importer le dépôt. Build command : laisser vide. Publish directory : .
4. Créer un projet Supabase et exécuter supabase/schema.sql dans SQL Editor.
5. Configurer l'authentification Supabase (URL du site et URLs de redirection).
6. Ajouter les variables publiques Supabase lors de l'intégration du client dans app.js.
7. Créer ton compte puis attribuer le rôle admin avec la requête SQL commentée dans schema.sql.

IMPORTANT — ÉTAT ACTUEL
Le design et les pages sont un prototype front-end. Les formulaires, la recherche de suivi et l'administration ne sont PAS encore connectés à une base de données. Ne pas utiliser en production pour collecter des données clients avant l'intégration Supabase, la protection anti-spam, les tests de sécurité et la finalisation des mentions légales / politique de confidentialité.

INFORMATIONS À FINALISER AVANT PUBLICATION
- SIRET et forme juridique après immatriculation
- Adresse professionnelle / domiciliation à publier selon les obligations applicables
- Identité du responsable de publication
- Mentions complètes RGPD : base légale, durées, droits, destinataires et modalités
- Domaine personnalisé éventuel (facultatif, généralement payant)
