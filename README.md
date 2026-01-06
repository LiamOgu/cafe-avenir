# README

📋 ÉTAT DU DÉPLOIEMENT - Café Avenir
✅ CE QUI EST FAIT :
1. Infrastructure Railway
✅ Projet créé : cafe-avenir

✅ Service web : web (lié au répertoire)

✅ Base de données : MySQL 8.0

✅ Variables d'environnement configurées :

DATABASE_URL = mysql://root:nsTbYtycYYIVDcXITxckwsZDsFbkVQxA@crossover.proxy.rlwy.net:49234/railway

RAILS_MASTER_KEY = 3add208dc426053aa25800728e78c04315e840f1ba027773a1487f9a552800e4

RAILS_ENV = production

RAILS_SERVE_STATIC_FILES = true

RAILS_LOG_TO_STDOUT = true

2. Configuration Docker
✅ Dockerfile optimisé pour Railway

✅ Ajout de libvips-dev et libvips pour le traitement d'images

✅ Scripts de déploiement créés :

bin/fix-railway-deploy

bin/export-db

bin/import-db

3. Déploiement
✅ Application déployée : https://web-production-e359.up.railway.app

✅ Health check /up fonctionne (page verte)

🚨 PROBLÈMES RENCONTRÉS :
Problème 1 : RAILS_MASTER_KEY mismatch
Symptôme : ArgumentError: key must be 16 bytes
Cause : La clé dans Railway ne correspond pas à celle utilisée pour chiffrer credentials.yml.enc
Solution tentée :

Généré nouvelle clé : 3add208dc426053aa25800728e78c04315e840f1ba027773a1487f9a552800e4

Synchronisé avec Railway ✅

Problème avec newline dans config/master.key (65 chars au lieu de 64)

Problème 2 : Migrations en échec
Symptôme : ActiveRecord::PendingMigrationError
Cause : Les migrations ne peuvent pas s'exécuter à cause du problème de clé
Blocage : Impossible d'exécuter rails db:migrate sur Railway

Problème 3 : Librairie vips
Symptôme : vips library couldn't be loaded
Solution appliquée : Ajout de libvips-dev et libvips dans Dockerfile ✅

📁 FICHIERS CRÉÉS/MODIFIÉS :
text
cafe-avenir/
├── Dockerfile                    # Multi-stage avec libvips
├── railway.toml                  # Configuration Railway
├── Procfile                      # web: bundle exec puma
├── bin/
│   ├── deploy-railway           # Déploiement manuel
│   ├── export-db                # Export BDD locale
│   ├── import-db                # Import vers Railway
│   └── fix-railway-deploy       # Correction déploiement
├── .github/workflows/deploy.yml # GitHub Actions (commenté)
├── DEPLOYMENT.md                # Guide de déploiement
└── DEPLOYMENT_TROUBLESHOOTING.md # Dépannage
🔧 SOLUTIONS À ESSAYER :
Option A : Désactiver temporairement require_master_key
bash
# 1. Modifier config/environments/production.rb
sed -i 's/config.require_master_key = true/config.require_master_key = false/'

# 2. Déployer
railway up

# 3. Exécuter migrations
railway run rails db:migrate

# 4. Réactiver après
sed -i 's/config.require_master_key = false/config.require_master_key = true/'
Option B : Recréer complètement les credentials
bash
# 1. Supprimer les anciens fichiers
rm config/credentials.yml.enc

# 2. S'assurer que config/master.key a exactement 64 chars
echo -n "3add208dc426053aa25800728e78c04315e840f1ba027773a1487f9a552800e4" > config/master.key

# 3. Créer nouveaux credentials
RAILS_MASTER_KEY=$(cat config/master.key) rails credentials:edit
# Ajouter: secret_key_base: [générer avec rails secret]
Option C : Utiliser mini_magick au lieu de vips
Modifier Gemfile :

ruby
gem 'mini_magick'  # au lieu de image_processing/vips
🚀 PROCHAINES ÉTAPES :
Résoudre RAILS_MASTER_KEY

Vérifier que config/master.key fait exactement 64 caractères (sans newline)

Recréer credentials.yml.enc avec la bonne clé

Exécuter les migrations

bash
railway run rails db:migrate
Importer la BDD locale

bash
bin/export-db
bin/import-db tmp/db-export-*.sql.gz
Tester l'application déployée

https://web-production-e359.up.railway.app

Vérifier /up et les fonctionnalités

📞 INFORMATIONS DE CONNEXION :
URL Railway : https://railway.app/project/906a82db-ca5d-446c-809a-9f00f7ab39d9

URL App : https://web-production-e359.up.railway.app

MySQL Railway :

Host: crossover.proxy.rlwy.net:49234

User: root

Password: nsTbYtycYYIVDcXITxckwsZDsFbkVQxA

Database: railway

💾 COMMANDES UTILES :
bash
# Vérifier l'état
railway status
railway variables

# Logs
railway logs --service web --follow

# Exécuter des commandes sur Railway
railway run rails console
railway run rails db:migrate:status

# Redéployer
railway up
bin/fix-railway-deploy
État actuel : L'application est déployée mais bloque au démarrage à cause des migrations (problème de clé). La BDD MySQL est prête, l'infrastructure est configurée. Il reste à résoudre le problème d'authentification Rails.

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

## Image processing (libvips)

This app uses Active Storage variants via the `image_processing` gem. In production our
Docker image installs the native `libvips` library so the `ruby-vips` backend
can be used. On many developer machines `libvips` is not available — that leads
to runtime errors like:

```
LoadError (Could not open library 'vips.so.42': vips.so.42: cannot open shared object file: No such file or directory)
```

To avoid that locally you have two options:

1. Install the native libvips library on your machine. Examples:

	- Debian/Ubuntu (apt):

```bash
sudo apt-get update
sudo apt-get install -y libvips
```

	- macOS (Homebrew):

```bash
brew install vips
```

2. Use MiniMagick locally (recommended for development and CI)

	The project includes `mini_magick` in the development/test groups and the
	development and test environments are configured to use `:mini_magick` as the
	`config.active_storage.variant_processor`. That means on machines without
	libvips you can install ImageMagick instead. Note that the MiniMagick gem
	is a wrapper around the ImageMagick CLI; the `convert` or `magick` binary
	must be present on your PATH. When the CLI isn't available the app will log
	a warning at boot and will fall back to serving the original uploaded image
	(without applying resize/crop variants):

```bash
# Debian/Ubuntu
sudo apt-get install -y imagemagick

# macOS (Homebrew)
brew install imagemagick
```

If you prefer to use `libvips` in development, remove or change the
`config.active_storage.variant_processor` in `config/environments/development.rb`.

If you run into problems please check the logs — the app now logs a warning when
image processing fails and will gracefully fall back in places where we previously
crashed.

<!-- Carousel feature removed: homepage slides previously available via CarouselSlide have been removed. -->
