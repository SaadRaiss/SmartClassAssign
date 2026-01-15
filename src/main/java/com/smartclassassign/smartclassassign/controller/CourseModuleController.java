package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.entity.CourseModule;
import com.smartclassassign.smartclassassign.entity.Teacher;
import com.smartclassassign.smartclassassign.service.CourseModuleService;
import com.smartclassassign.smartclassassign.service.TeacherService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

/**
 * CRUD Modules.
 */
@WebServlet(urlPatterns = {
        "/modules", "/modules/new", "/modules/create",
        "/modules/edit", "/modules/update", "/modules/delete"
})
public class CourseModuleController extends HttpServlet {

    private final CourseModuleService service = new CourseModuleService();
    private final TeacherService teacherService = new TeacherService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        req.setAttribute("activeMenu", "modules");

        if ("/modules".equals(path)) {
            req.setAttribute("pageTitle", "Modules");
            req.setAttribute("modules", service.list());
            req.setAttribute("contentPage", "/WEB-INF/views/modules/list.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        // Charger la liste des enseignants pour le dropdown
        List<Teacher> teachers = teacherService.list();
        req.setAttribute("teachers", teachers);

        if ("/modules/new".equals(path)) {
            req.setAttribute("pageTitle", "Ajouter un module");
            req.setAttribute("mode", "create");
            req.setAttribute("module", new CourseModule());
            req.setAttribute("contentPage", "/WEB-INF/views/modules/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        if ("/modules/edit".equals(path)) {
            Long id = Long.valueOf(req.getParameter("id"));
            req.setAttribute("pageTitle", "Modifier un module");
            req.setAttribute("mode", "edit");
            req.setAttribute("module", service.get(id));
            req.setAttribute("contentPage", "/WEB-INF/views/modules/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/modules");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();

        try {
            if ("/modules/create".equals(path)) {
                CourseModule m = readFromRequest(req, null);
                service.create(m);
                resp.sendRedirect(req.getContextPath() + "/modules");
                return;
            }

            if ("/modules/update".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                CourseModule m = readFromRequest(req, id);
                service.update(m);
                resp.sendRedirect(req.getContextPath() + "/modules");
                return;
            }

            if ("/modules/delete".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                service.delete(id);
                resp.sendRedirect(req.getContextPath() + "/modules");
                return;
            }

            resp.sendRedirect(req.getContextPath() + "/modules");

        } catch (IllegalArgumentException ex) {
            req.setAttribute("activeMenu", "modules");
            req.setAttribute("error", ex.getMessage());
            req.setAttribute("teachers", teacherService.list());

            CourseModule m;
            String mode;
            if ("/modules/update".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                m = readFromRequest(req, id);
                mode = "edit";
                req.setAttribute("pageTitle", "Modifier un module");
            } else {
                m = readFromRequest(req, null);
                mode = "create";
                req.setAttribute("pageTitle", "Ajouter un module");
            }

            req.setAttribute("mode", mode);
            req.setAttribute("module", m);
            req.setAttribute("contentPage", "/WEB-INF/views/modules/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
        }
    }

    private CourseModule readFromRequest(HttpServletRequest req, Long id) {
        CourseModule m = new CourseModule();
        if (id != null) m.setId(id);

        m.setCode(req.getParameter("code"));
        m.setIntitule(req.getParameter("intitule"));
        m.setFiliere(req.getParameter("filiere"));

        String sem = req.getParameter("semestre");
        m.setSemestre(sem == null || sem.isBlank() ? null : Integer.valueOf(sem));

        String vh = req.getParameter("volumeHoraire");
        m.setVolumeHoraire(vh == null || vh.isBlank() ? null : Integer.valueOf(vh));

        // teacher optionnel
        String teacherId = req.getParameter("teacherId");
        if (teacherId != null && !teacherId.isBlank()) {
            Teacher t = new Teacher();
            t.setId(Long.valueOf(teacherId));
            m.setTeacher(t);
        } else {
            m.setTeacher(null);
        }

        return m;
    }
}
