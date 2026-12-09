# Mettre Régio à jour en ligne

Vous avez déjà un projet Supabase et un dépôt GitHub : on remplace simplement les fichiers.

1. **Supabase** : SQL Editor > New query > collez tout `schema.sql` > Run. (Un message de réussite, sans erreur.)
2. **GitHub** : ouvrez votre dépôt `regio`.
   - Supprimez `editor.html` : cliquez dessus, puis l'icône poubelle, puis Commit.
   - Retour à l'accueil du dépôt : Add file > Upload files. Glissez `index.html`, `app.html`, `config.js`, `schema.sql`, `README.md` (ils remplacent les anciens), puis Commit changes.
3. Attendez 1 à 2 minutes. Votre adresse `https://VOTRE-PSEUDO.github.io/regio/` affiche la nouvelle page d'accueil ; le bouton « Ouvrir Régio » lance le logiciel.

Plus besoin de configurer d'adresse de connexion dans Supabase : il n'y a plus de comptes.

Test à faire en premier : dans Régio, ajoutez une image, cliquez sur l'icône d'enregistrement, « Enregistrer en ligne », notez le code. Rechargez la page, icône d'ouverture, « Ouvrir avec un code ».
