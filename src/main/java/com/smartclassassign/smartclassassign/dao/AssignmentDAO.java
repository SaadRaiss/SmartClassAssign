package com.smartclassassign.smartclassassign.dao;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.entity.ClassGroup;
import com.smartclassassign.smartclassassign.entity.Student;
import com.smartclassassign.smartclassassign.entity.StudentAssignment;
import jakarta.persistence.EntityManager;

import java.time.LocalDateTime;
import java.util.List;

public class AssignmentDAO {

    /**
     * Liste des affectations avec JOIN FETCH (anti N+1).
     */
    public List<StudentAssignment> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql =
                    "SELECT a FROM StudentAssignment a " +
                            "JOIN FETCH a.student s " +
                            "JOIN FETCH a.classGroup c " +
                            "ORDER BY a.assignedAt DESC";

            return em.createQuery(jpql, StudentAssignment.class).getResultList();
        } finally {
            em.close();
        }
    }

    public long countByClassGroup(Long classGroupId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql = "SELECT COUNT(a) FROM StudentAssignment a WHERE a.classGroup.id = :id";
            return em.createQuery(jpql, Long.class)
                    .setParameter("id", classGroupId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    /**
     * Étudiants non affectés (filiere + semestre).
     * Note: on garde NOT IN ici (simple et ok). Si dataset énorme, on peut passer à NOT EXISTS.
     */
    public List<Student> findUnassignedByFiliereSem(String filiere, int semestre) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql =
                    "SELECT s FROM Student s " +
                            "WHERE s.filiere = :f AND s.semestre = :sem " +
                            "AND s.id NOT IN (SELECT a.student.id FROM StudentAssignment a) " +
                            "ORDER BY s.matricule ASC";

            return em.createQuery(jpql, Student.class)
                    .setParameter("f", filiere)
                    .setParameter("sem", semestre)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Affectation (avec sécurité "upsert") :
     * - si l'étudiant a déjà une affectation => on UPDATE la classe (au lieu de crash sur la contrainte unique)
     * - sinon => INSERT
     */
    public void assign(Student student, ClassGroup group) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            // Attacher entities
            Student s = em.find(Student.class, student.getId());
            ClassGroup g = em.find(ClassGroup.class, group.getId());

            // Chercher une affectation existante pour cet étudiant (contrainte unique student_id)
            List<StudentAssignment> existing = em.createQuery(
                            "SELECT a FROM StudentAssignment a WHERE a.student.id = :sid",
                            StudentAssignment.class
                    )
                    .setParameter("sid", s.getId())
                    .setMaxResults(1)
                    .getResultList();

            if (!existing.isEmpty()) {
                // UPDATE (réaffectation)
                StudentAssignment a = existing.get(0);
                a.setClassGroup(g);
                a.setAssignedAt(LocalDateTime.now()); // nécessite le setter conseillé
                em.merge(a);
            } else {
                // INSERT
                em.persist(new StudentAssignment(s, g));
            }

            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void deleteAssignment(Long assignmentId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            StudentAssignment a = em.find(StudentAssignment.class, assignmentId);
            if (a != null) em.remove(a);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
