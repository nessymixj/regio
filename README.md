# Mettre Régio à jour en ligne

1. **Supabase, réglage** : Authentication > Sign In / Providers > activez « Allow anonymous sign-ins » > Save. (Les utilisateurs ne voient rien : c'est juste ce qui autorise l'envoi des fichiers.)
2. **Supabase, base** : SQL Editor > New query > collez tout `schema.sql` > Run.
3. **GitHub** : à la racine du dépôt (pas dans un dossier), Add file > Upload files : `index.html`, `app.html`, `config.js`, `schema.sql`, `README.md`, puis Commit changes.
4. Attendez 1 à 2 minutes, puis rechargez le site sans cache (Cmd+Maj+R).
