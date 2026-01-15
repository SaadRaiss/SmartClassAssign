package com.smartclassassign.smartclassassign.dao;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.entity.ClassGroup;
import jakarta.persistence.EntityManager;

import java.util.List;

public class ClassGroupDAO {

    public List<ClassGroup> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT c FROM ClassGroup c ORDER BY c.id DESC", ClassGroup.class).getResultList();
        } finally { em.close(); }
    }

    public List<ClassGroup> findByFiliereSemestre(String filiere, int semestre) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT c FROM ClassGroup c WHERE c.filiere=:f AND c.semestre=:s ORDER BY c.id ASC", ClassGroup.class)
                    .setParameter("f", filiere)
                    .setParameter("s", semestre)
                    .getResultList();
        } finally { em.close(); }
    }

    public ClassGroup findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try { return em.find(ClassGroup.class, id); }
        finally { em.close(); }
    }

    public void create(ClassGroup c) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(c);
            em.getTransaction().commit();
        } catch(Exception e){
            if(em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally { em.close(); }
    }

    public void update(ClassGroup c) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(c);
            em.getTransaction().commit();
        } catch(Exception e){
            if(em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally { em.close(); }
    }

    public void delete(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            ClassGroup c = em.find(ClassGroup.class, id);
            if(c != null) em.remove(c);
            em.getTransaction().commit();
        } catch(Exception e){
            if(em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally { em.close(); }
    }
}
