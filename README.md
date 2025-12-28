# TP JPA - Gestion de Commandes E-Commerce

## 📋 Description du Projet

Application web e-commerce complète utilisant :
- **JPA** pour la persistance avec MySQL
- **EJB** pour la couche métier
- **Servlets** pour le contrôleur
- **JSP** pour les vues
- **TomEE** comme serveur d'application

## 🎯 Fonctionnalités

✅ Gestion du catalogue produits  
✅ Création de commandes avec plusieurs lignes  
✅ Calcul automatique du total  
✅ Mise à jour du stock après validation  
✅ Historique des commandes par client  

## 📁 Structure du Projet

```
ecommerce-tp/
├── src/
│   ├── main/
│   │   ├── java/com/example/
│   │   │   ├── model/          # Entités JPA
│   │   │   │   ├── Produit.java
│   │   │   │   ├── Client.java
│   │   │   │   ├── Commande.java
│   │   │   │   ├── LigneCommande.java
│   │   │   │   └── Statut.java
│   │   │   ├── ejb/            # EJB Services
│   │   │   │   └── CommandeService.java
│   │   │   └── servlet/        # Contrôleurs
│   │   │       └── CommandeServlet.java
│   │   ├── resources/
│   │   │   └── META-INF/
│   │   │       └── persistence.xml
│   │   └── webapp/
│   │       ├── index.jsp       # Catalogue
│   │       ├── panier.jsp      # Panier
│   │       └── liste.jsp       # Historique
├── pom.xml
├── database_setup.sql
└── tomee-resources.xml
```

## 🔧 Prérequis

### 1. JDK
- JDK 11 ou 17 installé
- Variable d'environnement JAVA_HOME configurée

```bash
java -version
```

### 2. Maven
- Maven 3.8+ installé

```bash
mvn -v
```

### 3. TomEE
- TomEE 8.0.16 (Plume ou Plus) téléchargé depuis https://tomee.apache.org/download-ng.html
- Décompressé dans un dossier (ex: C:\tomee ou /opt/tomee)

### 4. MySQL
- MySQL 8.0+ installé et en cours d'exécution

```bash
mysql --version
```

## 📦 Installation

### Étape 1 : Configuration de la Base de Données

1. **Démarrer MySQL** et se connecter en tant que root :
```bash
mysql -u root -p
```

2. **Exécuter le script SQL** :
```bash
mysql -u root -p < database_setup.sql
```

Ou copier-coller le contenu dans MySQL Workbench.

3. **Vérifier la création** :
```sql
USE ecommerce_db;
SHOW TABLES;
SELECT * FROM produits;
```

### Étape 2 : Configuration de TomEE

1. **Copier le driver MySQL** dans TomEE :
```bash
# Télécharger mysql-connector-java-8.0.33.jar
# Copier dans : TOMEE_HOME/lib/
```

2. **Configurer la DataSource** :
   - Ouvrir `TOMEE_HOME/conf/tomee.xml`
   - Ou créer `TOMEE_HOME/conf/resources.xml`
   - Copier le contenu de `tomee-resources.xml`

3. **Vérifier la configuration** :
```xml
<Resource id="mysql/EcommerceDS" type="DataSource">
    JdbcDriver com.mysql.cj.jdbc.Driver
    JdbcUrl jdbc:mysql://localhost:3306/ecommerce_db?useSSL=false&serverTimezone=UTC
    UserName ecommerce
    Password ecommerce123
    JtaManaged true
</Resource>
```

### Étape 3 : Compilation du Projet

1. **Se placer dans le dossier du projet** :
```bash
cd ecommerce-tp
```

2. **Compiler avec Maven** :
```bash
mvn clean package
```

Cela génère le fichier WAR dans `target/ecommerce-tp.war`

### Étape 4 : Déploiement

#### Option A : Déploiement manuel
```bash
# Copier le WAR dans TomEE
cp target/ecommerce-tp.war TOMEE_HOME/webapps/
```

#### Option B : Depuis Eclipse
1. Window → Show View → Servers
2. Clic droit → New → Server → Apache TomEE
3. Browse → Sélectionner le dossier TomEE
4. Clic droit sur le projet → Run As → Run on Server

### Étape 5 : Démarrage de TomEE

```bash
# Windows
cd TOMEE_HOME\bin
catalina.bat run

# Linux/Mac
cd TOMEE_HOME/bin
./catalina.sh run
```

### Étape 6 : Accès à l'Application

Ouvrir un navigateur et accéder à :
```
http://localhost:8080/ecommerce-tp/commandes
```

