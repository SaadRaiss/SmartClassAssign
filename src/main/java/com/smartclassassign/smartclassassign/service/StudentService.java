package com.smartclassassign.smartclassassign.service;

import com.smartclassassign.smartclassassign.dao.StudentDAO;
import com.smartclassassign.smartclassassign.entity.Student;

/**
 * Service Etudiant : règles métier + validations.
 */
public class StudentService {

    private final StudentDAO dao = new StudentDAO();

    public java.util.List<Student> list() {
        return dao.findAll();
    }

    public Student get(Long id) {
        Student s = dao.findById(id);
        if (s == null) throw new IllegalArgumentException("Étudiant introuvable.");
        return s;
    }

    public void create(Student s) {
        validate(s, true);
        dao.create(s);
    }

    public void update(Student s) {
        validate(s, false);
        dao.update(s);
    }

    public void delete(Long id) {
        dao.delete(id);
    }

    private void validate(Student s, boolean isCreate) {
        if (s.getCne() == null || s.getCne().trim().isEmpty())
            throw new IllegalArgumentException("Le CNE est obligatoire.");
        if (s.getNom() == null || s.getNom().trim().isEmpty())
            throw new IllegalArgumentException("Le nom est obligatoire.");
        if (s.getPrenom() == null || s.getPrenom().trim().isEmpty())
            throw new IllegalArgumentException("Le prénom est obligatoire.");
        if (s.getEmail() == null || s.getEmail().trim().isEmpty())
            throw new IllegalArgumentException("L'email est obligatoire.");
        if (!s.getEmail().contains("@"))
            throw new IllegalArgumentException("Email invalide.");

        if (s.getFiliere() == null || s.getFiliere().trim().isEmpty())
            throw new IllegalArgumentException("La filière est obligatoire.");

        if (s.getSemestre() == null || s.getSemestre() < 1 || s.getSemestre() > 12)
            throw new IllegalArgumentException("Le semestre doit être entre 1 et 12.");

        // Unicité CNE / Email
        Student byCne = dao.findByCne(s.getCne().trim());
        if (byCne != null && (isCreate || !byCne.getId().equals(s.getId())))
            throw new IllegalArgumentException("Ce CNE existe déjà.");

        Student byEmail = dao.findByEmail(s.getEmail().trim());
        if (byEmail != null && (isCreate || !byEmail.getId().equals(s.getId())))
            throw new IllegalArgumentException("Cet email existe déjà.");
    }
}
