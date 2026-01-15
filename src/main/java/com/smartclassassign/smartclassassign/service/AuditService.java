package com.smartclassassign.smartclassassign.service;

import com.smartclassassign.smartclassassign.config.MongoUtil;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.time.Instant;

/**
 * Historique MongoDB (audit).
 * On log: affectations, planning, suppressions...
 */
public class AuditService {

    private static final Logger LOG = LoggerFactory.getLogger(AuditService.class);

    private MongoCollection<Document> col() {
        MongoDatabase db = MongoUtil.db();
        if (db == null) {
            return null;
        }
        return db.getCollection("events");
    }

    public void log(String type, SessionUser actor, Document payload) {
        MongoCollection<Document> collection = col();
        if (collection == null) {
            LOG.debug("MongoDB not available, skipping audit log for: {}", type);
            return;
        }
        Document doc = new Document()
                .append("type", type)
                .append("ts", Instant.now().toString())
                .append("actor", actor != null ? actor.getUsername() : "system")
                .append("role", actor != null ? String.valueOf(actor.getRole()) : "SYSTEM")
                .append("payload", payload);
        collection.insertOne(doc);
    }
}
