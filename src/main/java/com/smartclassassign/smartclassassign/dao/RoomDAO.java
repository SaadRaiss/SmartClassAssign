package com.smartclassassign.smartclassassign.dao;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.entity.Room;
import jakarta.persistence.EntityManager;

import java.util.List;

public class RoomDAO {

    public List<Room> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT r FROM Room r ORDER BY r.id DESC", Room.class).getResultList();
        } finally { em.close(); }
    }

    public Room findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try { return em.find(Room.class, id); }
        finally { em.close(); }
    }

    public void create(Room r) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(r);
            em.getTransaction().commit();
        } catch(Exception e){
            if(em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally { em.close(); }
    }

    public void update(Room r) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(r);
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
            Room r = em.find(Room.class, id);
            if(r != null) em.remove(r);
            em.getTransaction().commit();
        } catch(Exception e){
            if(em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally { em.close(); }
    }

    public long countAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(r) FROM Room r", Long.class)
                    .getSingleResult();
        } finally { em.close(); }
    }
}
