# Guide Complet : Inventaires Ansible

## 📋 Table des matières

1. [Introduction](#introduction)
2. [Format INI vs YAML](#format-ini-vs-yaml)
3. [Structure d'inventaire](#structure-dinventaire)
4. [Variables et priorité](#variables-et-priorité)
5. [Sécurité](#sécurité)
6. [Bonnes pratiques](#bonnes-pratiques)

## 🎯 Introduction

Un inventaire Ansible définit les hôtes sur lesquels Ansible exécutera des tâches.

### Pourquoi ce guide ?

Ce guide documente les décisions techniques prises dans `prod.yml` et explique les alternatives possibles pour différents contextes.

## 📊 Format INI vs YAML

### Format INI (Simple)
```ini
[prod]
client-prod ansible_host=172.17.0.2 ansible_user=admin

[prod:vars]
env=production
```

**Avantages :**
- Plus simple et lisible
- Familier (style fichier de config classique)

**Inconvénients :**
- Limité pour structures complexes
- Pas de types de données avancés

### Format YAML (Structuré)
```yaml
all:
  children:
    prod:
      hosts:
        client-prod:
          ansible_host: 172.17.0.2
```

**Avantages :**
- Structures complexes (listes, dictionnaires)
- Types de données riches
- Meilleure organisation

**Inconvénients :**
- Plus verbeux
- Sensible à l'indentation

## 🏗️ Structure d'inventaire

### Hiérarchie
```
all (implicite)
├── vars (variables globales)
└── children (groupes)
    ├── prod
    │   ├── hosts
    │   └── vars
    └── dev
        ├── hosts
        └── vars
```

### Groupes spéciaux

- `all` : Tous les hôtes (implicite)
- `ungrouped` : Hôtes sans groupe

## 📌 Variables et priorité

### Ordre de priorité (croissant)

1. `all:vars` (moins prioritaire)
2. `group:vars`
3. `host:vars`
4. `extra_vars` (-e) (plus prioritaire)

### Exemple
```yaml
all:
  vars:
    log_level: INFO  # Défaut global

prod:
  vars:
    log_level: WARNING  # Surcharge pour prod

hosts:
  server1:
    log_level: DEBUG  # Surcharge pour server1
```

## 🔒 Sécurité

### ⚠️ Options à ne pas utiliser en production
```yaml
# ❌ DANGER en production
ansible_ssh_common_args: '-o StrictHostKeyChecking=no'
ansible_ssh_pass: "password_en_clair"
```

### ✅ Alternatives sécurisées

#### 1. Authentification par clé SSH (Recommandé)
```yaml
ansible_ssh_private_key_file: ~/.ssh/id_rsa_prod
# Pas de mot de passe !
```

#### 2. Ansible Vault
```bash
# Chiffrer un secret
ansible-vault encrypt_string 'mon_secret' --name 'ansible_ssh_pass'
```
```yaml
# Dans l'inventaire
ansible_ssh_pass: !vault |
          $ANSIBLE_VAULT;1.1;AES256
          ...
```

#### 3. Variables d'environnement
```yaml
ansible_ssh_pass: "{{ lookup('env', 'PROD_SSH_PASSWORD') }}"
```

## ✅ Bonnes pratiques

### 1. Séparation des environnements
```
inventories/
├── production/
│   ├── hosts.yml
│   └── group_vars/
├── staging/
│   ├── hosts.yml
│   └── group_vars/
└── development/
    ├── hosts.yml
    └── group_vars/
```

### 2. Protection des secrets
```gitignore
# .gitignore
group_vars/*/vault
group_vars/prod
host_vars/*/vault
```

### 3. Documentation

- Commenter les choix techniques
- Expliquer les exceptions
- Documenter les dépendances

### 4. Validation
```bash
# Vérifier l'inventaire
ansible-inventory -i prod.yml --list

# Lister les hôtes
ansible all -i prod.yml --list-hosts

# Tester la connexion
ansible all -i prod.yml -m ping
```

## 🎓 Cas d'usage

### Développement avec containers éphémères
```yaml
# ✅ OK : StrictHostKeyChecking=no
ansible_ssh_common_args: '-o StrictHostKeyChecking=no'
```

**Justification :** Les containers changent fréquemment d'identité

### Production avec serveurs permanents
```yaml
# ✅ Authentification par clé
ansible_ssh_private_key_file: ~/.ssh/id_rsa
# ❌ Pas de StrictHostKeyChecking=no
```

**Justification :** Sécurité maximale requise

## 📚 Ressources

- [Documentation Ansible - Inventory](https://docs.ansible.com/ansible/latest/user_guide/intro_inventory.html)
- [Ansible Vault Guide](https://docs.ansible.com/ansible/latest/user_guide/vault.html)
- [Best Practices](https://docs.ansible.com/ansible/latest/user_guide/playbooks_best_practices.html)

---

**Auteur :** Adalbert - DevOps Engineer  
**Date :** Janvier 2026  
**Projet :** TP-5 EAZYTraining DevOps BootCamp
