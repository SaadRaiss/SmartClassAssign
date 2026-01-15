package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.service.AuthService;
import com.smartclassassign.smartclassassign.service.SessionUser;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {"/login"})
public class AuthController extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("pageTitle", "Connexion");
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        SessionUser u = authService.login(username, password);

        if (u == null) {
            req.setAttribute("error", "Identifiants invalides.");
            req.setAttribute("pageTitle", "Connexion");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        req.getSession(true).setAttribute("authUser", u);
        resp.sendRedirect(req.getContextPath() + "/");
    }
}
