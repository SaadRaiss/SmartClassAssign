package com.smartclassassign.smartclassassign.dao;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.entity.Student;
import jakarta.persistence.EntityManager;

import java.util.List;

public class StudentDAO {

    public List<Student> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT s FROM Student s ORDER BY s.id DESC", Student.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Student findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.find(Student.class, id);
        } finally {
            em.close();
        }
    }

    //  Utilisé par StudentService : recherche par email
    public Student findByEmail(String email) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            List<Student> res = em.createQuery(
                            "SELECT s FROM Student s WHERE LOWER(s.email) = LOWER(:e)",
                            Student.class
                    )
                    .setParameter("e", email)
                    .setMaxResults(1)
                    .getResultList();

            return res.isEmpty() ? null : res.get(0);
        } finally {
            em.close();
        }
    }

    //  Utilisé par StudentService : recherche par CNE
    // Dans ton projet : CNE = matricule (pas besoin d'ajouter une colonne)
    public Student findByCne(String cne) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            List<Student> res = em.createQuery(
                            "SELECT s FROM Student s WHERE s.matricule = :c",
                            Student.class
                    )
                    .setParameter("c", cne)
                    .setMaxResults(1)
                    .getResultList();

            return res.isEmpty() ? null : res.get(0);
        } finally {
            em.close();
        }
    }

    // Alias pour findByCne
    public Student findByMatricule(String matricule) {
        return findByCne(matricule);
    }

    public long countAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(s) FROM Student s", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public void create(Student s) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(s);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void update(Student s) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(s);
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
            Student s = em.find(Student.class, id);
            if (s != null) em.remove(s);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
