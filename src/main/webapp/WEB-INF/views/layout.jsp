<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title><c:out value="${pageTitle != null ? pageTitle : 'SmartClassAssign'}"/> - Université</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet"/>
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet"/>

    <style>
        :root {
            /* Thème Université - Couleurs nobles et académiques */
            --uni-primary: #1e3a5f;      /* Bleu marine profond */
            --uni-secondary: #2d5a87;    /* Bleu académique */
            --uni-accent: #c9a227;       /* Or universitaire */
            --uni-accent-light: #e8d48a;
            --uni-success: #28a745;
            --uni-danger: #dc3545;

            /* Backgrounds */
            --bg-dark: #0d1b2a;
            --bg-card: rgba(30, 58, 95, 0.4);
            --bg-card-hover: rgba(30, 58, 95, 0.6);
            --bg-header: linear-gradient(135deg, #1e3a5f 0%, #0d1b2a 100%);

            /* Textes */
            --text-primary: #f8f9fa;
            --text-secondary: #adb5bd;
            --text-muted: #6c757d;
            --text-accent: #c9a227;

            /* Bordures */
            --border-color: rgba(201, 162, 39, 0.2);
            --border-accent: rgba(201, 162, 39, 0.5);

            /* Filières - Couleurs distinctes */
            --filiere-ai: #8b5cf6;
            --filiere-bigdata: #06b6d4;
            --filiere-web: #f59e0b;
            --filiere-robotique: #10b981;
            --filiere-cyber: #ef4444;
        }

        * {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
        }

        body {
            background: var(--bg-dark);
            background-image:
                radial-gradient(ellipse at top, rgba(30, 58, 95, 0.3) 0%, transparent 50%),
                radial-gradient(ellipse at bottom right, rgba(201, 162, 39, 0.1) 0%, transparent 50%);
            color: var(--text-primary);
            min-height: 100vh;
        }

        /* Header */
        .uni-header {
            background: var(--bg-header);
            border-bottom: 2px solid var(--uni-accent);
            padding: 1rem 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            backdrop-filter: blur(10px);
        }

        .uni-logo {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .uni-logo-icon {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, var(--uni-accent) 0%, var(--uni-accent-light) 100%);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: var(--uni-primary);
            font-weight: 800;
            box-shadow: 0 4px 15px rgba(201, 162, 39, 0.3);
        }

        .uni-title {
            font-family: 'Playfair Display', serif;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-primary);
            margin: 0;
        }

        .uni-subtitle {
            font-size: 0.8rem;
            color: var(--text-secondary);
            margin: 0;
        }

        /* User info */
        .user-info {
            display: flex;
            align-items: center;
            gap: 1rem;
            background: rgba(255,255,255,0.05);
            padding: 0.5rem 1rem;
            border-radius: 50px;
            border: 1px solid var(--border-color);
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--uni-accent), var(--uni-secondary));
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            text-transform: uppercase;
        }

        .user-name {
            font-weight: 600;
            color: var(--text-primary);
        }

        .user-role {
            font-size: 0.75rem;
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .role-admin { background: linear-gradient(135deg, var(--uni-accent), #d4a017); color: #1a1a1a; }
        .role-chef { background: linear-gradient(135deg, #6366f1, #8b5cf6); color: white; }
        .role-professeur { background: linear-gradient(135deg, #10b981, #14b8a6); color: white; }
        .role-etudiant { background: linear-gradient(135deg, #3b82f6, #06b6d4); color: white; }

        /* Navigation */
        .uni-nav {
            background: rgba(13, 27, 42, 0.8);
            border-bottom: 1px solid var(--border-color);
            padding: 0.75rem 0;
            backdrop-filter: blur(10px);
        }

        .nav-pills .nav-link {
            color: var(--text-secondary);
            border-radius: 10px;
            padding: 0.6rem 1.25rem;
            font-weight: 500;
            transition: all 0.3s ease;
            border: 1px solid transparent;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .nav-pills .nav-link:hover {
            color: var(--text-primary);
            background: rgba(201, 162, 39, 0.1);
            border-color: var(--border-color);
        }

        .nav-pills .nav-link.active {
            background: linear-gradient(135deg, var(--uni-accent), #d4a017);
            color: var(--uni-primary);
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(201, 162, 39, 0.3);
        }

        .nav-pills .nav-link i {
            font-size: 1.1rem;
        }

        /* Cards */
        .uni-card {
            background: var(--bg-card);
            border: 1px solid var(--border-color);
            border-radius: 16px;
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .uni-card:hover {
            background: var(--bg-card-hover);
            border-color: var(--border-accent);
            transform: translateY(-2px);
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
        }

        .uni-card-header {
            border-bottom: 1px solid var(--border-color);
            padding: 1rem 1.5rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .uni-card-title {
            font-weight: 600;
            color: var(--text-accent);
            margin: 0;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .uni-card-body {
            padding: 1.5rem;
        }

        /* Stat cards */
        .stat-card {
            text-align: center;
            padding: 1.5rem;
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin: 0 auto 1rem;
        }

        .stat-value {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--text-primary);
        }

        .stat-label {
            color: var(--text-secondary);
            font-size: 0.9rem;
        }

        /* Buttons */
        .btn-uni-primary {
            background: linear-gradient(135deg, var(--uni-accent), #d4a017);
            color: var(--uni-primary);
            border: none;
            font-weight: 600;
            padding: 0.6rem 1.5rem;
            border-radius: 10px;
            transition: all 0.3s ease;
        }

        .btn-uni-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(201, 162, 39, 0.4);
            color: var(--uni-primary);
        }

        .btn-uni-secondary {
            background: transparent;
            color: var(--text-primary);
            border: 1px solid var(--border-color);
            font-weight: 500;
            padding: 0.6rem 1.5rem;
            border-radius: 10px;
            transition: all 0.3s ease;
        }

        .btn-uni-secondary:hover {
            background: rgba(255,255,255,0.05);
            border-color: var(--border-accent);
            color: var(--text-accent);
        }

        /* Form controls */
        .form-control, .form-select {
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border-color);
            color: var(--text-primary);
            border-radius: 10px;
            padding: 0.75rem 1rem;
        }

        .form-control:focus, .form-select:focus {
            background: rgba(255,255,255,0.08);
            border-color: var(--uni-accent);
            box-shadow: 0 0 0 3px rgba(201, 162, 39, 0.2);
            color: var(--text-primary);
        }

        .form-control::placeholder {
            color: var(--text-muted);
        }

        .form-select option {
            background: var(--bg-dark);
            color: var(--text-primary);
        }

        /* Filière badges */
        .filiere-badge {
            padding: 0.35rem 0.75rem;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .filiere-ai { background: rgba(139, 92, 246, 0.2); color: #a78bfa; border: 1px solid rgba(139, 92, 246, 0.3); }
        .filiere-bigdata { background: rgba(6, 182, 212, 0.2); color: #22d3ee; border: 1px solid rgba(6, 182, 212, 0.3); }
        .filiere-web { background: rgba(245, 158, 11, 0.2); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.3); }
        .filiere-robotique { background: rgba(16, 185, 129, 0.2); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.3); }
        .filiere-cyber { background: rgba(239, 68, 68, 0.2); color: #f87171; border: 1px solid rgba(239, 68, 68, 0.3); }

        /* Tables */
        .table-uni {
            color: var(--text-primary);
        }

        .table-uni thead th {
            background: rgba(201, 162, 39, 0.1);
            color: var(--text-accent);
            font-weight: 600;
            border-bottom: 2px solid var(--border-accent);
            padding: 1rem;
        }

        .table-uni tbody tr {
            border-bottom: 1px solid var(--border-color);
            transition: all 0.2s ease;
        }

        .table-uni tbody tr:hover {
            background: rgba(201, 162, 39, 0.05);
        }

        .table-uni td {
            padding: 1rem;
            vertical-align: middle;
        }

        /* Alerts */
        .alert-uni {
            background: rgba(201, 162, 39, 0.1);
            border: 1px solid var(--border-accent);
            color: var(--text-accent);
            border-radius: 12px;
        }

        /* Footer */
        .uni-footer {
            background: rgba(13, 27, 42, 0.9);
            border-top: 1px solid var(--border-color);
            padding: 2rem 0;
            margin-top: 3rem;
        }

        .uni-footer-text {
            color: var(--text-muted);
            font-size: 0.875rem;
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .animate-in {
            animation: fadeIn 0.5s ease forwards;
        }

        /* Scrollbar */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }

        ::-webkit-scrollbar-track {
            background: var(--bg-dark);
        }

        ::-webkit-scrollbar-thumb {
            background: var(--uni-secondary);
            border-radius: 4px;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: var(--uni-accent);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .uni-header .container {
                flex-direction: column;
                gap: 1rem;
            }

            .user-info {
                width: 100%;
                justify-content: center;
            }

            .nav-pills {
                flex-wrap: nowrap;
                overflow-x: auto;
                padding-bottom: 0.5rem;
            }
        }
    </style>
</head>

<body>

<!-- Header -->
<header class="uni-header">
    <div class="container">
        <div class="d-flex align-items-center justify-content-between flex-wrap gap-3">
            <div class="uni-logo">
                <div class="uni-logo-icon">
                    <i class="bi bi-mortarboard-fill"></i>
                </div>
                <div>
                    <h1 class="uni-title">SmartClassAssign</h1>
                    <p class="uni-subtitle">Système de Gestion Universitaire</p>
                </div>
            </div>

            <c:if test="${sessionScope.authUser != null}">
                <div class="user-info">
                    <div class="user-avatar">
                        ${sessionScope.authUser.username.substring(0,1)}
                    </div>
                    <div>
                        <div class="user-name"><c:out value="${sessionScope.authUser.username}"/></div>
                        <span class="user-role role-${sessionScope.authUser.role.toString().toLowerCase()}">
                            <c:out value="${sessionScope.authUser.role}"/>
                        </span>
                    </div>
                    <a class="btn btn-sm btn-uni-secondary" href="${pageContext.request.contextPath}/logout">
                        <i class="bi bi-box-arrow-right"></i>
                    </a>
                </div>
            </c:if>
        </div>
    </div>
</header>

<!-- Navigation -->
<c:if test="${sessionScope.authUser != null}">
    <nav class="uni-nav">
        <div class="container">
            <ul class="nav nav-pills gap-2 flex-nowrap" style="overflow-x: auto;">
                <li class="nav-item">
                    <a class="nav-link ${activeMenu == 'home' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link ${activeMenu == 'schedule' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/schedule">
                        <i class="bi bi-calendar3"></i> Planning
                    </a>
                </li>

                <c:if test="${sessionScope.authUser.role == 'ADMIN' || sessionScope.authUser.role == 'CHEF'}">
                    <li class="nav-item">
                        <a class="nav-link ${activeMenu == 'students' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/students">
                            <i class="bi bi-people"></i> Étudiants
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link ${activeMenu == 'teachers' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/teachers">
                            <i class="bi bi-person-workspace"></i> Enseignants
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link ${activeMenu == 'modules' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/modules">
                            <i class="bi bi-book"></i> Modules
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link ${activeMenu == 'rooms' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/rooms">
                            <i class="bi bi-building"></i> Salles
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link ${activeMenu == 'classgroups' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/classgroups">
                            <i class="bi bi-diagram-3"></i> Groupes
                        </a>
                    </li>
                </c:if>

                <c:if test="${sessionScope.authUser.role == 'ADMIN'}">
                    <li class="nav-item">
                        <a class="nav-link ${activeMenu == 'health' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/health">
                            <i class="bi bi-heart-pulse"></i> Système
                        </a>
                    </li>
                </c:if>
            </ul>
        </div>
    </nav>
</c:if>

<!-- Main Content -->
<main class="container py-4 animate-in">
    <jsp:include page="${contentPage}"/>
</main>

<!-- Footer -->
<footer class="uni-footer">
    <div class="container text-center">
        <div class="uni-footer-text">
            <i class="bi bi-mortarboard"></i>
            © <%= java.time.Year.now() %> SmartClassAssign — Système de Gestion Universitaire
            <br>
            <small>Jakarta EE 10 • Hibernate • MySQL • Bootstrap 5</small>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

