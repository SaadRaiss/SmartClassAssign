package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.dao.ClassGroupDAO;
import com.smartclassassign.smartclassassign.entity.ClassGroup;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet(urlPatterns = {
        "/classgroups", "/classgroups/new", "/classgroups/create",
        "/classgroups/edit", "/classgroups/update", "/classgroups/delete"
})
public class ClassGroupController extends HttpServlet {

    private final ClassGroupDAO dao = new ClassGroupDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("activeMenu", "classgroups");
        String p = req.getServletPath();

        if ("/classgroups".equals(p)) {
            req.setAttribute("pageTitle", "Classes");
            req.setAttribute("classgroups", dao.findAll());
            req.setAttribute("contentPage", "/WEB-INF/views/classgroups/list.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        if ("/classgroups/new".equals(p)) {
            req.setAttribute("pageTitle", "Ajouter une classe");
            req.setAttribute("mode", "create");
            req.setAttribute("classgroup", new ClassGroup());
            req.setAttribute("contentPage", "/WEB-INF/views/classgroups/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        if ("/classgroups/edit".equals(p)) {
            Long id = Long.valueOf(req.getParameter("id"));
            req.setAttribute("pageTitle", "Modifier une classe");
            req.setAttribute("mode", "edit");
            req.setAttribute("classgroup", dao.findById(id));
            req.setAttribute("contentPage", "/WEB-INF/views/classgroups/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/classgroups");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        String p = req.getServletPath();
        try {
            if ("/classgroups/create".equals(p)) dao.create(read(req, null));
            else if ("/classgroups/update".equals(p)) dao.update(read(req, Long.valueOf(req.getParameter("id"))));
            else if ("/classgroups/delete".equals(p)) dao.delete(Long.valueOf(req.getParameter("id")));

            resp.sendRedirect(req.getContextPath() + "/classgroups");
        } catch(Exception ex){
            req.setAttribute("activeMenu", "classgroups");
            req.setAttribute("error", ex.getMessage());
            req.setAttribute("classgroup", read(req, req.getParameter("id") != null ? Long.valueOf(req.getParameter("id")) : null));
            req.setAttribute("mode", p.contains("update") ? "edit" : "create");
            req.setAttribute("contentPage", "/WEB-INF/views/classgroups/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
        }
    }

    private ClassGroup read(HttpServletRequest req, Long id) {
        ClassGroup c = new ClassGroup();
        if(id != null) c.setId(id);
        c.setCode(req.getParameter("code"));
        c.setFiliere(req.getParameter("filiere"));
        c.setSemestre(Integer.valueOf(req.getParameter("semestre")));
        c.setCapacite(Integer.valueOf(req.getParameter("capacite")));
        return c;
    }
}
