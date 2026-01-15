package com.smartclassassign.smartclassassign.config;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Connexion MongoDB (historique / audit).
 * Fonctionne avec localhost:27017 ou Docker sca_mongo:27017.
 */
public class MongoUtil {

    private static final Logger LOG = LoggerFactory.getLogger(MongoUtil.class);
    private static MongoClient CLIENT = null;
    private static boolean initialized = false;
    private static boolean available = false;

    private static synchronized void init() {
        if (initialized) return;
        initialized = true;
        try {
            // Try localhost first (development), then Docker hostname
            String mongoUri = System.getenv("MONGO_URI");
            if (mongoUri == null || mongoUri.isEmpty()) {
                mongoUri = "mongodb://localhost:27017";
            }
            CLIENT = MongoClients.create(mongoUri);
            // Test connection
            CLIENT.listDatabaseNames().first();
            available = true;
            LOG.info("MongoDB connected successfully to: {}", mongoUri);
        } catch (Exception e) {
            LOG.warn("MongoDB not available (audit logs disabled): {}", e.getMessage());
            available = false;
        }
    }

    public static MongoDatabase db() {
        init();
        if (!available || CLIENT == null) {
            return null;
        }
        return CLIENT.getDatabase("sca_audit");
    }

    public static boolean isAvailable() {
        init();
        return available;
    }
}
