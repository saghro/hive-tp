#!/bin/bash

echo "=========================================="
echo "  Setup TP Hive - Script d'installation"
echo "=========================================="
echo ""

# Vérifier Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker n'est pas installé"
    exit 1
fi

echo "✅ Docker trouvé"

# Lancer les conteneurs
echo "🚀 Démarrage des conteneurs Hive..."
docker-compose up -d

echo "⏳ Attente du démarrage (60 secondes)..."
sleep 60

# Vérifier
echo "🔍 Vérification des conteneurs..."
docker ps

echo ""
echo "=========================================="
echo "  ✅ Hive est prêt !"
echo "=========================================="
echo ""
echo "📝 Pour utiliser Hive :"
echo "   docker exec -it hive-server bash"
echo "   hive"
echo ""
echo "🌐 Interfaces Web :"
echo "   HDFS : http://localhost:9870"
echo "   Presto : http://localhost:8080"
echo ""
