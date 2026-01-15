package com.smartclassassign.smartclassassign.dao;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.entity.CourseSession;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.time.DayOfWeek;
import java.time.LocalTime;
import java.util.List;

public class CourseSessionDAO {

    public List<CourseSession> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql =
                    "SELECT cs FROM CourseSession cs " +
                            "JOIN FETCH cs.module m " +
                            "LEFT JOIN FETCH m.teacher " +
                            "JOIN FETCH cs.room " +
                            "ORDER BY cs.day ASC, cs.startTime ASC";

            TypedQuery<CourseSession> q = em.createQuery(jpql, CourseSession.class);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Trouver les séances pour une filière et un semestre spécifique (pour étudiant)
     */
    public List<CourseSession> findByFiliereAndSemestre(String filiere, Integer semestre) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql =
                    "SELECT cs FROM CourseSession cs " +
                            "JOIN FETCH cs.module m " +
                            "LEFT JOIN FETCH m.teacher " +
                            "JOIN FETCH cs.room " +
                            "WHERE m.filiere = :filiere AND m.semestre = :semestre " +
                            "ORDER BY cs.day ASC, cs.startTime ASC";

            TypedQuery<CourseSession> q = em.createQuery(jpql, CourseSession.class);
            q.setParameter("filiere", filiere);
            q.setParameter("semestre", semestre);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Trouver les séances pour une filière (tous semestres)
     */
    public List<CourseSession> findByFiliere(String filiere) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql =
                    "SELECT cs FROM CourseSession cs " +
                            "JOIN FETCH cs.module m " +
                            "LEFT JOIN FETCH m.teacher " +
                            "JOIN FETCH cs.room " +
                            "WHERE m.filiere = :filiere " +
                            "ORDER BY cs.day ASC, cs.startTime ASC";

            TypedQuery<CourseSession> q = em.createQuery(jpql, CourseSession.class);
            q.setParameter("filiere", filiere);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Trouver les séances d'un professeur (par département ou par enseignant assigné)
     */
    public List<CourseSession> findByTeacherId(Long teacherId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql =
                    "SELECT cs FROM CourseSession cs " +
                            "JOIN FETCH cs.module m " +
                            "LEFT JOIN FETCH m.teacher t " +
                            "JOIN FETCH cs.room " +
                            "WHERE t.id = :teacherId " +
                            "ORDER BY cs.day ASC, cs.startTime ASC";

            TypedQuery<CourseSession> q = em.createQuery(jpql, CourseSession.class);
            q.setParameter("teacherId", teacherId);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public boolean hasRoomConflict(Long roomId, DayOfWeek day, LocalTime start, LocalTime end, Long ignoreId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql =
                    "SELECT COUNT(cs) FROM CourseSession cs " +
                            "WHERE cs.room.id = :rid AND cs.day = :d " +
                            "AND (:start < cs.endTime AND :end > cs.startTime)";

            if (ignoreId != null) {
                jpql += " AND cs.id <> :ignore";
            }

            TypedQuery<Long> q = em.createQuery(jpql, Long.class)
                    .setParameter("rid", roomId)
                    .setParameter("d", day)
                    .setParameter("start", start)
                    .setParameter("end", end);

            if (ignoreId != null) {
                q.setParameter("ignore", ignoreId);
            }

            return q.getSingleResult() > 0;
        } finally {
            em.close();
        }
    }

    public void create(CourseSession cs) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(cs);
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
            CourseSession cs = em.find(CourseSession.class, id);
            if (cs != null) em.remove(cs);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
