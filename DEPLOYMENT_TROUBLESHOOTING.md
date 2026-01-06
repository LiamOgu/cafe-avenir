## Problèmes courants Railway

### 1. Erreur `RAILS_MASTER_KEY` / `key must be 16 bytes`
- Cause fréquente : la variable `RAILS_MASTER_KEY` sur Railway ne correspond pas au contenu exact de `config/master.key`.
- Solution recommandée :
  1. En local : `cat config/master.key` (ne pas partager cette valeur).
  2. Sur Railway : `railway variables set RAILS_MASTER_KEY=...` avec exactement cette valeur.
  3. Redéployer et relancer les migrations.
- Alternative : si `config/master.key` n’existe pas, générer une clé :
  ```bash
  bin/rails secret > config/master.key
  railway variables set RAILS_MASTER_KEY="$(cat config/master.key)"
  ```

### 2. Erreur vips / `Could not open library 'vips.so.42'`
- Cause : la librairie système libvips n’est pas installée dans l’image Docker.
- Correctif appliqué :
  - Le `Dockerfile` installe maintenant :
    - Dans le builder : `libvips-dev`
    - Dans le runtime : `libvips`
- Après modification du `Dockerfile` :
  ```bash
  docker build -t cafe-avenir:railway .
  # puis sur Railway :
  railway up
  ```

### 3. Base de données / MySQL
- Vérifier que `DATABASE_URL` est bien définie sur Railway :
  ```bash
  railway variables get DATABASE_URL
  ```
- Tester une connexion depuis un pod Railway :
  ```bash
  railway run bundle exec rails db:migrate:status
  ```

### 4. Santé / Healthcheck `/up`
- Si Railway signale un healthcheck en échec :
  - Vérifier que l’application démarre bien en local via Docker.
  - Regarder les logs :
    ```bash
    railway logs --service web --follow
    ```
  - Confirmer que `config.silence_healthcheck_path = "/up"` et que l’URL `/up` répond bien en 200.

