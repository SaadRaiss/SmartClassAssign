package com.smartclassassign.smartclassassign.config;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

/**
 * Factory JPA simple (RESOURCE_LOCAL) pour Tomcat.
 */
public class JpaUtil {
    private static final EntityManagerFactory EMF =
            Persistence.createEntityManagerFactory("scaPU");

    public static EntityManager getEntityManager() {
        return EMF.createEntityManager();
    }
}
