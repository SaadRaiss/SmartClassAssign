<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    .forbidden-container {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 60vh;
    }

    .forbidden-card {
        background: var(--bg-card);
        border: 1px solid rgba(239, 68, 68, 0.3);
        border-radius: 24px;
        padding: 3rem;
        text-align: center;
        max-width: 500px;
    }

    .forbidden-icon {
        width: 100px;
        height: 100px;
        background: linear-gradient(135deg, rgba(239, 68, 68, 0.2), rgba(220, 38, 38, 0.1));
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 2rem;
        border: 2px solid rgba(239, 68, 68, 0.3);
    }

    .forbidden-icon i {
        font-size: 3rem;
        color: #f87171;
    }

    .forbidden-title {
        font-family: 'Playfair Display', serif;
        font-size: 1.75rem;
        color: #f87171;
        margin-bottom: 1rem;
    }

    .forbidden-text {
        color: var(--text-secondary);
        margin-bottom: 2rem;
        line-height: 1.6;
    }

    .forbidden-actions {
        display: flex;
        gap: 1rem;
        justify-content: center;
        flex-wrap: wrap;
    }
</style>

<div class="forbidden-container">
    <div class="forbidden-card">
        <div class="forbidden-icon">
            <i class="bi bi-shield-x"></i>
        </div>

        <h1 class="forbidden-title">Accès Refusé</h1>

        <p class="forbidden-text">
            Vous n'avez pas les autorisations nécessaires pour accéder à cette ressource.
            <br>
            <c:if test="${sessionScope.authUser.role == 'PROFESSEUR' || sessionScope.authUser.role == 'ETUDIANT'}">
                En tant que <strong><c:out value="${sessionScope.authUser.role}"/></strong>,
                vous pouvez uniquement consulter le planning.
            </c:if>
        </p>

        <div class="forbidden-actions">
            <a class="btn btn-uni-primary" href="${pageContext.request.contextPath}/">
                <i class="bi bi-house me-1"></i> Tableau de bord
            </a>
            <a class="btn btn-uni-secondary" href="${pageContext.request.contextPath}/schedule">
                <i class="bi bi-calendar3 me-1"></i> Voir le Planning
            </a>
        </div>
    </div>
</div>

