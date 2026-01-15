package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.dao.*;
import com.smartclassassign.smartclassassign.service.AssignmentService;
import com.smartclassassign.smartclassassign.service.SessionUser;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet(urlPatterns = {"/assignments", "/assignments/auto", "/assignments/manual", "/assignments/delete"})
public class AssignmentController extends HttpServlet {

    private final AssignmentDAO assignmentDAO = new AssignmentDAO();
    private final StudentDAO studentDAO = new StudentDAO();
    private final ClassGroupDAO classGroupDAO = new ClassGroupDAO();
    private final AssignmentService assignmentService = new AssignmentService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("activeMenu", "assignments");
        req.setAttribute("pageTitle", "Affectations");

        req.setAttribute("assignments", assignmentDAO.findAll());
        req.setAttribute("students", studentDAO.findAll());
        req.setAttribute("classgroups", classGroupDAO.findAll());

        req.setAttribute("contentPage", "/WEB-INF/views/assignments/index.jsp");
        req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();
        SessionUser actor = (SessionUser) req.getSession().getAttribute("authUser");

        if ("/assignments/auto".equals(path)) {
            String filiere = req.getParameter("filiere");
            int semestre = Integer.parseInt(req.getParameter("semestre"));
            assignmentService.autoAssign(filiere, semestre, actor);
            resp.sendRedirect(req.getContextPath() + "/assignments");
            return;
        }

        if ("/assignments/manual".equals(path)) {
            Long studentId = Long.valueOf(req.getParameter("studentId"));
            Long classGroupId = Long.valueOf(req.getParameter("classGroupId"));
            assignmentService.manualAssign(studentId, classGroupId, actor);
            resp.sendRedirect(req.getContextPath() + "/assignments");
            return;
        }

        if ("/assignments/delete".equals(path)) {
            Long id = Long.valueOf(req.getParameter("id"));
            assignmentDAO.deleteAssignment(id);
            resp.sendRedirect(req.getContextPath() + "/assignments");
        }
    }
}
