#!/bin/bash

# Script de déploiement automatique pour ecommerce-tp
# Usage: ./deploy.sh [chemin_vers_tomee]

echo "========================================="
echo "  Déploiement ecommerce-tp"
echo "========================================="

# Vérifier Maven
if ! command -v mvn &> /dev/null; then
    echo "❌ Maven n'est pas installé !"
    exit 1
fi

# Vérifier MySQL
if ! command -v mysql &> /dev/null; then
    echo "⚠️  MySQL n'est pas trouvé dans le PATH"
    echo "Assurez-vous que MySQL est installé et démarré"
fi

# Chemin TomEE
if [ -z "$1" ]; then
    echo "Usage: $0 /chemin/vers/tomee"
    exit 1
fi

TOMEE_HOME="$1"

if [ ! -d "$TOMEE_HOME" ]; then
    echo "❌ Le répertoire TomEE n'existe pas: $TOMEE_HOME"
    exit 1
fi

echo ""
echo "📦 Compilation du projet..."
mvn clean package

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la compilation !"
    exit 1
fi

echo ""
echo "✅ Compilation réussie !"

# Arrêter TomEE si en cours d'exécution
echo ""
echo "🛑 Arrêt de TomEE..."
if [ -f "$TOMEE_HOME/bin/shutdown.sh" ]; then
    $TOMEE_HOME/bin/shutdown.sh 2>/dev/null
    sleep 2
fi

# Copier le WAR
echo ""
echo "📋 Copie du WAR dans TomEE..."
cp target/ecommerce-tp.war "$TOMEE_HOME/webapps/"

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la copie du WAR !"
    exit 1
fi

echo "✅ WAR copié avec succès !"

# Vérifier la configuration de la DataSource
if [ ! -f "$TOMEE_HOME/conf/resources.xml" ] && ! grep -q "mysql/EcommerceDS" "$TOMEE_HOME/conf/tomee.xml" 2>/dev/null; then
    echo ""
    echo "⚠️  ATTENTION : DataSource MySQL non configurée !"
    echo "   Copiez tomee-resources.xml dans $TOMEE_HOME/conf/"
    echo "   Ou ajoutez la configuration dans tomee.xml"
fi

echo ""
echo "========================================="
echo "  ✅ Déploiement terminé !"
echo "========================================="
echo ""
echo "Pour démarrer TomEE :"
echo "  cd $TOMEE_HOME/bin"
echo "  ./catalina.sh run"
echo ""
echo "Application disponible sur :"
echo "  http://localhost:8080/ecommerce-tp/commandes"
echo ""
