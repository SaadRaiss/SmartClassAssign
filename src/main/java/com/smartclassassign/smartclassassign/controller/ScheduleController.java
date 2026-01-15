package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.dao.*;
import com.smartclassassign.smartclassassign.entity.CourseSession;
import com.smartclassassign.smartclassassign.entity.Role;
import com.smartclassassign.smartclassassign.entity.Room;
import com.smartclassassign.smartclassassign.service.ScheduleService;
import com.smartclassassign.smartclassassign.service.SessionUser;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.DayOfWeek;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;
import java.util.ArrayList;
import java.util.stream.Collectors;

@WebServlet(urlPatterns = {"/schedule", "/schedule/create", "/schedule/delete", "/schedule/available-rooms"})
public class ScheduleController extends HttpServlet {

    private final CourseSessionDAO sessionDAO = new CourseSessionDAO();
    private final CourseModuleDAO moduleDAO = new CourseModuleDAO();
    private final RoomDAO roomDAO = new RoomDAO();
    private final ScheduleService service = new ScheduleService();

    // Liste des filières disponibles
    private static final String[] FILIERES = {"AI", "BigData", "Web", "Robotique", "Cyber"};

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        // API pour les salles disponibles
        if ("/schedule/available-rooms".equals(path)) {
            getAvailableRooms(req, resp);
            return;
        }

        req.setAttribute("activeMenu", "schedule");
        req.setAttribute("pageTitle", "Planning");

        SessionUser user = (SessionUser) req.getSession().getAttribute("authUser");
        List<CourseSession> sessions;

        // Paramètres de filtre pour admin/chef
        String filterFiliere = req.getParameter("filiere");
        String filterSemestreStr = req.getParameter("semestre");
        Integer filterSemestre = null;
        if (filterSemestreStr != null && !filterSemestreStr.isEmpty()) {
            try {
                filterSemestre = Integer.parseInt(filterSemestreStr);
            } catch (NumberFormatException ignored) {}
        }

        // Debug logging
        System.out.println("=== SCHEDULE DEBUG ===");
        System.out.println("User: " + user.getUsername());
        System.out.println("Role: " + user.getRole());
        System.out.println("User Filiere: " + user.getFiliere());
        System.out.println("User Semestre: " + user.getSemestre());
        System.out.println("Filter Filiere: " + filterFiliere);
        System.out.println("Filter Semestre: " + filterSemestre);

        // Filtrer les séances selon le rôle
        if (user.getRole() == Role.ETUDIANT && user.getFiliere() != null && user.getSemestre() != null) {
            // Étudiant: afficher seulement les cours de sa filière et son semestre
            sessions = sessionDAO.findByFiliereAndSemestre(user.getFiliere(), user.getSemestre());
            System.out.println("ETUDIANT sessions found: " + sessions.size());
            req.setAttribute("userFiliere", user.getFiliere());
            req.setAttribute("userSemestre", user.getSemestre());
        } else if (user.getRole() == Role.ADMIN || user.getRole() == Role.CHEF) {
            // Admin/Chef: peut filtrer par filière/semestre
            if (filterFiliere != null && !filterFiliere.isEmpty() && filterSemestre != null) {
                sessions = sessionDAO.findByFiliereAndSemestre(filterFiliere, filterSemestre);
                req.setAttribute("selectedFiliere", filterFiliere);
                req.setAttribute("selectedSemestre", filterSemestre);
            } else if (filterFiliere != null && !filterFiliere.isEmpty()) {
                sessions = sessionDAO.findByFiliere(filterFiliere);
                req.setAttribute("selectedFiliere", filterFiliere);
            } else {
                sessions = sessionDAO.findAll();
            }
            System.out.println("ADMIN/CHEF sessions found: " + sessions.size());
        } else {
            // Professeur: afficher tous les cours
            sessions = sessionDAO.findAll();
        }

        // Regrouper les séances par jour de la semaine (utiliser String pour JSP)
        Map<String, List<CourseSession>> sessionsByDay = new LinkedHashMap<>();
        sessionsByDay.put("MONDAY", new ArrayList<>());
        sessionsByDay.put("TUESDAY", new ArrayList<>());
        sessionsByDay.put("WEDNESDAY", new ArrayList<>());
        sessionsByDay.put("THURSDAY", new ArrayList<>());
        sessionsByDay.put("FRIDAY", new ArrayList<>());
        sessionsByDay.put("SATURDAY", new ArrayList<>());

        for (CourseSession cs : sessions) {
            String dayKey = cs.getDay().name();
            if (sessionsByDay.containsKey(dayKey)) {
                sessionsByDay.get(dayKey).add(cs);
            }
        }

        req.setAttribute("sessions", sessions);
        req.setAttribute("sessionsByDay", sessionsByDay);
        req.setAttribute("modules", moduleDAO.findAll());
        req.setAttribute("rooms", roomDAO.findAll());
        req.setAttribute("filieres", FILIERES);

        req.setAttribute("contentPage", "/WEB-INF/views/schedule/index.jsp");
        req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
    }

    /**
     * Retourne les salles disponibles pour un créneau donné (API JSON)
     */
    private void getAvailableRooms(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");

        String dayStr = req.getParameter("day");
        String startStr = req.getParameter("startTime");
        String endStr = req.getParameter("endTime");

        if (dayStr == null || startStr == null || endStr == null) {
            resp.getWriter().write("[]");
            return;
        }

        try {
            DayOfWeek day = DayOfWeek.valueOf(dayStr);
            LocalTime start = LocalTime.parse(startStr);
            LocalTime end = LocalTime.parse(endStr);

            List<Room> allRooms = roomDAO.findAll();
            List<Room> availableRooms = new ArrayList<>();

            for (Room room : allRooms) {
                if (!sessionDAO.hasRoomConflict(room.getId(), day, start, end, null)) {
                    availableRooms.add(room);
                }
            }

            // Construire JSON manuellement
            StringBuilder json = new StringBuilder("[");
            for (int i = 0; i < availableRooms.size(); i++) {
                Room r = availableRooms.get(i);
                if (i > 0) json.append(",");
                json.append(String.format("{\"id\":%d,\"code\":\"%s\",\"batiment\":\"%s\",\"capacite\":%d}",
                    r.getId(), r.getCode(), r.getBatiment(), r.getCapacite()));
            }
            json.append("]");

            resp.getWriter().write(json.toString());
        } catch (Exception e) {
            resp.getWriter().write("[]");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();
        SessionUser actor = (SessionUser) req.getSession().getAttribute("authUser");

        try {
            if ("/schedule/create".equals(path)) {
                Long moduleId = Long.valueOf(req.getParameter("moduleId"));
                Long roomId = Long.valueOf(req.getParameter("roomId"));

                DayOfWeek day = DayOfWeek.valueOf(req.getParameter("day"));
                LocalTime start = LocalTime.parse(req.getParameter("startTime"));
                LocalTime end = LocalTime.parse(req.getParameter("endTime"));

                service.create(moduleId, roomId, day, start, end, actor);
            }

            if ("/schedule/delete".equals(path)) {
                Long id = Long.valueOf(req.getParameter("id"));
                sessionDAO.delete(id);
            }

            resp.sendRedirect(req.getContextPath() + "/schedule");

        } catch (Exception ex) {
            req.setAttribute("error", ex.getMessage());
            doGet(req, resp);
        }
    }
}

