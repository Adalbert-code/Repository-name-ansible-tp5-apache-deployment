#!/bin/bash

# ============================================================================
# SCRIPT D'INSTALLATION DOCKER
# ============================================================================
# Description: Installe Docker CE sur Ubuntu
# Usage: ./install_docker.sh
# ============================================================================

set -e  # Arrêter en cas d'erreur

echo "=========================================="
echo "  INSTALLATION DOCKER"
echo "=========================================="

# Mise à jour des packages
echo " Mise à jour du système..."
sudo apt-get update -qq

# Installation des prérequis
echo " Installation des prérequis..."
sudo apt-get install -y \
    apt-transport-https \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

# Ajout de la clé GPG officielle Docker
echo " Ajout de la clé GPG Docker..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# Ajout du repository Docker
echo " Ajout du repository Docker..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Mise à jour et installation Docker
echo " Installation de Docker..."
sudo apt-get update -qq
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Ajout de l'utilisateur vagrant au groupe docker
echo " Ajout de l'utilisateur vagrant au groupe docker..."
sudo usermod -aG docker vagrant

# Démarrage et activation de Docker
echo " Démarrage de Docker..."
sudo systemctl enable docker
sudo systemctl start docker

# Vérification de l'installation
echo "✅ Vérification de l'installation Docker..."
docker --version
docker compose version

# Installation de Docker Compose (standalone, optionnel)
echo " Installation de Docker Compose standalone..."
COMPOSE_VERSION=$(curl -s https://api.github.com/repos/docker/compose/releases/latest | grep 'tag_name' | cut -d\" -f4)
sudo curl -L "https://github.com/docker/compose/releases/download/${COMPOSE_VERSION}/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Test Docker
echo " Test Docker..."
sudo docker run hello-world

echo ""
echo "=========================================="
echo "  ✅ DOCKER INSTALLÉ AVEC SUCCÈS"
echo "=========================================="
echo "Version Docker: $(docker --version)"
echo "Version Docker Compose: $(docker compose version)"
echo ""