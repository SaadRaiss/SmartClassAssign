package com.smartclassassign.smartclassassign.dao;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.entity.User;
import jakarta.persistence.EntityManager;

public class UserDAO {

    public long countUsers() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM User u", Long.class).getSingleResult();
        } finally { em.close(); }
    }

    public User findByUsername(String username) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT u FROM User u WHERE u.username=:x", User.class)
                    .setParameter("x", username)
                    .getResultStream().findFirst().orElse(null);
        } finally { em.close(); }
    }

    public void create(User u) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(u);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally { em.close(); }
    }
}
