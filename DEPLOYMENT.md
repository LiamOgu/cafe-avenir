# Déploiement manuel sur Railway (Rails 8 + MySQL 8)

## Pré-requis
- Compte Railway + CLI `railway` installée (`npm i -g @railway/cli`).
- Docker installé localement (Railway construit via Dockerfile).
- Clé Rails (`config/master.key`) et secrets présents en local.

## Étape 1 — Initialisation Railway
1. `railway login`
2. `railway init` (ou se placer sur le projet existant).
3. Ajouter une base MySQL 8 : dans Railway, “Add Plugin” > MySQL. Une `DATABASE_URL` est fournie.

## Étape 2 — Variables d’environnement
Dans Railway > Variables, définir :
- `RAILS_MASTER_KEY` : contenu de `config/master.key`
- `DATABASE_URL` : fournie par le plugin MySQL
- `RAILS_ENV=production`, `RACK_ENV=production`
- `RAILS_LOG_LEVEL=info`, `RAILS_SERVE_STATIC_FILES=1`, `RAILS_LOG_TO_STDOUT=1`

## Étape 3 — Export de la base locale
```
bin/export-db
# récupère tmp/db-export-YYYYMMDDHHMMSS.sql.gz
```
Adapter les variables `DB_NAME/DB_USER/DB_PASS/DB_SOCKET` si besoin.

## Étape 4 — Import vers Railway
1. Copier l’archive sur la machine locale (déjà là).
2. `DATABASE_URL=$(railway variables get DATABASE_URL)`  
3. `bin/import-db tmp/db-export-...sql.gz`

## Étape 5 — Déploiement manuel
1. Construire et déployer (Railway lit le Dockerfile) :
   ```
   bin/deploy-railway
   ```
2. Exécuter les migrations (déjà inclus dans le script) :
   ```
   railway run --service web bundle exec rails db:migrate
   ```
3. Vérifier la santé :
   - URL Railway `/up`
   - `railway logs -f --service web`

## Étape 6 — Domaine personnalisé
- Dans Railway > Domains, ajouter le domaine custom.
- Pointer le CNAME vers le domaine Railway fourni. HTTPS est géré automatiquement.

## Dépannage rapide
- **Connexion MySQL** : vérifier `DATABASE_URL` et que l’IP est autorisée (Railway gère en interne).
- **Migrations** : `railway run --service web bundle exec rails db:migrate:status`.
- **Assets / 404** : s’assurer que `RAILS_SERVE_STATIC_FILES=1` et que le build a précompilé (`rake assets:precompile` dans Docker).
- **Healthcheck KO** : regarder les logs, vérifier que `config.silence_healthcheck_path` est bien sur `/up`.

## Automatisation (plus tard)
- Workflow GitHub Actions fourni dans `.github/workflows/deploy.yml` (étapes de déploiement commentées). Décommenter quand prêt et ajouter les secrets `RAILWAY_TOKEN`, `RAILS_MASTER_KEY`.
