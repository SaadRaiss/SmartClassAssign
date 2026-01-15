# ============================================
# SmartClassAssign - Dockerfile
# Multi-stage build pour optimisation
# ============================================

# Stage 1: Build avec Maven
FROM maven:3.9-eclipse-temurin-11 AS builder

WORKDIR /app

# Copier tous les fichiers du projet
COPY pom.xml ./
COPY src ./src

# Construire le WAR
RUN mvn clean package -DskipTests -B

# Stage 2: Runtime avec Tomcat
FROM tomcat:10.1-jdk11

# Supprimer les applications par défaut de Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copier le WAR depuis le stage de build
COPY --from=builder /app/target/smartclassassign.war /usr/local/tomcat/webapps/smartclassassign.war

# Exposer le port 8080
EXPOSE 8080

# Démarrer Tomcat
CMD ["catalina.sh", "run"]

