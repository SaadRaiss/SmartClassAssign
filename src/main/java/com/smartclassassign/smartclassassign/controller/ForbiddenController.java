package com.smartclassassign.smartclassassign.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

/**
 * Page accès interdit.
 */
@WebServlet("/forbidden")
public class ForbiddenController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("pageTitle", "Accès interdit");
        req.setAttribute("contentPage", "/WEB-INF/views/forbidden.jsp");
        req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
    }
}
