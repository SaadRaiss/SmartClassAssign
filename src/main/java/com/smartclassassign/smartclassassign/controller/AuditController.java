package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.config.MongoUtil;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.model.Sorts;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.bson.Document;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/audit")
public class AuditController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("activeMenu", "audit");
        req.setAttribute("pageTitle", "Historique");

        List<Document> events = new ArrayList<>();
        MongoDatabase db = MongoUtil.db();
        if (db != null) {
            db.getCollection("events")
                    .find()
                    .sort(Sorts.descending("ts"))
                    .limit(50)
                    .forEach(events::add);
        }
        req.setAttribute("mongoAvailable", MongoUtil.isAvailable());
        req.setAttribute("events", events);
        req.setAttribute("contentPage", "/WEB-INF/views/audit/index.jsp");
        req.getRequestDispatcher("/WEB-INF/views/layout.jsp").forward(req, resp);
    }
}
