package com.smartclassassign.smartclassassign.controller;

import com.smartclassassign.smartclassassign.config.JpaUtil;
import com.smartclassassign.smartclassassign.config.MongoUtil;
import jakarta.persistence.EntityManager;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/health")
public class HealthController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("text/plain; charset=UTF-8");

        String mysql = "OK";
        String mongo = "OK";

        try {
            EntityManager em = JpaUtil.getEntityManager();
            em.createNativeQuery("SELECT 1").getSingleResult();
            em.close();
        } catch (Exception e) {
            mysql = "FAIL: " + e.getMessage();
        }

        try {
            if (MongoUtil.isAvailable()) {
                MongoUtil.db().runCommand(new org.bson.Document("ping", 1));
            } else {
                mongo = "NOT CONFIGURED (audit disabled)";
            }
        } catch (Exception e) {
            mongo = "FAIL: " + e.getMessage();
        }

        resp.getWriter().println("MySQL : " + mysql);
        resp.getWriter().println("MongoDB : " + mongo);
    }
}
