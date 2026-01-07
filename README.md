#  TP-5 : Déploiement Apache - Environnement Complet

Environnement de développement complet avec Vagrant, Docker, Ansible pour le déploiement automatisé d'Apache.

##  Objectif

Fournir un environnement DevOps reproductible et documenté pour le déploiement d'un serveur Apache via Ansible dans des containers Docker.

##  Structure du projet
```
All-in-One-docker-ansible/
├── Vagrantfile                 # Configuration VM Ubuntu 22.04
├── install_docker.sh           # Script installation Docker
├── install_ansible.sh          # Script installation Ansible
├── .gitignore                  # Fichiers à ignorer
├── README.md                   # Ce fichier
└── webapp/                     # Projet Ansible
    ├── prod.yml                # Inventaire (148 lignes documentées)
    ├── deploy.yml              # Playbook de déploiement
    ├── group_vars/
    │   ├── prod               # Credentials (non versionné)
    │   └── prod.example       # Template avec guide sécurité
    ├── docs/
    │   └── INVENTORY-GUIDE.md # Documentation approfondie
    ├── .gitignore
    └── README.md               # Documentation webapp
```

##  Quick Start

### 1. Démarrer l'environnement
```bash
# Démarrer la VM Vagrant
vagrant up

# Se connecter à la VM
vagrant ssh
```

### 2. Déployer Apache
```bash
# Dans la VM
cd ~/webapp

# Tester la connexion
ansible all -i prod.yml -m ping

# Déployer Apache
ansible-playbook -i prod.yml deploy.yml
```

### 3. Tester le déploiement
```bash
# Dans la VM
curl http://localhost

# Depuis Windows
# Ouvrir le navigateur : http://192.168.99.21
```

##  Configuration de la VM

- **OS** : Ubuntu 22.04 LTS
- **RAM** : 2048 MB
- **CPU** : 2 cores
- **IP** : 192.168.99.21
- **Hostname** : devops-allinone05

### Logiciels installés automatiquement :
- Docker 28.2.2
- Ansible 2.17.14
- Python 3.10

##  Documentation complète

### Documentation principale
- **[Guide des inventaires Ansible](webapp/docs/INVENTORY-GUIDE.md)** : Explications techniques détaillées
- **[README webapp](webapp/README.md)** : Documentation du projet Ansible

### Points forts de la documentation

-  **prod.yml** : 148 lignes avec commentaires techniques exhaustifs
-  **StrictHostKeyChecking** : Justification dev vs production
-  **Sécurité** : Alternatives documentées (clés SSH, Vault, env vars)
-  **Bonnes pratiques** : Hiérarchie des variables, patterns de sélection
-  **Guides** : Documentation approfondie des concepts Ansible

##  Technologies utilisées

| Technologie  | Version | Usage            |
|--------------|---------|------------------|
| Vagrant 	   | 2.x     | Gestion VM       |
| Ubuntu       | 22.04   | OS de la VM      |
| Docker       | 28.2.2  | Conteneurisation |
| Ansible      | 2.17.14 | Automatisation   |
| Apache httpd | latest  | Serveur web      |
| Python       | 3.10    | Runtime Ansible  |

##  Commandes utiles

### Vagrant
```bash
vagrant up          # Démarrer la VM
vagrant ssh         # Se connecter
vagrant halt        # Arrêter la VM
vagrant destroy     # Détruire la VM
vagrant reload      # Redémarrer la VM
vagrant status      # Voir le statut
```

### Ansible (dans la VM)
```bash
cd ~/webapp

# Validation
ansible-lint deploy.yml
ansible-inventory -i prod.yml --list
ansible all -i prod.yml --list-hosts

# Test connexion
ansible all -i prod.yml -m ping

# Déploiement
ansible-playbook -i prod.yml deploy.yml
```

### Docker (dans la VM)
```bash
docker ps                              # Containers actifs
docker ps -a                          # Tous les containers
docker logs apache-webapp             # Logs Apache
docker exec -it ansible-client bash   # Se connecter au client
```

##  Compétences démontrées

### Infrastructure as Code
-  Vagrant pour VM reproductibles
-  Scripts d'installation automatisés
-  Configuration réseau et provisioning

### Ansible
-  Inventaires YAML structurés
-  Playbooks avec validation ansible-lint
-  Gestion de variables (group_vars)
-  Modules Docker (community.docker.*)
-  Gestion d'erreurs et vérifications

### Docker
-  Docker-in-Docker avec socket mounting
-  Networking entre containers
-  Port mapping et exposition de services

### Documentation
-  Documentation technique exhaustive
-  Commentaires pédagogiques dans le code
-  Guides d'utilisation et bonnes pratiques
-  Considérations de sécurité (dev vs prod)

##  Sécurité

### Credentials
Les credentials sensibles sont protégés :
-  \webapp/group_vars/prod\ exclu du versionnement
-  Template \prod.example\ fourni avec instructions
-  Documentation des alternatives sécurisées

### SSH
-  \StrictHostKeyChecking=no\ utilisé uniquement en dev/test
-  Documentation complète des risques
-  Alternatives pour production documentées

##  Notes

Ce projet fait partie du **BootCamp DevOps EAZYTraining**.

**TP-5** : Déploiement de containers avec Ansible

##  Auteur

**Adalbert** - DevOps Engineer in training

##  Date

Janvier 2026

##  Ressources

- [Documentation Ansible](https://docs.ansible.com/)
- [Documentation Vagrant](https://www.vagrantup.com/docs)
- [Documentation Docker](https://docs.docker.com/)
- [Apache httpd](https://httpd.apache.org/docs/)