## 🧪 Tests à Effectuer

### Test 1 : Catalogue
✅ Vérifier que 5 produits s'affichent  
✅ Vérifier que le stock est affiché correctement  

### Test 2 : Ajouter au Panier
✅ Ajouter plusieurs produits au panier  
✅ Vérifier le calcul du total  
✅ Vérifier que les quantités sont correctes  

### Test 3 : Validation
✅ Valider la commande  
✅ Vérifier que le stock diminue  
✅ Vérifier que la commande apparaît dans l'historique  

### Test 4 : Persistance
✅ Redémarrer TomEE  
✅ Vérifier que les données persistent dans MySQL  

## 🔍 Vérifications MySQL

```sql
-- Vérifier les produits
SELECT * FROM produits;

-- Vérifier les stocks après commande
SELECT reference, designation, stock FROM produits;

-- Vérifier les commandes
SELECT c.id, c.date_commande, c.statut, c.total_ht,
       cl.nom, cl.prenom
FROM commandes c
JOIN clients cl ON c.client_id = cl.id
ORDER BY c.date_commande DESC;

-- Vérifier les détails d'une commande
SELECT lc.id, p.designation, lc.quantite, 
       lc.prix_unitaire_ht, 
       (lc.quantite * lc.prix_unitaire_ht) AS sous_total
FROM lignes_commande lc
JOIN produits p ON lc.produit_id = p.id
WHERE lc.commande_id = 1;
```

## 🐛 Dépannage

### Problème 1 : DataSource introuvable
**Erreur** : `Resource 'mysql/EcommerceDS' not found`

**Solution** :
1. Vérifier que `resources.xml` ou `tomee.xml` est bien configuré
2. Vérifier que le driver MySQL est dans `TOMEE_HOME/lib/`
3. Redémarrer TomEE complètement

### Problème 2 : Connection refused à MySQL
**Erreur** : `Communications link failure`

**Solution** :
1. Vérifier que MySQL est démarré : `sudo service mysql status`
2. Vérifier le port : `netstat -an | grep 3306`
3. Vérifier les credentials dans `tomee-resources.xml`

### Problème 3 : Tables non créées
**Erreur** : `Table 'ecommerce_db.produits' doesn't exist`

**Solution** :
1. Vérifier `persistence.xml` : `drop-and-create` est configuré
2. Ou exécuter manuellement `database_setup.sql`

### Problème 4 : Port 8080 déjà utilisé
**Solution** :
```bash
# Changer le port dans TOMEE_HOME/conf/server.xml
# Chercher <Connector port="8080" et modifier vers 8081
```

## 📚 Architecture Technique

### Modèle de Données (JPA)
- **Produit** : Référence, désignation, prix HT, stock
- **Client** : Nom, prénom, email
- **Commande** : Date, statut, client, total HT
- **LigneCommande** : Produit, quantité, prix unitaire
- **Relations** :
  - Commande ↔ Client : ManyToOne
  - Commande ↔ LigneCommande : OneToMany (cascade)
  - LigneCommande ↔ Produit : ManyToOne

### Couche Métier (EJB)
- `CommandeService` : Stateless EJB
- Gestion des transactions JTA
- Opérations CRUD sur les entités

### Contrôleur (Servlet)
- `CommandeServlet` : Gestion des requêtes HTTP
- Actions : catalogue, panier, liste, ajouter, valider
- Gestion de la session pour le panier

### Vues (JSP)
- `index.jsp` : Catalogue produits
- `panier.jsp` : Panier en cours
- `liste.jsp` : Historique des commandes

## 📝 Notes Importantes

⚠️ En production, changer `drop-and-create` vers `validate` dans `persistence.xml`  
⚠️ Utiliser des mots de passe sécurisés pour MySQL  
⚠️ Configurer SSL pour les connexions MySQL en production  
⚠️ Implémenter l'authentification des utilisateurs  

## 🎓 Objectifs Pédagogiques Atteints

✅ Configuration d'une application Jakarta EE complète  
✅ Mapping objet-relationnel avec JPA  
✅ Gestion des transactions avec EJB  
✅ Architecture MVC avec Servlets et JSP  
✅ Intégration avec une base de données MySQL  
✅ Déploiement sur un serveur d'application TomEE  

## 📧 Support

Pour toute question, contactez votre enseignant ou consultez :
- Documentation TomEE : https://tomee.apache.org/
- Documentation JPA : https://jakarta.ee/specifications/persistence/
- Documentation MySQL : https://dev.mysql.com/doc/

---

**Bon travail ! 🚀**
