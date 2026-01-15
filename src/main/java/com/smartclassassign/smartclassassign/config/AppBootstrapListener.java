package com.smartclassassign.smartclassassign.config;

import com.smartclassassign.smartclassassign.dao.RoomDAO;
import com.smartclassassign.smartclassassign.dao.UserDAO;
import com.smartclassassign.smartclassassign.entity.Role;
import com.smartclassassign.smartclassassign.entity.Room;
import com.smartclassassign.smartclassassign.entity.User;
import com.smartclassassign.smartclassassign.service.PasswordUtil;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

/**
 * Au démarrage: seed users et salles si DB vide.
 */
@WebListener
public class AppBootstrapListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // Seed des utilisateurs
        try {
            UserDAO userDao = new UserDAO();
            if (userDao.countUsers() == 0) {
                userDao.create(new User("admin", PasswordUtil.sha256("admin123"), Role.ADMIN));
                userDao.create(new User("chef", PasswordUtil.sha256("chef123"), Role.CHEF));
                System.out.println("[BOOTSTRAP] Utilisateurs créés: admin, chef");
            }
        } catch (Exception e) {
            System.err.println("[BOOTSTRAP] seed users failed: " + e.getMessage());
        }

        // Seed des salles (2 bâtiments x 10 salles)
        try {
            RoomDAO roomDao = new RoomDAO();
            if (roomDao.findAll().isEmpty()) {
                String[] batiments = {"Bâtiment A", "Bâtiment B"};
                for (String batiment : batiments) {
                    for (int i = 1; i <= 10; i++) {
                        Room room = new Room();
                        String prefix = batiment.equals("Bâtiment A") ? "A" : "B";
                        room.setCode(prefix + "-" + String.format("%02d", i));
                        room.setBatiment(batiment);
                        room.setCapacite(30 + (i * 5)); // Capacités variées: 35 à 80
                        roomDao.create(room);
                    }
                }
                System.out.println("[BOOTSTRAP] 20 salles créées (2 bâtiments x 10 salles)");
            }
        } catch (Exception e) {
            System.err.println("[BOOTSTRAP] seed rooms failed: " + e.getMessage());
        }
    }
}
