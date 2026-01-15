# 🎓 SmartClassAssign

> Application de gestion intelligente des affectations de classes et planification des cours

[![Java](https://img.shields.io/badge/Java-11-orange.svg)](https://www.oracle.com/java/)
[![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-10-blue.svg)](https://jakarta.ee/)
[![Docker](https://img.shields.io/badge/Docker-Ready-blue.svg)](https://www.docker.com/)
[![MySQL](https://img.shields.io/badge/MySQL-8-blue.svg)](https://www.mysql.com/)

---

## 📋 Description

**SmartClassAssign** est une application web Java EE complète pour la gestion d'un établissement d'enseignement supérieur.

### Fonctionnalités

- ✅ Gérer les enseignants, étudiants, modules et salles
- ✅ Affecter automatiquement les étudiants aux classes selon leur filière/semestre
- ✅ Planifier les séances de cours avec détection automatique des conflits
- ✅ Gérer les droits d'accès avec 4 rôles différents

---

## 🚀 Déploiement avec Docker (Recommandé)

### Prérequis

- [Docker Desktop](https://www.docker.com/products/docker-desktop) installé et en cours d'exécution

### Démarrage rapide

1. **Double-cliquez sur `deploy.bat`** et choisissez l'option 1 ou 2

Ou en ligne de commande :

```bash
docker-compose up -d --build
```

### URLs d'accès

| Service | URL |
|---------|-----|
| **Application** | http://localhost:8080/smartclassassign |
| **phpMyAdmin** | http://localhost:8081 |
| **MySQL** | localhost:3306 |

### Identifiants par défaut

| Utilisateur | Mot de passe | Rôle |
|-------------|--------------|------|
| admin | admin123 | Administrateur |
| chef | chef123 | Chef de département |
| prof1 | prof123 | Professeur |
| etudiant1 | etud123 | Étudiant |

---

## 📊 Données initiales

Le fichier `init.sql` contient :

- **8 Professeurs**
- **5 Filières** : "AI", "BigData", "Web", "Robotique", "Cyber"
- **124 Étudiants** répartis par filière
- **20 Salles** (2 bâtiments)
- **13 Groupes de classe**
- **10 Modules de cours**

---

## 🏗️ Architecture

### Stack Technique

- **Backend** : Servlets/JSP (Jakarta EE 10)
- **ORM** : JPA/Hibernate 6.4.4
- **Base de données** : MySQL 8
- **Serveur** : Apache Tomcat 10.1.x
- **Build** : Maven
- **Conteneurisation** : Docker

### Structure du projet

```
📁 smartclassassign/
├── 📄 Dockerfile              # Build de l'application
├── 📄 docker-compose.yml      # Orchestration des services
├── 📄 deploy.bat              # Script de déploiement Windows
├── 📄 init.sql                # Données initiales
├── 📄 pom.xml                 # Configuration Maven
└── 📁 src/
    └── 📁 main/
        ├── 📁 java/           # Code source Java
        ├── 📁 resources/      # Configuration (persistence.xml)
        └── 📁 webapp/         # JSP, CSS, web.xml
```

---

## 🛠️ Développement local

### Sans Docker

1. Installer MySQL 8 et créer la base de données :
   ```sql
   CREATE DATABASE smartclassassign;
   ```

2. Importer les données :
   ```bash
   mysql -u root -p smartclassassign < init.sql
   ```

3. Modifier `persistence.xml` pour pointer vers `localhost:3306`

4. Compiler et déployer :
   ```bash
   mvn clean package
   # Copier target/smartclassassign.war dans Tomcat/webapps
   ```

---

## 📝 Commandes Docker utiles

```bash
# Démarrer les services
docker-compose up -d

# Voir les logs
docker-compose logs -f

# Arrêter les services
docker-compose down

# Reconstruire l'image
docker-compose up -d --build

# Supprimer tout (y compris les données)
docker-compose down -v --rmi all
```

---

## 📄 Licence

MIT License - Projet éducatif
