# Régio — mise en ligne

1. Créez un projet sur supabase.com (choisissez une région européenne).
2. SQL Editor : collez `schema.sql` puis Run.
3. Authentication > URL Configuration : mettez l'adresse de votre site dans « Site URL » et dans « Redirect URLs ».
4. Settings > API : copiez l'URL et la clé `anon` (publique) dans `config.js`.
5. Déposez ce dossier sur un hébergeur statique (Cloudflare Pages, Netlify…). Le site doit être en **https**.

Limites à vérifier chez Supabase : taille maximale par fichier (50 Mo sur l'offre gratuite d'après mes souvenirs, réglable dans Storage > Settings sur les offres payantes) et stockage total.
Les e-mails de connexion du plan gratuit sont limités en nombre : configurez votre propre SMTP avant un vrai lancement.
