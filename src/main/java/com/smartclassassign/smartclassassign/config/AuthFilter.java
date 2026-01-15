package com.smartclassassign.smartclassassign.config;

import com.smartclassassign.smartclassassign.entity.Role;
import com.smartclassassign.smartclassassign.service.SessionUser;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Set;

/**
 * Filtre de sécurité: contrôle d'accès basé sur les rôles.
 *
 * ADMIN/CHEF : Accès complet (CRUD sur tout)
 * PROFESSEUR : Lecture seule du dashboard et planning
 * ETUDIANT   : Lecture seule du dashboard et planning
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    // Chemins publics (pas de connexion requise)
    private static final Set<String> PUBLIC_PATHS = Set.of(
        "/login", "/logout"
    );

    // Préfixes publics
    private static final Set<String> PUBLIC_PREFIXES = Set.of(
        "/assets/"
    );

    // Chemins accessibles à tous les utilisateurs connectés (lecture seule)
    private static final Set<String> READ_ONLY_PATHS = Set.of(
        "/", "/schedule", "/forbidden"
    );

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String path = req.getServletPath();

        // 1. Vérifier les chemins publics
        if (isPublicPath(path)) {
            chain.doFilter(request, response);
            return;
        }

        // 2. Vérifier l'authentification
        HttpSession session = req.getSession(false);
        SessionUser auth = (session != null) ? (SessionUser) session.getAttribute("authUser") : null;

        if (auth == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Role role = auth.getRole();

        // 3. ADMIN et CHEF ont accès à tout
        if (role == Role.ADMIN || role == Role.CHEF) {
            chain.doFilter(request, response);
            return;
        }

        // 4. PROFESSEUR et ETUDIANT : accès limité
        if (role == Role.PROFESSEUR || role == Role.ETUDIANT) {
            // Accès en lecture seule au dashboard et planning
            if (isReadOnlyPath(path)) {
                // Bloquer les méthodes POST/PUT/DELETE pour les chemins lecture seule
                String method = req.getMethod();
                if ("GET".equalsIgnoreCase(method)) {
                    chain.doFilter(request, response);
                    return;
                }
                // POST sur /schedule interdit pour PROF/ETUDIANT
                resp.sendRedirect(req.getContextPath() + "/forbidden");
                return;
            }
            // Tout autre chemin est interdit
            resp.sendRedirect(req.getContextPath() + "/forbidden");
            return;
        }

        // Par défaut, refuser l'accès
        resp.sendRedirect(req.getContextPath() + "/forbidden");
    }

    private boolean isPublicPath(String path) {
        if (PUBLIC_PATHS.contains(path)) return true;
        for (String prefix : PUBLIC_PREFIXES) {
            if (path.startsWith(prefix)) return true;
        }
        return false;
    }

    private boolean isReadOnlyPath(String path) {
        return READ_ONLY_PATHS.contains(path);
    }
}
