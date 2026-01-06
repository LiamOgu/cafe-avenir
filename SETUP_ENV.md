# Guide pour remplir le fichier .env

Ce guide vous explique comment obtenir toutes les valeurs nécessaires pour votre fichier `.env`.

## 📝 Structure du fichier .env

Voici ce que doit contenir votre fichier `.env` sur le serveur :

```bash
# Configuration de la base de données
DB_ROOT_PASSWORD=votre_mot_de_passe_root
DB_PASSWORD=votre_mot_de_passe_utilisateur

# Rails
RAILS_MASTER_KEY=votre_master_key_rails
SECRET_KEY_BASE=votre_secret_key_base_generee
```

## 🔑 Comment obtenir chaque valeur

### 1. DB_ROOT_PASSWORD (Mot de passe root MySQL)

C'est le mot de passe pour l'utilisateur `root` de MySQL/MariaDB.

**Recommandation** : Utilisez un mot de passe fort et sécurisé.

Exemple :
```bash
DB_ROOT_PASSWORD=RootP@ssw0rd123!Secure
```

⚠️ **Important** : Pour le développement/test, vous pouvez utiliser `root`, mais en production, utilisez un mot de passe fort !

### 2. DB_PASSWORD (Mot de passe utilisateur MySQL)

C'est le mot de passe pour l'utilisateur `rails` qui sera créé dans la base de données.

**Recommandation** : Utilisez un mot de passe différent de `DB_ROOT_PASSWORD`.

Exemple :
```bash
DB_PASSWORD=AppP@ssw0rd456!Secure
```

⚠️ **Important** : Pour le développement/test, vous pouvez utiliser `root`, mais en production, utilisez un mot de passe fort et différent !

### 3. RAILS_MASTER_KEY (Clé maître Rails)

Cette clé permet de décrypter `config/credentials.yml.enc`.

#### Option A : Si vous avez déjà un fichier `config/master.key`

```bash
# Sur votre machine locale, dans le dossier du projet
cat config/master.key
```

Copiez le contenu complet et mettez-le dans `.env` :
```bash
RAILS_MASTER_KEY=abcd1234efgh5678ijkl9012mnop3456...
```

#### Option B : Si vous n'avez pas encore de master.key

1. Créez le fichier :
```bash
# Sur votre machine locale
cd /home/liamaugu/Dev/GitHub/cafe-avenir
bin/rails credentials:edit
```

2. Sauvegardez (même vide), cela créera automatiquement `config/master.key`

3. Copiez la clé :
```bash
cat config/master.key
```

#### Option C : Générer une nouvelle clé

Si vous voulez créer une nouvelle clé :

```bash
# Sur votre machine locale
cd /home/liamaugu/Dev/GitHub/cafe-avenir
ruby -r securerandom -e "puts SecureRandom.hex(32)"
```

Cela générera une clé de 64 caractères hexadécimaux.

### 4. SECRET_KEY_BASE (Clé secrète Rails)

Cette clé est utilisée pour signer les cookies et autres données sensibles.

#### Générer la clé :

**Option 1 : Avec Rails (recommandé)**
```bash
# Sur votre machine locale
cd /home/liamaugu/Dev/GitHub/cafe-avenir
bin/rails secret
```

**Option 2 : Avec Ruby directement**
```bash
ruby -r securerandom -e "puts SecureRandom.hex(64)"
```

**Option 3 : Avec Docker (si Ruby n'est pas installé)**
```bash
docker run --rm ruby:3.3.0-slim bash -c "gem install rails -q && rails secret"
```

Cette commande générera une longue chaîne de caractères. Copiez-la complètement.

Exemple de résultat :
```
a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u1v2w3x4y5z6a7b8c9d0e1f2g3h4i5j6k7l8m9n0o1p2q3r4s5t6u7v8w9x0y1z2
```

## 📋 Exemple complet de fichier .env

Voici un exemple complet (remplacez par vos propres valeurs) :

```bash
# Configuration de la base de données
DB_ROOT_PASSWORD=MyRootP@ssw0rd2024!
DB_PASSWORD=MyAppP@ssw0rd2024!

# Rails
RAILS_MASTER_KEY=abcdef1234567890abcdef1234567890abcdef1234567890abcdef1234567890
SECRET_KEY_BASE=a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u1v2w3x4y5z6a7b8c9d0e1f2g3h4i5j6k7l8m9n0o1p2q3r4s5t6u7v8w9x0y1z2
```

## 🚀 Étapes rapides

1. **Sur votre machine locale**, générez les valeurs :
   ```bash
   cd /home/liamaugu/Dev/GitHub/cafe-avenir
   
   # Pour RAILS_MASTER_KEY (si config/master.key existe)
   cat config/master.key
   
   # Pour SECRET_KEY_BASE
   bin/rails secret
   ```

2. **Sur votre serveur**, créez le fichier `.env` :
   ```bash
   cd /var/www/cafe-avenir
   cp env.example .env
   nano .env
   ```

3. **Remplissez** avec vos valeurs générées

4. **Sauvegardez** (Ctrl+X, puis Y, puis Entrée dans nano)

## ⚠️ Sécurité

- **Ne commitez JAMAIS** le fichier `.env` dans Git (il est déjà dans `.gitignore`)
- Utilisez des mots de passe **forts et uniques** en production
- Changez les mots de passe par défaut (`root`) en production
- Gardez ces valeurs **secrètes** et **sécurisées**

## 🔍 Vérification

Pour vérifier que votre `.env` est bien configuré :

```bash
# Sur le serveur
cd /var/www/cafe-avenir
cat .env

# Vérifier que toutes les variables sont présentes
grep -E "DB_ROOT_PASSWORD|DB_PASSWORD|RAILS_MASTER_KEY|SECRET_KEY_BASE" .env
```

Vous devriez voir les 4 variables avec des valeurs non vides.
