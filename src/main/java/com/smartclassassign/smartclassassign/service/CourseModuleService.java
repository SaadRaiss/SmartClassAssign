package com.smartclassassign.smartclassassign.service;

import com.smartclassassign.smartclassassign.dao.CourseModuleDAO;
import com.smartclassassign.smartclassassign.entity.CourseModule;

/**
 * Service Module : validations.
 */
public class CourseModuleService {

    private final CourseModuleDAO dao = new CourseModuleDAO();

    public java.util.List<CourseModule> list() {
        return dao.findAll();
    }

    public CourseModule get(Long id) {
        CourseModule m = dao.findById(id);
        if (m == null) throw new IllegalArgumentException("Module introuvable.");
        return m;
    }

    public void create(CourseModule m) {
        validate(m, true);
        dao.create(m);
    }

    public void update(CourseModule m) {
        validate(m, false);
        dao.update(m);
    }

    public void delete(Long id) {
        dao.delete(id);
    }

    private void validate(CourseModule m, boolean isCreate) {
        if (m.getCode() == null || m.getCode().trim().isEmpty())
            throw new IllegalArgumentException("Le code est obligatoire.");
        if (m.getIntitule() == null || m.getIntitule().trim().isEmpty())
            throw new IllegalArgumentException("L'intitulé est obligatoire.");
        if (m.getFiliere() == null || m.getFiliere().trim().isEmpty())
            throw new IllegalArgumentException("La filière est obligatoire.");
        if (m.getSemestre() == null || m.getSemestre() < 1 || m.getSemestre() > 12)
            throw new IllegalArgumentException("Semestre entre 1 et 12.");
        if (m.getVolumeHoraire() == null || m.getVolumeHoraire() < 1)
            throw new IllegalArgumentException("Volume horaire invalide.");

        CourseModule byCode = dao.findByCode(m.getCode().trim());
        if (byCode != null && (isCreate || !byCode.getId().equals(m.getId())))
            throw new IllegalArgumentException("Ce code module existe déjà.");
    }
}
