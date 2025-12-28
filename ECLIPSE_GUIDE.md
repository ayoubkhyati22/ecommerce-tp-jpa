# Configuration Eclipse pour le TP JPA E-Commerce

## 📋 Prérequis Eclipse

- **Eclipse IDE for Enterprise Java and Web Developers** (version 2021-06 ou supérieure)
- **JDK 11 ou 17** configuré dans Eclipse
- **Maven** intégré (inclus par défaut dans Eclipse EE)
- **TomEE 8.0.16** (Plume ou Plus) téléchargé et décompressé

## 🚀 Import du Projet dans Eclipse

### Option 1 : Import Maven Project (Recommandé)

1. **File → Import...**
2. Sélectionner **Maven → Existing Maven Projects**
3. Cliquer **Next**
4. **Browse** → Sélectionner le dossier `ecommerce-tp`
5. Cocher le projet dans la liste
6. Cliquer **Finish**

### Option 2 : Import depuis Git

1. **File → Import...**
2. Sélectionner **Git → Projects from Git**
3. Suivre l'assistant pour cloner le repository

## ⚙️ Configuration du Serveur TomEE

### Étape 1 : Afficher la vue Servers

1. **Window → Show View → Servers**
   - Si "Servers" n'est pas visible : **Window → Show View → Other... → Server → Servers**

### Étape 2 : Ajouter TomEE

1. Dans l'onglet **Servers** (en bas), **clic droit → New → Server**
2. Dérouler **Apache**
3. Sélectionner **Apache TomEE v8.x** ou **Apache TomEE v9.x**
   - Si TomEE n'apparaît pas, cliquer sur **Download additional server adapters**
4. Cliquer **Next**
5. **Browse** → Sélectionner le dossier racine de TomEE
   - Exemple : `C:\tomee` ou `/opt/tomee`
6. Cliquer **Finish**

### Étape 3 : Configurer le Serveur

1. **Double-clic** sur le serveur TomEE dans la vue Servers
2. Vérifier les paramètres :
   - **Server Locations** : Use workspace metadata (recommandé pour le développement)
   - **Publishing** : Automatically publish when resources change
3. Sauvegarder (**Ctrl+S** ou **Cmd+S**)

## 📦 Configuration du Projet

### Étape 1 : Vérifier le Build Path

1. **Clic droit sur le projet → Properties**
2. **Java Build Path → Libraries**
3. Vérifier que **JRE System Library [JavaSE-11]** est présent
4. Si besoin, **Edit** pour changer la version du JDK

### Étape 2 : Configuration Maven

1. **Clic droit sur le projet → Maven → Update Project...**
2. Cocher **Force Update of Snapshots/Releases**
3. Cliquer **OK**

### Étape 3 : Vérifier la Structure

Vérifier que la structure est correcte :

```
ecommerce-tp
├── src/main/java
│   └── com.example
│       ├── model
│       ├── ejb
│       └── servlet
├── src/main/resources
│   └── META-INF
│       └── persistence.xml
├── src/main/webapp
│   ├── index.jsp
│   ├── panier.jsp
│   ├── liste.jsp
│   └── WEB-INF
└── pom.xml
```

## 🗄️ Configuration de la Base de Données

### Étape 1 : Exécuter le Script SQL

1. Ouvrir **MySQL Workbench** ou **DBeaver**
2. Se connecter à MySQL
3. Ouvrir le fichier `database_setup.sql`
4. Exécuter le script complet

Ou en ligne de commande :
```bash
mysql -u root -p < database_setup.sql
```

### Étape 2 : Configurer la DataSource dans TomEE

1. Aller dans le dossier TomEE : `TOMEE_HOME/conf/`
2. Ouvrir ou créer `resources.xml`
3. Copier le contenu de `tomee-resources.xml`

Ou éditer `tomee.xml` et ajouter la configuration à l'intérieur de `<tomee>`.

### Étape 3 : Copier le Driver MySQL

1. Télécharger `mysql-connector-java-8.0.33.jar`
2. Le copier dans `TOMEE_HOME/lib/`

## 🚀 Déploiement et Exécution

### Méthode 1 : Run on Server (Recommandée)

