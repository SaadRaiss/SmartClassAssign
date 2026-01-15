package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.dao.StudentDAO;
import com.smartclassassign.smartclassassign.entity.Student;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet(urlPatterns = {
        "/students", "/students/new", "/students/create",
        "/students/edit", "/students/update", "/students/delete"
})
public class StudentController extends HttpServlet {

    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("activeMenu", "students");

        switch (req.getServletPath()) {
            case "/students":
                req.setAttribute("pageTitle", "Étudiants");
                req.setAttribute("students", dao.findAll());
                req.setAttribute("contentPage", "/WEB-INF/views/students/list.jsp");
                req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
                break;

            case "/students/new":
                req.setAttribute("pageTitle", "Ajouter un étudiant");
                req.setAttribute("mode", "create");
                req.setAttribute("student", new Student());
                req.setAttribute("contentPage", "/WEB-INF/views/students/form.jsp");
                req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
                break;

            case "/students/edit":
                Long id = Long.valueOf(req.getParameter("id"));
                req.setAttribute("pageTitle", "Modifier un étudiant");
                req.setAttribute("mode", "edit");
                req.setAttribute("student", dao.findById(id));
                req.setAttribute("contentPage", "/WEB-INF/views/students/form.jsp");
                req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/students");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        try {
            String path = req.getServletPath();

            if ("/students/create".equals(path)) {
                Student s = read(req, null);
                dao.create(s);
            } else if ("/students/update".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                Student s = read(req, id);
                dao.update(s);
            } else if ("/students/delete".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                dao.delete(id);
            }

            resp.sendRedirect(req.getContextPath() + "/students");

        } catch (Exception ex) {
            req.setAttribute("activeMenu", "students");
            req.setAttribute("error", ex.getMessage());
            req.setAttribute("mode", req.getServletPath().contains("update") ? "edit" : "create");
            req.setAttribute("student", read(req, req.getParameter("id") != null ? Long.valueOf(req.getParameter("id")) : null));
            req.setAttribute("contentPage", "/WEB-INF/views/students/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
        }
    }

    private Student read(HttpServletRequest req, Long id) {
        Student s = new Student();
        if (id != null) s.setId(id);
        s.setMatricule(req.getParameter("matricule"));
        s.setNom(req.getParameter("nom"));
        s.setPrenom(req.getParameter("prenom"));
        s.setEmail(req.getParameter("email"));
        s.setFiliere(req.getParameter("filiere"));
        String sem = req.getParameter("semestre");
        s.setSemestre(sem == null || sem.isBlank() ? null : Integer.valueOf(sem));
        return s;
    }
}
