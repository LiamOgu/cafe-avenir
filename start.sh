#!/bin/bash
echo "========================================"
echo "   LE CAFE DE L'AVENIR - Docker"
echo "========================================"
echo ""

# Vérifie Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker n'est pas installé"
    echo "📥 Téléchargez depuis: https://www.docker.com/products/docker-desktop/"
    exit 1
fi

echo "🐳 Construction de l'image..."
docker-compose build

echo "🚀 Démarrage des services..."
docker-compose up

echo ""
echo "✅ Si tout va bien :"
echo "   🌐 Site : http://localhost:3000"
echo "   🗄️  BDD  : localhost:3306"
echo "   📊 Admin : http://localhost:3000/admin"
echo ""
echo "🛑 Ctrl+C pour arrêter"