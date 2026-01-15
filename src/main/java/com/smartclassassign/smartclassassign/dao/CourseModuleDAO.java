package com.smartclassassign.smartclassassign.dao;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.entity.CourseModule;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.util.List;

/**
 * DAO Modules.
 */
public class CourseModuleDAO {

    public List<CourseModule> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT m FROM CourseModule m LEFT JOIN FETCH m.teacher ORDER BY m.id DESC",
                    CourseModule.class
            ).getResultList();
        } finally {
            em.close();
        }
    }

    public CourseModule findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.find(CourseModule.class, id);
        } finally {
            em.close();
        }
    }

    public CourseModule findByCode(String code) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<CourseModule> q = em.createQuery("SELECT m FROM CourseModule m WHERE m.code = :c", CourseModule.class);
            q.setParameter("c", code);
            return q.getResultStream().findFirst().orElse(null);
        } finally {
            em.close();
        }
    }

    public void create(CourseModule m) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(m);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void update(CourseModule m) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(m);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void delete(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            CourseModule m = em.find(CourseModule.class, id);
            if (m != null) em.remove(m);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public long countAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(m) FROM CourseModule m", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
}
