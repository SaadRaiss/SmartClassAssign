<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    .dashboard-welcome {
        background: linear-gradient(135deg, rgba(30, 58, 95, 0.6), rgba(13, 27, 42, 0.8));
        border: 1px solid var(--border-accent);
        border-radius: 20px;
        padding: 2rem;
        margin-bottom: 2rem;
        position: relative;
        overflow: hidden;
    }

    .dashboard-welcome::before {
        content: '';
        position: absolute;
        top: -50%;
        right: -20%;
        width: 400px;
        height: 400px;
        background: radial-gradient(circle, rgba(201, 162, 39, 0.1) 0%, transparent 70%);
        pointer-events: none;
    }

    .welcome-content {
        position: relative;
        z-index: 1;
    }

    .welcome-title {
        font-family: 'Playfair Display', serif;
        font-size: 2rem;
        color: var(--text-primary);
        margin-bottom: 0.5rem;
    }

    .welcome-title .username {
        color: var(--text-accent);
    }

    .welcome-subtitle {
        color: var(--text-secondary);
        font-size: 1rem;
    }

    .welcome-date {
        margin-top: 1rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
        color: var(--text-muted);
        font-size: 0.9rem;
    }

    .welcome-date i {
        color: var(--text-accent);
    }

    /* Stats Grid */
    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 1.5rem;
        margin-bottom: 2rem;
    }

    .stat-card {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        padding: 1.5rem;
        display: flex;
        align-items: center;
        gap: 1.25rem;
        transition: all 0.3s ease;
    }

    .stat-card:hover {
        border-color: var(--border-accent);
        transform: translateY(-3px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    .stat-icon {
        width: 60px;
        height: 60px;
        border-radius: 14px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
    }

    .stat-icon.students { background: linear-gradient(135deg, #3b82f6, #1d4ed8); color: white; }
    .stat-icon.teachers { background: linear-gradient(135deg, #10b981, #059669); color: white; }
    .stat-icon.modules { background: linear-gradient(135deg, #f59e0b, #d97706); color: white; }
    .stat-icon.rooms { background: linear-gradient(135deg, #8b5cf6, #6d28d9); color: white; }

    .stat-info .stat-value {
        font-size: 2rem;
        font-weight: 700;
        color: var(--text-primary);
        line-height: 1;
    }

    .stat-info .stat-label {
        color: var(--text-secondary);
        font-size: 0.9rem;
        margin-top: 0.25rem;
    }

    /* Quick Actions */
    .quick-actions {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        padding: 1.5rem;
        margin-bottom: 2rem;
    }

    .quick-actions h2 {
        color: var(--text-accent);
        font-size: 1.1rem;
        margin-bottom: 1rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .actions-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
        gap: 1rem;
    }

    .action-btn {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        padding: 1.5rem 1rem;
        background: rgba(255,255,255,0.02);
        border: 1px solid var(--border-color);
        border-radius: 12px;
        color: var(--text-primary);
        text-decoration: none;
        transition: all 0.3s ease;
        text-align: center;
    }

    .action-btn:hover {
        background: rgba(201, 162, 39, 0.1);
        border-color: var(--border-accent);
        color: var(--text-accent);
        transform: translateY(-2px);
    }

    .action-btn i {
        font-size: 1.75rem;
        margin-bottom: 0.75rem;
        color: var(--text-accent);
    }

    .action-btn span {
        font-size: 0.9rem;
        font-weight: 500;
    }

    /* Info Cards for Prof/Student */
    .info-section {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 1.5rem;
    }

    .info-card {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        overflow: hidden;
    }

    .info-card-header {
        background: linear-gradient(135deg, rgba(201, 162, 39, 0.15), transparent);
        padding: 1rem 1.5rem;
        border-bottom: 1px solid var(--border-color);
    }

    .info-card-header h3 {
        color: var(--text-accent);
        font-size: 1rem;
        margin: 0;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .info-card-body {
        padding: 1.5rem;
    }

    .info-item {
        display: flex;
        align-items: center;
        gap: 0.75rem;
        padding: 0.75rem 0;
        border-bottom: 1px solid var(--border-color);
    }

    .info-item:last-child {
        border-bottom: none;
    }

    .info-item i {
        color: var(--text-accent);
        font-size: 1.1rem;
        width: 24px;
    }

    .info-item-content {
        flex: 1;
    }

    .info-item-label {
        font-size: 0.75rem;
        color: var(--text-muted);
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .info-item-value {
        color: var(--text-primary);
        font-weight: 500;
    }

    /* Schedule Preview */
    .schedule-preview {
        background: var(--bg-card);
        border: 1px solid var(--border-color);
        border-radius: 16px;
        overflow: hidden;
    }

    .schedule-preview-header {
        background: linear-gradient(135deg, rgba(201, 162, 39, 0.15), transparent);
        padding: 1rem 1.5rem;
        border-bottom: 1px solid var(--border-color);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .schedule-preview-header h3 {
        color: var(--text-accent);
        font-size: 1rem;
        margin: 0;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .schedule-items {
        padding: 1rem;
    }

    .schedule-item {
        display: flex;
        gap: 1rem;
        padding: 1rem;
        background: rgba(0,0,0,0.1);
        border-radius: 10px;
        margin-bottom: 0.75rem;
    }

    .schedule-item:last-child {
        margin-bottom: 0;
    }

    .schedule-time {
        min-width: 70px;
        text-align: center;
    }

    .schedule-time .time {
        font-weight: 700;
        color: var(--text-primary);
        font-size: 0.9rem;
    }

    .schedule-time .day {
        font-size: 0.75rem;
        color: var(--text-muted);
    }

    .schedule-details {
        flex: 1;
    }

    .schedule-details h4 {
        color: var(--text-primary);
        font-size: 0.95rem;
        margin: 0 0 0.25rem 0;
    }

    .schedule-details .meta {
        font-size: 0.8rem;
        color: var(--text-secondary);
        display: flex;
        gap: 1rem;
    }

    .schedule-details .meta span {
        display: flex;
        align-items: center;
        gap: 0.25rem;
    }

    .schedule-details .meta i {
        color: var(--text-accent);
        font-size: 0.8rem;
    }
</style>

<!-- Welcome Section -->
<div class="dashboard-welcome">
    <div class="welcome-content">
        <h1 class="welcome-title">
            Bienvenue, <span class="username"><c:out value="${sessionScope.authUser.username}"/></span> 👋
        </h1>
        <p class="welcome-subtitle">
            <c:choose>
                <c:when test="${sessionScope.authUser.role == 'ADMIN'}">
                    Vous avez un accès complet à l'administration du système universitaire.
                </c:when>
                <c:when test="${sessionScope.authUser.role == 'CHEF'}">
                    Gérez votre département et supervisez les plannings académiques.
                </c:when>
                <c:when test="${sessionScope.authUser.role == 'PROFESSEUR'}">
                    Consultez votre emploi du temps et vos séances d'enseignement.
                </c:when>
                <c:otherwise>
                    Consultez votre planning de cours et vos informations académiques.
                </c:otherwise>
            </c:choose>
        </p>
        <div class="welcome-date">
            <i class="bi bi-calendar3"></i>
            <span><%= new java.text.SimpleDateFormat("EEEE d MMMM yyyy", java.util.Locale.FRENCH).format(new java.util.Date()) %></span>
        </div>
    </div>
</div>

<!-- Stats Section (Admin/Chef only) -->
<c:if test="${sessionScope.authUser.role == 'ADMIN' || sessionScope.authUser.role == 'CHEF'}">
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon students">
                <i class="bi bi-people-fill"></i>
            </div>
            <div class="stat-info">
                <div class="stat-value"><c:out value="${studentsCount}"/></div>
                <div class="stat-label">Étudiants inscrits</div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon teachers">
                <i class="bi bi-person-workspace"></i>
            </div>
            <div class="stat-info">
                <div class="stat-value"><c:out value="${teachersCount}"/></div>
                <div class="stat-label">Enseignants</div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon modules">
                <i class="bi bi-book-fill"></i>
            </div>
            <div class="stat-info">
                <div class="stat-value"><c:out value="${modulesCount}"/></div>
                <div class="stat-label">Modules de cours</div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon rooms">
                <i class="bi bi-building"></i>
            </div>
            <div class="stat-info">
                <div class="stat-value"><c:out value="${roomsCount}"/></div>
                <div class="stat-label">Salles disponibles</div>
            </div>
        </div>
    </div>

    <!-- Quick Actions (Admin/Chef) -->
    <div class="quick-actions">
        <h2><i class="bi bi-lightning-charge"></i> Actions rapides</h2>
        <div class="actions-grid">
            <a href="${pageContext.request.contextPath}/schedule" class="action-btn">
                <i class="bi bi-calendar-plus"></i>
                <span>Gérer le Planning</span>
            </a>
            <a href="${pageContext.request.contextPath}/students" class="action-btn">
                <i class="bi bi-person-plus"></i>
                <span>Ajouter un Étudiant</span>
            </a>
            <a href="${pageContext.request.contextPath}/teachers" class="action-btn">
                <i class="bi bi-person-badge"></i>
                <span>Gérer Enseignants</span>
            </a>
            <a href="${pageContext.request.contextPath}/modules" class="action-btn">
                <i class="bi bi-journal-plus"></i>
                <span>Ajouter un Module</span>
            </a>
            <a href="${pageContext.request.contextPath}/rooms" class="action-btn">
                <i class="bi bi-door-open"></i>
                <span>Gérer les Salles</span>
            </a>
            <a href="${pageContext.request.contextPath}/classgroups" class="action-btn">
                <i class="bi bi-diagram-3"></i>
                <span>Groupes de Classe</span>
            </a>
        </div>
    </div>
</c:if>

<!-- Info Section for Prof/Student -->
<c:if test="${sessionScope.authUser.role == 'PROFESSEUR' || sessionScope.authUser.role == 'ETUDIANT'}">
    <div class="info-section">
        <!-- User Info Card -->
        <div class="info-card">
            <div class="info-card-header">
                <h3>
                    <i class="bi bi-person-circle"></i>
                    <c:choose>
                        <c:when test="${sessionScope.authUser.role == 'PROFESSEUR'}">Mon Profil Enseignant</c:when>
                        <c:otherwise>Mon Profil Étudiant</c:otherwise>
                    </c:choose>
                </h3>
            </div>
            <div class="info-card-body">
                <div class="info-item">
                    <i class="bi bi-person"></i>
                    <div class="info-item-content">
                        <div class="info-item-label">Nom d'utilisateur</div>
                        <div class="info-item-value"><c:out value="${sessionScope.authUser.username}"/></div>
                    </div>
                </div>
                <div class="info-item">
                    <i class="bi bi-shield-check"></i>
                    <div class="info-item-content">
                        <div class="info-item-label">Rôle</div>
                        <div class="info-item-value"><c:out value="${sessionScope.authUser.role}"/></div>
                    </div>
                </div>
                <div class="info-item">
                    <i class="bi bi-calendar-check"></i>
                    <div class="info-item-content">
                        <div class="info-item-label">Statut</div>
                        <div class="info-item-value" style="color: #10b981;">Actif</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Quick Access Card -->
        <div class="info-card">
            <div class="info-card-header">
                <h3><i class="bi bi-lightning"></i> Accès Rapide</h3>
            </div>
            <div class="info-card-body">
                <div style="display: grid; gap: 0.75rem;">
                    <a href="${pageContext.request.contextPath}/schedule" class="action-btn" style="flex-direction: row; justify-content: flex-start; padding: 1rem;">
                        <i class="bi bi-calendar3" style="margin-bottom: 0; margin-right: 0.75rem; font-size: 1.25rem;"></i>
                        <span>Voir mon Planning</span>
                    </a>
                </div>
            </div>
        </div>
    </div>
</c:if>

