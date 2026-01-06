# Guide de déploiement - Café de l'Avenir

Ce guide explique comment configurer et déployer l'application avec Docker et GitHub Actions.

## 📋 Prérequis

- Un serveur VPS (Ubuntu 20.04+ recommandé)
- Accès SSH au serveur
- Un compte GitHub
- Docker et Docker Compose installés sur le serveur

## 🚀 Configuration initiale du serveur

### 1. Installer Docker et Docker Compose

```bash
# Installer Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Installer Docker Compose (plugin)
sudo apt-get update
sudo apt-get install docker-compose-plugin -y

# Vérifier l'installation
docker --version
docker compose version
```

### 2. Créer un utilisateur pour le déploiement

```bash
# Créer l'utilisateur
sudo adduser deploy
sudo usermod -aG docker deploy

# Passer à l'utilisateur deploy
su - deploy
```

### 3. Cloner le dépôt

```bash
# Créer le répertoire de l'application
sudo mkdir -p /var/www
cd /var/www

# Cloner le dépôt (remplacer par votre URL)
sudo git clone https://github.com/VOTRE_USERNAME/cafe-avenir.git
sudo chown -R deploy:deploy /var/www/cafe-avenir

# Aller dans le répertoire
cd /var/www/cafe-avenir
```

### 4. Configurer les variables d'environnement

```bash
# Copier le fichier d'exemple
cp env.example .env

# Éditer le fichier .env
nano .env
```

Remplir les valeurs suivantes :

```bash
# Base de données - Mots de passe sécurisés
DB_ROOT_PASSWORD=votre_mot_de_passe_root_tres_securise
DB_PASSWORD=votre_mot_de_passe_utilisateur_securise

# Rails - Copier depuis votre machine de développement
RAILS_MASTER_KEY=votre_master_key_depuis_config_master_key
SECRET_KEY_BASE=générer_avec_rails_secret
```

**Générer SECRET_KEY_BASE** :

```bash
# Sur votre machine locale
docker run --rm -it ruby:3.3.0-slim bash -c "gem install rails && rails secret"
```

### 5. Configurer la clé SSH pour GitHub Actions

Sur votre **machine locale** :

```bash
# Générer une nouvelle clé SSH
ssh-keygen -t ed25519 -C "github-actions-deploy" -f ~/.ssh/github_deploy -N ""

# Afficher la clé publique (à copier sur le serveur)
cat ~/.ssh/github_deploy.pub

# Afficher la clé privée (à ajouter dans GitHub Secrets)
cat ~/.ssh/github_deploy
```

Sur le **serveur** :

```bash
# Ajouter la clé publique au serveur
mkdir -p ~/.ssh
nano ~/.ssh/authorized_keys
# Coller la clé publique ici
chmod 600 ~/.ssh/authorized_keys
```

## 🔐 Configuration des secrets GitHub

Aller dans votre dépôt GitHub → **Settings** → **Secrets and variables** → **Actions** → **New repository secret**

Ajouter les secrets suivants :

1. **SSH_PRIVATE_KEY**
   - Valeur : Le contenu de `~/.ssh/github_deploy` (la clé privée complète)

2. **SSH_HOST**
   - Valeur : L'adresse IP ou hostname de votre serveur (ex: `192.168.1.100` ou `server.example.com`)

3. **SSH_USER**
   - Valeur : `deploy`

4. **APP_PATH** (optionnel)
   - Valeur : `/var/www/cafe-avenir` (par défaut si non spécifié)

## 📦 Premier déploiement

### Déploiement automatique

1. Pousser votre code sur la branche `main` :
   ```bash
   git push origin main
   ```

2. Le workflow GitHub Actions se déclenchera automatiquement :
   - Les tests s'exécutent
   - Si les tests passent, le déploiement se lance automatiquement

### Déploiement manuel via GitHub Actions

1. Aller dans l'onglet **Actions** de votre dépôt GitHub
2. Sélectionner le workflow **Deploy**
3. Cliquer sur **Run workflow**
4. Sélectionner la branche `main`
5. Cliquer sur **Run workflow**

### Déploiement manuel depuis le serveur

```bash
cd /var/www/cafe-avenir

# Récupérer le code
git pull origin main

# Reconstruire les images
docker compose build --no-cache web

# Redémarrer les services
docker compose down
docker compose up -d

# Exécuter les migrations
docker compose exec web ./bin/rails db:migrate
```

## 🔍 Commandes utiles

### Voir les logs

```bash
# Logs de l'application
docker compose logs -f web

# Logs de la base de données
docker compose logs -f db

# Tous les logs
docker compose logs -f
```

### Accéder à la console Rails

```bash
docker compose exec web ./bin/rails console
```

### Voir le statut des services

```bash
docker compose ps
```

### Redémarrer les services

```bash
docker compose restart
```

### Arrêter les services

```bash
docker compose down
```

### Sauvegarder la base de données

```bash
docker compose exec db mysqldump -u root -p${DB_ROOT_PASSWORD} cafe_avenir_production > backup_$(date +%Y%m%d_%H%M%S).sql
```

### Restaurer la base de données

```bash
docker compose exec -T db mysql -u root -p${DB_ROOT_PASSWORD} cafe_avenir_production < backup_file.sql
```

## 🔒 Sécurité

1. **Ne jamais commiter le fichier `.env`** - Il est déjà dans `.gitignore`
2. **Utiliser des mots de passe forts** pour les variables d'environnement
3. **Configurer un pare-feu** (UFW) sur le serveur :
   ```bash
   sudo ufw allow 22/tcp   # SSH
   sudo ufw allow 80/tcp   # HTTP (si vous configurez un reverse proxy)
   sudo ufw allow 443/tcp  # HTTPS (si vous configurez SSL)
   sudo ufw enable
   ```
4. **Configurer un reverse proxy** (Nginx/Caddy) pour SSL/TLS

## 🌐 Configuration d'un reverse proxy (Nginx)

Exemple de configuration Nginx :

```nginx
server {
    listen 80;
    server_name votre-domaine.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

## 🐛 Dépannage

### L'application ne démarre pas

```bash
# Vérifier les logs
docker compose logs web

# Vérifier la connexion à la base de données
docker compose exec web ./bin/rails db:version
```

### Erreur de connexion à la base de données

```bash
# Vérifier que le service db est démarré
docker compose ps

# Vérifier les logs de la base de données
docker compose logs db

# Tester la connexion
docker compose exec db mysql -u rails -p${DB_PASSWORD} cafe_avenir_production
```

### Les migrations ne s'exécutent pas

```bash
# Exécuter manuellement
docker compose exec web ./bin/rails db:migrate

# Vérifier le statut
docker compose exec web ./bin/rails db:migrate:status
```

## 📝 Notes

- Le port 3000 est exposé par défaut
- Les volumes persistent les données de la base de données et du storage
- Les images sont reconstruites à chaque déploiement
- Les anciennes images Docker sont nettoyées automatiquement
