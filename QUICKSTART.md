# 🚀 Guide de Démarrage Rapide

## ⚡ Installation en 5 Minutes

### 1. Base de Données (2 min)
```bash
# Créer la base de données
mysql -u root -p < database_setup.sql

# Vérifier
mysql -u ecommerce -pecommerce123 ecommerce_db -e "SHOW TABLES;"
```

### 2. Configuration TomEE (1 min)
```bash
# Copier le driver MySQL
cp mysql-connector-java-8.0.33.jar TOMEE_HOME/lib/

# Configurer la DataSource
cp tomee-resources.xml TOMEE_HOME/conf/resources.xml
```

### 3. Compilation (1 min)
```bash
mvn clean package
```

### 4. Déploiement (1 min)
```bash
# Copier le WAR
cp target/ecommerce-tp.war TOMEE_HOME/webapps/

# Démarrer TomEE
cd TOMEE_HOME/bin
./catalina.sh run    # Linux/Mac
catalina.bat run     # Windows
```

### 5. Test (30 sec)
```
Ouvrir : http://localhost:8080/ecommerce-tp/commandes
```

---

## 📋 Commandes Essentielles

### Maven
```bash
# Compiler
mvn clean compile

# Créer le WAR
mvn clean package

# Nettoyer
mvn clean
```

### MySQL
```bash
# Se connecter
mysql -u ecommerce -pecommerce123 ecommerce_db

# Vérifier les produits
SELECT * FROM produits;

# Vérifier les commandes
SELECT c.id, c.date_commande, c.statut, c.total_ht 
FROM commandes c;
```

### TomEE
```bash
# Démarrer
cd TOMEE_HOME/bin
./catalina.sh run

# Arrêter
./shutdown.sh

# Logs en temps réel
tail -f TOMEE_HOME/logs/catalina.out
```

---

## 🎯 URLs Principales

| Page | URL |
|------|-----|
| Catalogue | http://localhost:8080/ecommerce-tp/commandes?action=catalogue |
| Panier | http://localhost:8080/ecommerce-tp/commandes?action=panier |
| Historique | http://localhost:8080/ecommerce-tp/commandes?action=liste |

---

## 🔍 Vérifications Rapides

### ✅ MySQL est OK ?
```bash
mysql -u ecommerce -pecommerce123 -e "SELECT COUNT(*) FROM ecommerce_db.produits;"
# Doit retourner : 5
```

### ✅ TomEE est démarré ?
```bash
curl http://localhost:8080
# Doit afficher la page d'accueil TomEE
```

### ✅ Application déployée ?
```bash
ls -la TOMEE_HOME/webapps/ecommerce-tp.war
# Le fichier doit exister
```

### ✅ DataSource configurée ?
```bash
grep "mysql/EcommerceDS" TOMEE_HOME/conf/resources.xml
# Doit afficher la configuration
```

---

## 🐛 Problèmes Courants - Solutions Rapides

### ❌ "Connection refused" à MySQL
```bash
# Vérifier que MySQL tourne
sudo service mysql status

# Démarrer MySQL
sudo service mysql start
```

### ❌ "Port 8080 already in use"
```bash
# Trouver le processus
lsof -i :8080        # Linux/Mac
netstat -ano | findstr :8080   # Windows

# Tuer le processus ou changer le port dans server.xml
```

### ❌ "Resource 'mysql/EcommerceDS' not found"
```bash
# Vérifier resources.xml
cat TOMEE_HOME/conf/resources.xml

# Redémarrer TomEE
cd TOMEE_HOME/bin
./shutdown.sh && ./catalina.sh run
```

### ❌ "ClassNotFoundException: com.mysql.cj.jdbc.Driver"
```bash
# Copier le driver MySQL
cp mysql-connector-java-8.0.33.jar TOMEE_HOME/lib/
```

---

## 📊 Tests de Fonctionnement

### Test 1 : Ajouter un Produit
1. Aller sur le catalogue
2. Cliquer "Ajouter au panier" sur un produit
3. Vérifier le message de succès

### Test 2 : Voir le Panier
1. Cliquer "Voir le panier"
2. Vérifier que le produit est présent
3. Vérifier le calcul du total

### Test 3 : Valider une Commande
1. Dans le panier, cliquer "Valider la commande"
2. Vérifier la redirection vers l'historique
3. Vérifier que la commande apparaît

### Test 4 : Vérifier le Stock
```sql
-- Avant validation
SELECT stock FROM produits WHERE id = 1;

-- Après validation (doit être diminué)
SELECT stock FROM produits WHERE id = 1;
```

---

## 🎓 Pour Aller Plus Loin

### Modifier le Code

**Ajouter un nouveau champ dans Produit :**
1. Modifier `Produit.java`
2. Ajouter le champ dans la base MySQL
3. Recompiler : `mvn clean package`
4. Redéployer

**Créer une nouvelle JSP :**
1. Créer le fichier dans `src/main/webapp/`
2. Ajouter une action dans le Servlet
3. Recompiler et redéployer

### Mode Debug

**Dans Eclipse :**
- Placer des breakpoints
- Démarrer en mode Debug
- Inspecter les variables

**Logs JPA :**
Ajouter dans `persistence.xml` :
```xml
<property name="eclipselink.logging.level.sql" value="FINE"/>
<property name="eclipselink.logging.parameters" value="true"/>
```

---

## 📚 Ressources

- **Documentation JPA** : https://jakarta.ee/specifications/persistence/
- **Documentation TomEE** : https://tomee.apache.org/
- **Documentation MySQL** : https://dev.mysql.com/doc/
- **Maven Central** : https://mvnrepository.com/

---

**Besoin d'aide ? Consultez le README.md complet ou ECLIPSE_GUIDE.md** 🆘
