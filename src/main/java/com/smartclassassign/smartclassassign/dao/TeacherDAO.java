package com.smartclassassign.smartclassassign.dao;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.entity.Teacher;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.util.List;

/**
 * DAO Enseignant.
 */
public class TeacherDAO {

    public List<Teacher> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT t FROM Teacher t ORDER BY t.id DESC", Teacher.class).getResultList();
        } finally {
            em.close();
        }
    }

    public Teacher findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.find(Teacher.class, id);
        } finally {
            em.close();
        }
    }

    public Teacher findByMatricule(String matricule) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Teacher> q = em.createQuery("SELECT t FROM Teacher t WHERE t.matricule = :m", Teacher.class);
            q.setParameter("m", matricule);
            return q.getResultStream().findFirst().orElse(null);
        } finally {
            em.close();
        }
    }

    public Teacher findByEmail(String email) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Teacher> q = em.createQuery("SELECT t FROM Teacher t WHERE t.email = :e", Teacher.class);
            q.setParameter("e", email);
            return q.getResultStream().findFirst().orElse(null);
        } finally {
            em.close();
        }
    }

    public void create(Teacher t) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(t);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void update(Teacher t) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(t);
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
            Teacher t = em.find(Teacher.class, id);
            if (t != null) em.remove(t);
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
            return em.createQuery("SELECT COUNT(t) FROM Teacher t", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
}
