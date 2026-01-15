package com.smartclassassign.smartclassassign.service;

import com.smartclassassign.smartclassassign.dao.TeacherDAO;
import com.smartclassassign.smartclassassign.entity.Teacher;

/**
 * Service Enseignant : validations métier.
 */
public class TeacherService {

    private final TeacherDAO dao = new TeacherDAO();

    public java.util.List<Teacher> list() {
        return dao.findAll();
    }

    public Teacher get(Long id) {
        Teacher t = dao.findById(id);
        if (t == null) throw new IllegalArgumentException("Enseignant introuvable.");
        return t;
    }

    public void create(Teacher t) {
        validate(t, true);
        dao.create(t);
    }

    public void update(Teacher t) {
        validate(t, false);
        dao.update(t);
    }

    public void delete(Long id) {
        dao.delete(id);
    }

    private void validate(Teacher t, boolean isCreate) {
        if (t.getMatricule() == null || t.getMatricule().trim().isEmpty())
            throw new IllegalArgumentException("Le matricule est obligatoire.");
        if (t.getNom() == null || t.getNom().trim().isEmpty())
            throw new IllegalArgumentException("Le nom est obligatoire.");
        if (t.getPrenom() == null || t.getPrenom().trim().isEmpty())
            throw new IllegalArgumentException("Le prénom est obligatoire.");
        if (t.getEmail() == null || t.getEmail().trim().isEmpty())
            throw new IllegalArgumentException("L'email est obligatoire.");
        if (!t.getEmail().contains("@"))
            throw new IllegalArgumentException("Email invalide.");
        if (t.getDepartement() == null || t.getDepartement().trim().isEmpty())
            throw new IllegalArgumentException("Le département est obligatoire.");

        Teacher byMat = dao.findByMatricule(t.getMatricule().trim());
        if (byMat != null && (isCreate || !byMat.getId().equals(t.getId())))
            throw new IllegalArgumentException("Ce matricule existe déjà.");

        Teacher byEmail = dao.findByEmail(t.getEmail().trim());
        if (byEmail != null && (isCreate || !byEmail.getId().equals(t.getId())))
            throw new IllegalArgumentException("Cet email existe déjà.");
    }
}
