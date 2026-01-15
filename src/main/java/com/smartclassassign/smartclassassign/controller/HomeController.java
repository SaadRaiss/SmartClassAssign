package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.dao.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/")
public class HomeController extends HttpServlet {

    private final StudentDAO studentDAO = new StudentDAO();
    private final TeacherDAO teacherDAO = new TeacherDAO();
    private final CourseModuleDAO moduleDAO = new CourseModuleDAO();
    private final RoomDAO roomDAO = new RoomDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("activeMenu", "home");
        req.setAttribute("pageTitle", "Dashboard");

        req.setAttribute("studentsCount", studentDAO.countAll());
        req.setAttribute("teachersCount", teacherDAO.countAll());
        req.setAttribute("modulesCount", moduleDAO.countAll());
        req.setAttribute("roomsCount", roomDAO.countAll());

        req.setAttribute("contentPage", "/WEB-INF/views/home.jsp");
        req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
    }
}
