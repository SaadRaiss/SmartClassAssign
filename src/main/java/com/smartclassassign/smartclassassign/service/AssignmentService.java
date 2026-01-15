package com.smartclassassign.smartclassassign.service;

import com.smartclassassign.smartclassassign.dao.AssignmentDAO;
import com.smartclassassign.smartclassassign.dao.ClassGroupDAO;
import com.smartclassassign.smartclassassign.entity.ClassGroup;
import com.smartclassassign.smartclassassign.entity.Student;
import org.bson.Document;

import java.util.List;

/**
 * Algorithme d'affectation automatique:
 * - prend filière+semestre
 * - récupère étudiants non affectés
 * - répartit sur les classes selon capacité restante.
 */
public class AssignmentService {

    private final AssignmentDAO assignmentDAO = new AssignmentDAO();
    private final ClassGroupDAO classGroupDAO = new ClassGroupDAO();
    private final AuditService audit = new AuditService();

    public int autoAssign(String filiere, int semestre, SessionUser actor) {
        List<Student> unassigned = assignmentDAO.findUnassignedByFiliereSem(filiere, semestre);
        List<ClassGroup> groups = classGroupDAO.findByFiliereSemestre(filiere, semestre);

        int assigned = 0;
        int idx = 0;

        for (ClassGroup g : groups) {
            long already = assignmentDAO.countByClassGroup(g.getId());
            int remaining = Math.max(0, g.getCapacite() - (int) already);

            for (int i = 0; i < remaining && idx < unassigned.size(); i++) {
                Student s = unassigned.get(idx++);
                assignmentDAO.assign(s, g);
                assigned++;

                audit.log("ASSIGN_STUDENT", actor,
                        new Document("studentId", s.getId())
                                .append("matricule", s.getMatricule())
                                .append("classGroupId", g.getId())
                                .append("classCode", g.getCode())
                                .append("filiere", filiere)
                                .append("semestre", semestre)
                );
            }
            if (idx >= unassigned.size()) break;
        }

        return assigned;
    }

    public void manualAssign(Long studentId, Long classGroupId, SessionUser actor) {
        // affectation manuelle: on utilise DAO assign (avec Student/ClassGroup attachés)
        Student s = new Student();
        s.setId(studentId);

        ClassGroup g = new ClassGroup();
        g.setId(classGroupId);

        assignmentDAO.assign(s, g);


        audit.log("ASSIGN_STUDENT_MANUAL", actor,
                new Document("studentId", studentId).append("classGroupId", classGroupId));
    }
}
