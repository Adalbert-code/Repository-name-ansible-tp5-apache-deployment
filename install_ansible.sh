#!/bin/bash

# ============================================================================
# SCRIPT D'INSTALLATION ANSIBLE - VERSION ROBUSTE
# ============================================================================

set -e

echo "=========================================="
echo "  INSTALLATION ANSIBLE"
echo "=========================================="

# ============================================================================
# ATTENTE DE LA DISPONIBILITÉ DE DPKG
# ============================================================================
echo " Vérification de la disponibilité de dpkg..."

# Fonction pour vérifier si dpkg est verrouillé
wait_for_dpkg() {
    local max_attempts=30
    local attempt=0
    
    while [ $attempt -lt $max_attempts ]; do
        if ! sudo lsof /var/lib/dpkg/lock-frontend >/dev/null 2>&1 && \
           ! sudo lsof /var/lib/dpkg/lock >/dev/null 2>&1 && \
           ! sudo lsof /var/lib/apt/lists/lock >/dev/null 2>&1; then
            echo "✅ dpkg disponible"
            return 0
        fi
        
        echo " dpkg verrouillé, attente 10s... (tentative $((attempt+1))/$max_attempts)"
        sleep 10
        attempt=$((attempt+1))
    done
    
    echo "⚠ Timeout atteint, tentative de nettoyage..."
    sudo killall -9 apt-get apt dpkg unattended-upgrade 2>/dev/null || true
    sudo rm -f /var/lib/dpkg/lock-frontend /var/lib/dpkg/lock /var/lib/apt/lists/lock 2>/dev/null || true
    sudo dpkg --configure -a
    sleep 5
    
    return 0
}

# Attendre que dpkg soit disponible
wait_for_dpkg

# ============================================================================
# INSTALLATION
# ============================================================================

# Mise à jour du système
echo " Mise à jour du système..."
sudo apt-get update -qq

# Installation des prérequis
echo " Installation des prérequis..."
sudo apt-get install -y \
    software-properties-common \
    python3 \
    python3-pip \
    sshpass \
    git \
    vim \
    curl

# Installation d'Ansible
echo " Installation d'Ansible..."
sudo apt-add-repository --yes --update ppa:ansible/ansible
sudo apt-get install -y ansible

# Création de la structure Ansible
echo " Création de la structure Ansible..."
mkdir -p /home/vagrant/ansible/{playbooks,roles,inventory,group_vars,host_vars}

# Configuration Ansible
echo "  Configuration d'Ansible..."
sudo tee /etc/ansible/ansible.cfg > /dev/null <<EOF
[defaults]
inventory = /home/vagrant/ansible/inventory/hosts
host_key_checking = False
remote_user = vagrant
deprecation_warnings = False
interpreter_python = auto_silent

[privilege_escalation]
become = True
become_method = sudo
become_user = root
become_ask_pass = False
EOF

# Création d'un inventaire local
echo " Création de l'inventaire local..."
tee /home/vagrant/ansible/inventory/hosts > /dev/null <<EOF
# ============================================
# INVENTAIRE ANSIBLE LOCAL
# ============================================

[local]
localhost ansible_connection=local

[docker_containers]
# Ajoutez vos containers Docker ici

[all:vars]
ansible_python_interpreter=/usr/bin/python3
EOF

# Installation de modules Python pour Ansible + Docker
echo " Installation des modules Python..."
sudo pip3 install docker docker-compose

# Création d'un playbook d'exemple
echo " Création d'un playbook d'exemple..."
tee /home/vagrant/ansible/playbooks/test-docker.yml > /dev/null <<'EOF'
---
- name: Test Ansible + Docker
  hosts: localhost
  connection: local
  become: yes
  
  tasks:
    - name: Vérifier Docker
      command: docker --version
      register: docker_version
    
    - name: Afficher la version Docker
      debug:
        msg: "{{ docker_version.stdout }}"
    
    - name: Déployer Nginx
      docker_container:
        name: nginx-test
        image: nginx:latest
        state: started
        ports:
          - "8080:80"
        restart_policy: unless-stopped
EOF

# Permissions
sudo chown -R vagrant:vagrant /home/vagrant/ansible

# Vérification
echo ""
echo "=========================================="
echo "  ✅ ANSIBLE INSTALLÉ AVEC SUCCÈS"
echo "=========================================="
ansible --version | head -n1
echo ""

# Test de connectivité locale
echo " Test Ansible localhost..."
ansible localhost -m ping

echo ""
echo "=========================================="
echo "  RESSOURCES DISPONIBLES"
echo "=========================================="
echo "Répertoire Ansible: /home/vagrant/ansible"
echo "Playbooks: ~/ansible/playbooks/"
echo "Inventaire: ~/ansible/inventory/hosts"
echo ""
echo "Test playbook:"
echo "  ansible-playbook ~/ansible/playbooks/test-docker.yml"
echo "=========================================="