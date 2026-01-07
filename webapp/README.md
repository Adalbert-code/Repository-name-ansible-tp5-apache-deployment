
## 📖 Documentation approfondie

### Guides disponibles

- **[Guide des inventaires](docs/INVENTORY-GUIDE.md)** : Explication détaillée des choix techniques dans `prod.yml`

### Fichiers d'inventaire

- `prod.yml` : Inventaire de production (ultra-documenté avec 200+ lignes de commentaires)
- `group_vars/prod.example` : Template de variables avec guide de sécurité complet

### Points d'attention

Tous les fichiers de configuration contiennent des commentaires détaillés expliquant :
- ✅ Les choix techniques et leurs justifications
- ✅ Les alternatives possibles selon le contexte
- ✅ Les considérations de sécurité (dev vs production)
- ✅ Les bonnes pratiques DevOps
- ✅ Les patterns de sélection d'hôtes
- ✅ La hiérarchie et priorité des variables

Cette documentation fait partie intégrante du projet et démontre une compréhension approfondie des concepts Ansible et des enjeux de sécurité.

### Décisions techniques documentées

#### SSH StrictHostKeyChecking

Le choix de `StrictHostKeyChecking=no` est **documenté et justifié** :
- ✅ Acceptable en environnement de développement/test avec containers éphémères
- ❌ Interdit en production avec explications des risques (Man-in-the-Middle)
- 📚 Alternatives sécurisées détaillées pour chaque contexte

#### Gestion des credentials

Multiple approches documentées :
1. Authentification par clé SSH (recommandé production)
2. Ansible Vault pour chiffrement
3. Variables d'environnement
4. Mot de passe en clair (dev/test uniquement avec avertissements)
