package com.smartclassassign.smartclassassign.service;

import com.smartclassassign.smartclassassign.dao.StudentDAO;
import com.smartclassassign.smartclassassign.dao.TeacherDAO;
import com.smartclassassign.smartclassassign.dao.UserDAO;
import com.smartclassassign.smartclassassign.entity.Role;
import com.smartclassassign.smartclassassign.entity.Student;
import com.smartclassassign.smartclassassign.entity.Teacher;
import com.smartclassassign.smartclassassign.entity.User;

/**
 * Auth: login / session.
 */
public class AuthService {

    private final UserDAO userDAO = new UserDAO();
    private final StudentDAO studentDAO = new StudentDAO();
    private final TeacherDAO teacherDAO = new TeacherDAO();

    public SessionUser login(String username, String password) {
        User u = userDAO.findByUsername(username);
        if (u == null) return null;
        if (!PasswordUtil.verify(password, u.getPasswordHash())) return null;

        SessionUser sessionUser = new SessionUser(u.getId(), u.getUsername(), u.getRole());

        // Si c'est un étudiant, récupérer sa filière et son semestre
        if (u.getRole() == Role.ETUDIANT) {
            // On cherche l'étudiant par son username (matricule ou email)
            Student student = studentDAO.findByMatricule(username);
            if (student == null) {
                student = studentDAO.findByEmail(username + "@universite.ma");
            }
            if (student != null) {
                sessionUser.setFiliere(student.getFiliere());
                sessionUser.setSemestre(student.getSemestre());
            }
        }

        // Si c'est un professeur, récupérer son ID et département
        if (u.getRole() == Role.PROFESSEUR) {
            Teacher teacher = teacherDAO.findByMatricule(username);
            if (teacher != null) {
                sessionUser.setDepartement(teacher.getDepartement());
            }
        }

        return sessionUser;
    }
}