1. **Clic droit sur le projet → Run As → Run on Server**
2. Sélectionner le serveur TomEE
3. Cocher **Always use this server when running this project**
4. Cliquer **Finish**

Eclipse va :
- Compiler le projet
- Déployer automatiquement
- Démarrer TomEE
- Ouvrir le navigateur

### Méthode 2 : Déploiement Manuel

1. **Clic droit sur le projet → Run As → Maven build...**
2. Dans **Goals**, taper : `clean package`
3. Cliquer **Run**
4. Le WAR sera généré dans `target/ecommerce-tp.war`
5. Dans la vue **Servers** :
   - **Clic droit sur TomEE → Add and Remove...**
   - Sélectionner `ecommerce-tp`
   - Cliquer **Add >**
   - Cliquer **Finish**
6. **Clic droit sur TomEE → Start**

## 🌐 Accès à l'Application

Une fois déployé, accéder à :
```
http://localhost:8080/ecommerce-tp/commandes
```

## 🧪 Debug dans Eclipse

### Activer le Mode Debug

1. **Clic droit sur le serveur TomEE → Debug**
2. Placer des **breakpoints** dans le code (double-clic dans la marge)
3. Exécuter l'application
4. Eclipse s'arrêtera aux breakpoints

### Console et Logs

- **Console** : Affiche les logs de TomEE
- Pour voir les logs SQL JPA, ajouter dans `persistence.xml` :
```xml
<property name="eclipselink.logging.level" value="FINE"/>
```

## 🔧 Résolution de Problèmes

### Problème 1 : "Server TomEE ... is already in use"

**Solution** :
1. Clic droit sur le serveur → **Stop**
2. Attendre quelques secondes
3. Réessayer

### Problème 2 : "The project was not built..."

**Solution** :
1. **Project → Clean...**
2. Sélectionner le projet
3. Cliquer **Clean**

### Problème 3 : "Cannot find the class file for jakarta.servlet..."

**Solution** :
1. **Clic droit sur le projet → Maven → Update Project**
2. Cocher **Force Update**
3. **OK**

### Problème 4 : Hot Reload ne fonctionne pas

**Solution** :
1. Double-clic sur le serveur
2. **Publishing** → Cocher **Automatically publish when resources change**
3. **Modules** → **Edit** → **Auto reload** → **Enabled**

### Problème 5 : Port 8080 déjà utilisé

**Solution** :
1. Double-clic sur le serveur
2. **Ports** → Modifier **HTTP/1.1** vers 8081
3. Sauvegarder

## 📝 Configurations Utiles

### Formatter le Code Automatiquement

1. **Window → Preferences**
2. **Java → Code Style → Formatter**
3. Importer un profil ou créer le vôtre

### Auto-Save

1. **Window → Preferences**
2. **General → Workspace**
3. Cocher **Save automatically before build**

### Afficher les Numéros de Ligne

1. **Window → Preferences**
2. **General → Editors → Text Editors**
3. Cocher **Show line numbers**

## 🎯 Raccourcis Clavier Utiles

| Action | Windows/Linux | macOS |
|--------|---------------|-------|
| Exécuter | `Ctrl+F11` | `Cmd+F11` |
| Debug | `F11` | `F11` |
| Formater | `Ctrl+Shift+F` | `Cmd+Shift+F` |
| Organiser imports | `Ctrl+Shift+O` | `Cmd+Shift+O` |
| Quick Fix | `Ctrl+1` | `Cmd+1` |
| Renommer | `Alt+Shift+R` | `Opt+Shift+R` |

## ✅ Checklist de Vérification

- [ ] JDK 11/17 configuré dans Eclipse
- [ ] TomEE ajouté comme serveur
- [ ] MySQL démarré et base créée
- [ ] Driver MySQL dans `TOMEE_HOME/lib/`
- [ ] DataSource configurée dans TomEE
- [ ] Projet importé dans Eclipse
- [ ] Maven mis à jour
- [ ] Projet déployé sur TomEE
- [ ] Application accessible sur http://localhost:8080/ecommerce-tp/commandes

---

**Bon développement ! 🚀**
