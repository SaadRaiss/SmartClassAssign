package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.entity.Teacher;
import com.smartclassassign.smartclassassign.service.TeacherService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

/**
 * CRUD Enseignants.
 */
@WebServlet(urlPatterns = {
        "/teachers", "/teachers/new", "/teachers/create",
        "/teachers/edit", "/teachers/update", "/teachers/delete"
})
public class TeacherController extends HttpServlet {

    private final TeacherService service = new TeacherService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        req.setAttribute("activeMenu", "teachers");

        if ("/teachers".equals(path)) {
            req.setAttribute("pageTitle", "Enseignants");
            req.setAttribute("teachers", service.list());
            req.setAttribute("contentPage", "/WEB-INF/views/teachers/list.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        if ("/teachers/new".equals(path)) {
            req.setAttribute("pageTitle", "Ajouter un enseignant");
            req.setAttribute("mode", "create");
            req.setAttribute("teacher", new Teacher());
            req.setAttribute("contentPage", "/WEB-INF/views/teachers/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        if ("/teachers/edit".equals(path)) {
            Long id = Long.valueOf(req.getParameter("id"));
            req.setAttribute("pageTitle", "Modifier un enseignant");
            req.setAttribute("mode", "edit");
            req.setAttribute("teacher", service.get(id));
            req.setAttribute("contentPage", "/WEB-INF/views/teachers/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/teachers");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();

        try {
            if ("/teachers/create".equals(path)) {
                Teacher t = readFromRequest(req, null);
                service.create(t);
                resp.sendRedirect(req.getContextPath() + "/teachers");
                return;
            }

            if ("/teachers/update".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                Teacher t = readFromRequest(req, id);
                service.update(t);
                resp.sendRedirect(req.getContextPath() + "/teachers");
                return;
            }

            if ("/teachers/delete".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                service.delete(id);
                resp.sendRedirect(req.getContextPath() + "/teachers");
                return;
            }

            resp.sendRedirect(req.getContextPath() + "/teachers");

        } catch (IllegalArgumentException ex) {
            req.setAttribute("activeMenu", "teachers");
            req.setAttribute("error", ex.getMessage());

            Teacher t;
            String mode;
            if ("/teachers/update".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                t = readFromRequest(req, id);
                mode = "edit";
                req.setAttribute("pageTitle", "Modifier un enseignant");
            } else {
                t = readFromRequest(req, null);
                mode = "create";
                req.setAttribute("pageTitle", "Ajouter un enseignant");
            }

            req.setAttribute("mode", mode);
            req.setAttribute("teacher", t);
            req.setAttribute("contentPage", "/WEB-INF/views/teachers/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
        }
    }

    private Teacher readFromRequest(HttpServletRequest req, Long id) {
        Teacher t = new Teacher();
        if (id != null) t.setId(id);

        t.setMatricule(req.getParameter("matricule"));
        t.setNom(req.getParameter("nom"));
        t.setPrenom(req.getParameter("prenom"));
        t.setEmail(req.getParameter("email"));
        t.setDepartement(req.getParameter("departement"));
        return t;
    }
}
