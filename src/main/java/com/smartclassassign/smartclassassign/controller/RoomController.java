package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.dao.RoomDAO;
import com.smartclassassign.smartclassassign.entity.Room;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet(urlPatterns = {
        "/rooms", "/rooms/new", "/rooms/create",
        "/rooms/edit", "/rooms/update", "/rooms/delete"
})
public class RoomController extends HttpServlet {

    private final RoomDAO dao = new RoomDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("activeMenu", "rooms");

        String p = req.getServletPath();
        if ("/rooms".equals(p)) {
            req.setAttribute("pageTitle", "Salles");
            req.setAttribute("rooms", dao.findAll());
            req.setAttribute("contentPage", "/WEB-INF/views/rooms/list.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        if ("/rooms/new".equals(p)) {
            req.setAttribute("pageTitle", "Ajouter une salle");
            req.setAttribute("mode", "create");
            req.setAttribute("room", new Room());
            req.setAttribute("contentPage", "/WEB-INF/views/rooms/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        if ("/rooms/edit".equals(p)) {
            Long id = Long.valueOf(req.getParameter("id"));
            req.setAttribute("pageTitle", "Modifier une salle");
            req.setAttribute("mode", "edit");
            req.setAttribute("room", dao.findById(id));
            req.setAttribute("contentPage", "/WEB-INF/views/rooms/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/rooms");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        String p = req.getServletPath();
        try {
            if ("/rooms/create".equals(p)) {
                dao.create(read(req, null));
            } else if ("/rooms/update".equals(p)) {
                dao.update(read(req, Long.valueOf(req.getParameter("id"))));
            } else if ("/rooms/delete".equals(p)) {
                dao.delete(Long.valueOf(req.getParameter("id")));
            }
            resp.sendRedirect(req.getContextPath() + "/rooms");
        } catch(Exception ex) {
            req.setAttribute("activeMenu", "rooms");
            req.setAttribute("error", ex.getMessage());
            req.setAttribute("room", read(req, req.getParameter("id") != null ? Long.valueOf(req.getParameter("id")) : null));
            req.setAttribute("mode", p.contains("update") ? "edit" : "create");
            req.setAttribute("contentPage", "/WEB-INF/views/rooms/form.jsp");
            req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
        }
    }

    private Room read(HttpServletRequest req, Long id) {
        Room r = new Room();
        if(id != null) r.setId(id);
        r.setCode(req.getParameter("code"));
        r.setBatiment(req.getParameter("batiment"));
        r.setCapacite(Integer.valueOf(req.getParameter("capacite")));
        return r;
    }
}
